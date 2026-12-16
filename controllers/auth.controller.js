const crypto = require("crypto");
const bcrypt = require("bcrypt");
const jwt = require("jsonwebtoken");
const prisma = require("../config/prisma");
const AppError = require("../utils/AppError");

// Removes the hashes before sending the user to the client
const toSafeUser = ({ password_hash, national_id_hash, ...user }) => user;

const hashNationalId = (nationalId) =>
  crypto
    .createHmac("sha256", process.env.NATIONAL_ID_SECRET)
    .update(nationalId)
    .digest("hex");

const register = async (req, res) => {
  const { firstName, lastName, email, password, nationalId } = req.body;
  const national_id_hash = hashNationalId(nationalId);

  const existing = await prisma.users.findFirst({
    where: { OR: [{ email }, { national_id_hash }] },
  });
  if (existing) {
    throw new AppError("البريد الإلكتروني أو الرقم القومي مستخدم بالفعل", 400);
  }

  const newUser = await prisma.users.create({
    data: {
      first_name: firstName,
      last_name: lastName,
      email,
      password_hash: await bcrypt.hash(password, 12),
      national_id_hash,
      user_roles: { create: { role: "Donor" } },
    },
    include: { user_roles: true },
  });

  res.status(201).json(toSafeUser(newUser));
};

const login = async (req, res) => {
  const { email, password } = req.body;

  const user = await prisma.users.findUnique({
    where: { email },
    include: { user_roles: true },
  });
  if (!user) {
    throw new AppError("المستخدم غير موجود", 404);
  }
  if (!(await bcrypt.compare(password, user.password_hash))) {
    throw new AppError("كلمة المرور غير صحيحة", 401);
  }

  const accessToken = jwt.sign(
    { id: user.user_id },
    process.env.JWT_ACCESS_SECRET,
    { expiresIn: "15m" },
  );
  const refreshToken = jwt.sign(
    { id: user.user_id },
    process.env.JWT_REFRESH_SECRET,
    { expiresIn: "7d" },
  );

  await prisma.refresh_tokens.create({
    data: { token: refreshToken, user_id: user.user_id },
  });

  res.json({
    message: "تم تسجيل الدخول بنجاح",
    user: toSafeUser(user),
    accessToken,
    refreshToken,
  });
};

const getProfile = async (req, res) => {
  const user = await prisma.users.findUnique({
    where: { user_id: req.user.id },
    include: { user_roles: true },
  });
  if (!user) {
    throw new AppError("المستخدم غير موجود", 404);
  }
  res.json({ user: toSafeUser(user) });
};

const refreshToken = async (req, res) => {
  const { refreshToken: token } = req.body;
  if (!token) {
    throw new AppError("رمز التحديث مفقود", 400);
  }

  let decoded;
  try {
    decoded = jwt.verify(token, process.env.JWT_REFRESH_SECRET);
  } catch {
    throw new AppError("رمز التحديث غير صالح أو منتهي", 401);
  }

  const storedToken = await prisma.refresh_tokens.findUnique({
    where: { token },
  });
  if (!storedToken) {
    throw new AppError("رمز التحديث غير موجود", 401);
  }

  const accessToken = jwt.sign(
    { id: decoded.id },
    process.env.JWT_ACCESS_SECRET,
    { expiresIn: "15m" },
  );

  res.json({ success: true, accessToken });
};

const logout = async (req, res) => {
  const { refreshToken } = req.body;
  const authHeader = req.headers.authorization;

  if (!authHeader || !authHeader.startsWith("Bearer ")) {
    throw new AppError("Access token is required", 401);
  }
  if (!refreshToken) {
    throw new AppError("Refresh token is required", 400);
  }
  const accessToken = authHeader.split(" ")[1];

  let decodedRefresh;
  let decodedAccess;
  try {
    decodedRefresh = jwt.verify(refreshToken, process.env.JWT_REFRESH_SECRET);
    decodedAccess = jwt.verify(accessToken, process.env.JWT_ACCESS_SECRET);
  } catch {
    throw new AppError("Invalid or expired token", 401);
  }

  const storedToken = await prisma.refresh_tokens.findUnique({
    where: { token: refreshToken },
  });
  if (!storedToken || storedToken.user_id !== decodedRefresh.id) {
    throw new AppError("Refresh token not found", 401);
  }
  if (decodedAccess.id !== decodedRefresh.id) {
    throw new AppError("Tokens do not belong to the same user", 401);
  }

  await prisma.$transaction([
    prisma.refresh_tokens.delete({ where: { token: refreshToken } }),
    prisma.blacklisted_tokens.create({ data: { token: accessToken } }),
  ]);

  res.json({ success: true, message: "تم تسجيل الخروج بنجاح" });
};

module.exports = { register, login, getProfile, refreshToken, logout };

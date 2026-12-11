const prisma = require("../config/prisma");
const AppError = require("../utils/AppError");
const bcrypt = require("bcrypt");
const jwt = require("jsonwebtoken");

// REGISTER
const register = async (req, res) => {
  const { firstName, lastName, age, email, password } = req.body;

  if (await prisma.user.findUnique({ where: { email } })) {
    throw new AppError("البريد الإلكتروني مستخدم بالفعل", 400);
  }

  const hashedPassword = await bcrypt.hash(password, 12);

  const newUser = await prisma.user.create({
    data: {
      firstName,
      lastName,
      age,
      email,
      password: hashedPassword,
    },
  });
  const { password: _, ...safeUser } = newUser; // Exclude password from the user object
  res.json(safeUser);
};

// LOGIN
const login = async (req, res) => {
  const { email, password } = req.body;

  const user = await prisma.user.findUnique({
    where: {
      email,
    },
  });

  if (!user) {
    throw new AppError("المستخدم غير موجود", 404);
  }
  const isMatching = await bcrypt.compare(password, user.password);

  if (!isMatching) {
    throw new AppError("كلمة المرور غير صحيحة", 401);
  }

  const accessToken = jwt.sign({ id: user.id }, process.env.JWT_ACCESS_SECRET, {
    expiresIn: "15m",
  });
  const refreshToken = jwt.sign(
    { id: user.id },
    process.env.JWT_REFRESH_SECRET,
    { expiresIn: "7d" },
  );
  const { password: _, ...safeUser } = user; // Exclude password from the user object

  await prisma.refreshToken.create({
    data: {
      token: refreshToken,
      userId: user.id,
    },
  });

  res.json({
    message: "تم تسجيل الدخول بنجاح",
    user: safeUser,
    accessToken,
    refreshToken,
  });
};

const getProfile = async (req, res) => {
  const users = await prisma.user.findMany();
  res.json({ message: "تم تسجيل الدخول بنجاح", users });
};

const refreshToken = async (req, res) => {
  const { refreshToken: token } = req.body;

  if (!token) {
    throw new AppError("رمز التحديث مفقود", 400);
  }

  let decoded;

  try {
    decoded = jwt.verify(token, process.env.JWT_REFRESH_SECRET);
  } catch (error) {
    throw new AppError("رمز التحديث غير صالح أو منتهي", 401);
  }

  const storedToken = await prisma.refreshToken.findUnique({
    where: {
      token: token,
    },
  });

  if (!storedToken) {
    throw new AppError("رمز التحديث غير موجود", 401);
  }

  // 4. إنشاء Access Token جديد
  const accessToken = jwt.sign(
    { id: decoded.id },
    process.env.JWT_ACCESS_SECRET,
    { expiresIn: "15m" },
  );

  // 5. إرسال التوكن الجديد
  res.status(200).json({
    success: true,
    message: "تم تجديد رمز الوصول بنجاح",
    accessToken,
  });
};

const logout = async (req, res) => {
  const { refreshToken } = req.body;

  const authHeader = req.headers.authorization;

  if (!authHeader || !authHeader.startsWith("Bearer ")) {
    throw new AppError("Access token is required", 401);
  }

  const accessToken = authHeader.split(" ")[1];

  if (!refreshToken) {
    throw new AppError("Refresh token is required", 400);
  }

  let decodedRefresh;
  let decodedAccess;

  try {
    decodedRefresh = jwt.verify(refreshToken, process.env.JWT_REFRESH_SECRET);

    decodedAccess = jwt.verify(accessToken, process.env.JWT_ACCESS_SECRET);
  } catch (error) {
    throw new AppError("Invalid or expired token", 401);
  }

  const storedToken = await prisma.refreshToken.findUnique({
    where: { token: refreshToken },
  });

  if (!storedToken || storedToken.userId !== decodedRefresh.id) {
    throw new AppError("Refresh token not found", 401);
  }

  if (decodedAccess.id !== decodedRefresh.id) {
    throw new AppError("Tokens do not belong to the same user", 401);
  }

  await prisma.$transaction([
    prisma.refreshToken.delete({
      where: { token: refreshToken },
    }),

    prisma.blacklistedToken.create({
      data: { token: accessToken },
    }),
  ]);

  res.status(200).json({
    success: true,
    message: "تم تسجيل الخروج بنجاح",
  });
};
module.exports = { register, login, getProfile, refreshToken, logout };

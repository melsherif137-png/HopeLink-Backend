const Router = require("express").Router();
const prisma = require("../config/prisma");
const AppError = require("../utils/AppError");
const Auth = require("../controllers/auth.controller");
const {
  registerValidator,
  loginValidator,
} = require("../validators/auth.validator");

const verifyToken = require("../middlewares/verifyToken");
const validate = require("../middlewares/validation");

Router.post("/register", registerValidator, validate, Auth.register);

Router.post("/login", loginValidator, validate, Auth.login);

Router.post("/refresh-token", Auth.refreshToken);

Router.post("/logout", Auth.logout);

Router.get("/profile", verifyToken, Auth.getProfile);

module.exports = Router;

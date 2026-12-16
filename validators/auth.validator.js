const { body } = require("express-validator");

const registerValidator = [
  body("firstName").notEmpty().withMessage("الاسم الأول مطلوب"),

  body("lastName").notEmpty().withMessage("اسم العائلة مطلوب"),

  body("nationalId")
    .matches(/^\d{14}$/)
    .withMessage("الرقم القومي لازم يكون 14 رقم"),

  body("email").isEmail().withMessage("يجب إدخال بريد إلكتروني صحيح"),

  body("password")
    .isLength({ min: 6 })
    .withMessage("يجب ألا تقل كلمة المرور عن 6 أحرف"),
];

const loginValidator = [
  body("email").isEmail().withMessage("البريد الإلكتروني غير صحيح"),

  body("password").notEmpty().withMessage("كلمة المرور مطلوبة"),
];

module.exports = { registerValidator, loginValidator };

const express = require("express");
const prisma = require("./config/prisma");
const authRoutes = require("./routes/auth.routes");
const errorHandler = require("./middlewares/errorHandling");
const app = express();

// Middleware
app.use(express.json());

// Routes
app.use("/auth", authRoutes);

// Error handling middleware
app.use(errorHandler);

app.get("/", async (req, res) => {
  const allUser = await prisma.user.findMany();
  const newUsers = allUser.map((user) => ({
    id: user.id,
    firstName: user.firstName,
    lastName: user.lastName,
    age: user.age,
    email: user.email,
    password: user.password,
  }));
  res.json(newUsers);
});

app.post("/donations", async (req, res) => {
  const { title } = req.body;
  const newDonation = await prisma.donation.create({
    data: {
      title,
    },
  });
  res.json(newDonation);
});
app.get("/donations", async (req, res) => {
  const allDonations = await prisma.donation.findMany();
  const newDonations = allDonations.map((donation) => ({
    id: donation.id,
    title: donation.title,
  }));
  res.json(newDonations);
});

module.exports = app;

const express = require("express");
const mongoose = require("mongoose");
const cors = require("cors");

const app = express();
app.use(cors());
app.use(express.json());

// Schema
const UserSchema = new mongoose.Schema({
  phone: String,
  password: String,
});

const User = mongoose.model("User", UserSchema);

// MongoDB connect + seed user
mongoose.connect("mongodb+srv://user:Nest123$@cluster0.2mhkbke.mongodb.net/?appName=Cluster0")
  .then(async () => {
    console.log("MongoDB connected");

    // ✅ create demo user only once
    const existingUser = await User.findOne({ phone: "99112233" });

    if (!existingUser) {
      await User.create({
        phone: "99112233",
        password: "1234",
      });

      console.log("Test user created");
    }
  })
  .catch(err => console.log(err));

// LOGIN API
app.post("/login", async (req, res) => {
  const { phone, password } = req.body;

  try {
    const user = await User.findOne({ phone, password });

    if (!user) {
      return res.json({
        success: false,
        message: "Invalid credentials",
      });
    }

    res.json({
      success: true,
      user,
    });

  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// SERVER
app.listen(3000, () => {
  console.log("Server running on port 3000");
});
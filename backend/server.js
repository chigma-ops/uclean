const express = require("express");
const mongoose = require("mongoose");
const cors = require("cors");

const app = express();
app.use(cors());
app.use(express.json());

// ✅ Schema with OTP fields added
const UserSchema = new mongoose.Schema({
  phone: String,
  password: String,
  otp: String,
  otpExpires: Number,
});

const User = mongoose.model("User", UserSchema);

mongoose.connect("mongodb+srv://user:Nest123$@cluster0.2mhkbke.mongodb.net/?appName=Cluster0")
  .then(async () => {
    console.log("MongoDB connected");

    const existingUser = await User.findOne({ phone: "99112233" });
    if (!existingUser) {
      await User.create({ phone: "99112233", password: "1234" });
      console.log("Test user created");
    }
  })
  .catch(err => console.log(err));

// ─── Login ────────────────────────────────────────────────────────────────────
app.post("/users", async (req, res) => {
  const { phone, password } = req.body;
  try {
    const user = await User.findOne({ phone, password });
    if (!user) return res.json({ success: false, message: "Invalid credentials" });
    res.json({ success: true, user });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ─── Check phone exists ───────────────────────────────────────────────────────
app.post("/check-phone", async (req, res) => {
  const { phone } = req.body;
  try {
    const user = await User.findOne({ phone });
    res.json({ exists: !!user });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ─── Send OTP ─────────────────────────────────────────────────────────────────
app.post("/send-otp", async (req, res) => {
  const { phone } = req.body;

  if (!phone) {
    return res.json({ success: false, message: "Phone required" });
  }

  try {
    // Generate 4-digit OTP
    const otp = Math.floor(1000 + Math.random() * 9000).toString();
    const otpExpires = Date.now() + 2 * 60 * 1000; // 2 minutes

    // Save OTP to DB (create user record if not exists yet)
    await User.findOneAndUpdate(
      { phone },
      { otp, otpExpires },
      { upsert: true, new: true }
    );

    // 🔴 In production: send real SMS here (Twilio, etc.)
    // For now just log it to console
    console.log(`📱 OTP for ${phone}: ${otp}`);

    res.json({ success: true, message: "OTP sent" });

  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ─── Verify OTP ───────────────────────────────────────────────────────────────
app.post("/verify-otp", async (req, res) => {
  const { phone, otp } = req.body;

  if (!phone || !otp) {
    return res.json({ success: false, message: "Phone and OTP required" });
  }

  try {
    const user = await User.findOne({ phone });

    if (!user) {
      return res.json({ success: false, message: "Хэрэглэгч олдсонгүй" });
    }

    if (user.otp !== otp) {
      return res.json({ success: false, message: "Код буруу байна" });
    }

    if (user.otpExpires < Date.now()) {
      return res.json({ success: false, message: "Кодны хугацаа дууссан" });
    }

    // ✅ OTP correct — clear it from DB
    await User.updateOne({ phone }, { $unset: { otp: 1, otpExpires: 1 } });

    res.json({ success: true, message: "OTP verified" });

  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

app.listen(3000, () => {
  console.log("Server running on port 3000");
});
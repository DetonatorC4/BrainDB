const express = require("express");
const cors = require("cors");
const dotenv = require("dotenv");
const mongoose = require("mongoose");

const notesRoutes = require("./routes/notesRoutes.js");
const connectDB = require("./config/db.js");
const rateLimiter = require("./middleware/rateLimiter.js");

dotenv.config();

const app = express();

app.use(express.json());

app.use(
  cors({
    origin: process.env.CORS_ORIGIN || "http://localhost:5173",
  })
);

// Registered before rate limiting so k8s probes are never throttled
app.get("/health", (_, res) => {
  res.status(200).json({ status: "ok" });
});

app.get("/health/ready", (_, res) => {
  const isDbReady = mongoose.connection.readyState === 1;
  res
    .status(isDbReady ? 200 : 503)
    .json({ status: isDbReady ? "ready" : "not ready" });
});

app.use(rateLimiter);

app.use("/api/notes", notesRoutes);

const port = process.env.PORT || 3000;

app.listen(port, () => {
  console.log("Listening on port " + port);
});

connectDB();
const mongoose = require("mongoose");

const connectDB = async () => {
  try {
    await mongoose.connect(process.env.MONGO_URL);
    console.log("MONGODB CONNECTED");
  } catch (error) {
    console.error("ERROR CONNECTING TO MONGODB", error.message);
    console.error("Retrying in 5s...");
    setTimeout(connectDB, 5000);
  }
};

module.exports = connectDB;
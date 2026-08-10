const express = require("express");
const compression = require("compression"); // اضافه شد
const app = express();

const userRouter = require("./Routes/routes");
const { connectDB } = require("./DB/DB");

app.use(compression()); // اضافه شد: فشرده‌سازی برای کاهش حجم عکس‌ها و دیتا
app.use(express.json());

// افزودن هدرهای لازم برای جلوگیری از قطع اتصال عکس‌ها
app.use("/uploads", (req, res, next) => {
    res.setHeader("Connection", "keep-alive");
    next();
}, express.static("uploads"));

app.use(express.urlencoded({ extended: true }));

// اتصال به دیتابیس
connectDB();

// روت‌ها
app.use("/api", userRouter);

app.listen(4000, "0.0.0.0", () => {
    console.log("server running 4000");
});
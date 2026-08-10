const sql = require("mssql");
require("dotenv").config();
const dbConfig = {
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    server: process.env.DB_SERVER,
    database: process.env.DB_NAME,
    options: {
        trustedConnection: true,
        encrypt: false,
        trustServerCertificate: true
    }
};

// متغیر برای نگهداری کانکشن
let pool = null;

const connectDB = async () => {
    try {
        // اگر کانکشن وجود دارد، همان را برمی‌گردانیم
        if (pool) {
            return pool;
        }

        // ساخت کانکشن جدید و ذخیره در متغیر pool
        pool = await sql.connect(dbConfig);
        console.log("SQL Server Connected..");
        return pool;
    } catch (err) {
        console.error("DB Error", err);
        pool = null; // در صورت خطا ریست می‌کنیم
        throw err;
    }
};



module.exports = {
    sql,
    connectDB,
    pool // صریحاً pool را هم اکسپورت می‌کنیم
};

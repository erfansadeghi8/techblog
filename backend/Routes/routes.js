require('dotenv').config();
const express = require("express");
const router = express.Router();
const { sql, pool, connectDB } = require("../DB/DB");
const jwt = require("jsonwebtoken");
const JWT_SECRET = process.env.JWT_SECRET;
const smsService = require("../smsSrvices");
const bcryptjs = require("bcryptjs");
// const bcrypt = require("bcrypt");
const { VarChar, Bit } = require('msnodesqlv8');
const { Request, query } = require('mssql');

async function hasedPassword(plainPassword) {
    const saltRounds = 12;
    const hasPassword = await bcryptjs.hash(plainPassword, saltRounds);
    return hasPassword;
}
//Home گرفتن پستر مربوط به صفحه  
router.get("/Posts", async (req, res) => {
    try {
        const result = await sql.query("SELECT * FROM Posts");
        res.json(result.recordset);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

//Home گرفتن اون گته گوری مربوط به صفحه 
router.get("/category", async (req, res) => {
    try {
        const result = await sql.query("select * from category");
        res.json(result.recordset);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});
//گرفتن متن مربوط به مقاله هایی که داخل لینک متن هست 
router.get("/Articles", async (req, res) => {
    try {
        const result = await sql.query("select * from Articles");
        res.json(result.recordset);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});
// گرفتن لیست عکس ها و متن های زیز مقاله 
router.get("/itemListImage", async (req, res) => {
    try {
        const result = await sql.query("select * from listItemImage ");
        res.json(result.recordset);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

//گرفتن لیست مربوط به تگ های داخل صفحه مقاله 
router.get("/listItemArticles", async (req, res) => {
    try {
        const result = await sql.query("select * from listItemArticles");
        res.json(result.recordset);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

router.get("/padcastsList", async (req, res) => {
    try {
        const result = await sql.query("select * from padcastsList");
        res.json(result.recordset);

    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

router.get("/playListPadcasts", async (req, res) => {
    try {
        const result = await sql.query("select * from playListPadcasts")
        res.json(result.recordset);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

router.post("/searchScreenText", async (req, res) => {
    try {
        // دریافت کانکشن (فقط برای اولین بار کانکت می‌شود، دفعات بعد همان قبلی را برمی‌گرداند)
        const connectionPool = await connectDB();

        const { searchText } = req.body;

        const selectQueryArticles = "SELECT * FROM Articles WHERE titleArticles LIKE '%' + @name +'%' ";
        const selectQueryPadcasts = "SELECT * FROM padcastsList WHERE namePadcast LIKE '%' + @name +'%' ";

        const [articlesResult, podcastsResult] = await Promise.all([
            // استفاده از connectionPool که در بالا گرفتیم
            connectionPool.request()
                .input('name', sql.NVarChar, searchText)
                .query(selectQueryArticles),

            connectionPool.request()
                .input('name', sql.NVarChar, searchText)
                .query(selectQueryPadcasts)
        ]);

        // ترکیب نتایج (اختیاری)
        const allResults = [
            ...articlesResult.recordset,
            ...podcastsResult.recordset
        ];

        res.status(200).json({
            success: true,
            data: allResults
        });

    } catch (error) {
        console.error("Error:", error);
        res.status(500).json({
            success: false,
            message: "خطا در سرور",
            error: error.message
        });
    }
});


// مرحله اول ذخیره شماره  در jwt
const verificationCodes = new Map();

router.post("/signupPhoneNumber", async (req, res) => {
    try {
        const { phoneNumber } = req.body;

        if (!phoneNumber || phoneNumber.length !== 13) {
            return res.status(400).json({
                success: false,
                message: "شماره موبایل معتبر نیست ",
            });
        }
        //Verification of whether a mobile number exists or not 
        const request = new sql.Request();

        const isPhoneNumber = `SELECT * FROM userList 
        WHERE phoneNumber = @phoneNumber`;
        request.input("phoneNumber", sql.VarChar, phoneNumber);
        const textForNumber = await request.query(isPhoneNumber);

        //  new Promise((resolve, reject) => {
        //             request.query(isPhoneNumber, (error, result) => {
        //                 if (error) reject(error);
        //                 else resolve(result);
        //             });
        //         });
        if (textForNumber.recordset.length > 0) {
            return res.status(401).json({
                success: false,
                message: "شماره تلفن تکراری است"
            });
        }
        //create token of phoneNumber 
        const tempToke = jwt.sign(
            { phoneNumber: phoneNumber, step: 'phone-verifid' },
            JWT_SECRET,
            { expiresIn: '10m' }
        );
        const result = await smsService.sendVerificationCode(phoneNumber);
        verificationCodes.set(phoneNumber, {
            code: result.code,
            expiresAt: Date.now() + (60 * 1000)
        });

        // Delete token after timer expires
        setTimeout(() => {
            const record = verificationCodes.get(phoneNumber);
            if (record && Date.now() >= record.expiresAt) {
                record.code = null;
                verificationCodes.set(phoneNumber, record)
                console.log("record = " + record + "//////\n" + "record.code = " + record.code);
                console.log(`کد منقضی شده برای شماره ${phoneNumber} حذف شد`);
            }
        }, 60 * 1000);

        return res.status(200).json({
            success: true,
            message: "شماره موبایل تایید شد و کد ارسال شد ",
            code: result.code,
            token: tempToke

        });

    } catch (error) {
        console.error("Error", error);
        return res.status(500).json({
            success: false,
            message: "خطا در سرور ",
            error: error.message
        });
    }

});

router.post("/send-verification", async (req, res) => {

    try {
        const authHeader = req.headers.authorization;
        if (!authHeader) {
            return res.status(401).json({
                success: false,
                message: "توکن ارسال نشده است"
            });
        }

        const token = authHeader.split(" ")[1];
        let phone;
        try {
            const decodeed = jwt.verify(token, JWT_SECRET);
            phone = decodeed.phoneNumber;

        } catch (err) {
            return res.status(401).json({
                success: false,
                message: "توکن نامعتبر یا منقضی شده است "
            });
        }

        const reslult = await smsService.sendVerificationCode(phone);

        verificationCodes.set(phone, {
            code: reslult.code,
            expiresAt: Date.now() + (60 * 1000)
        });


        setTimeout(() => {
            const recoder = verificationCodes.get(phone);
            if (recoder && Date.now >= recoder.expiresAt) {
                recoder.code = null
                verificationCodes.set(phone, recoder.code);
                console.log("کد منقضی شده است لطفا دوباره کد دریافت کنید برای این شماره" + phone);
            }
        }, 60 * 1000);

        return res.json({
            success: true,
            message: "کد تایید ارسال شد ",
            Code: reslult.code
        });
    } catch (error) {
        console.error("Error in resendCode:", error);
        return res.status(500).json({
            success: false,
            message: "خطا در ارسال مجدد کد",
            error: error.message
        });
    }
});

router.post("/verifyCode", async (req, res) => {
    try {
        const { code } = req.body;

        const authHeader = req.headers.authorization;
        if (!authHeader) {
            return res.status(401).json({
                success: false,
                message: "توکن ارسال نشده است"
            });
        }

        const token = authHeader.split(" ")[1];
        let phone;

        try {
            const decodeed = jwt.verify(token, JWT_SECRET);
            phone = decodeed.phoneNumber;
        } catch (err) {
            return res.status(401).json({
                success: false,
                message: "توکن نامعتبر یا منقضی شده است "
            });
        }

        const record = verificationCodes.get(phone);

        if (!record) {
            return res.status(400).json({
                success: false,
                message: "کد تاییدی برای این شماره یافت نشد. لطفاً ابتدا کد دریافت کنید."
            });
        }

        if (!code) {
            return res.status(400).json({
                success: false,
                message: "کد تایید وارد نشده از وباید وارد کنی الزامی است "
            });
        }

        if (code !== record.code) {
            return res.status(400).json({
                success: false,
                message: "کد تایید اشتباه است. لطفاً مجدد تلاش کنید."
            });
        }

        const now = Date.now();
        if (now > record.expiresAt) {
            record.code = null;
            verificationCodes.set(phone, record);
            return res.status(400).json({
                success: false,
                message: "کد تایید منقضی شده است. لطفاً کد جدید دریافت کنید.",
            });
        }
        const finalToken = jwt.sign(
            { phoneNumber: phone, step: "comleted" },
            JWT_SECRET,
            { expiresIn: "20m" }
        );

        record.code = null;
        verificationCodes.set(phone, record.code);


        return res.status(200).json({
            success: true,
            message: "کد با موفقیت تایید شد",
            token: finalToken,
            phoneNumber: phone
        });
    } catch (error) {
        console.error("Error in verifyCode", error);
        return res.status(500).json({
            success: false,
            message: " خطا در ارسال کد ",
            error: error.message
        })

    }
});

router.post("/formSignup", async (req, res) => {
    try {
        const { formSignup } = req.body;
        const authHeader = req.headers.authorization

        if (!formSignup.length) {
            return res.status(400).json({
                success: false,
                message: "خطا در دریافت اطلاعات "
            });
        }

        const token = authHeader.split(" ")[1];
        let phone;

        try {
            const decode = jwt.verify(token, JWT_SECRET);
            phone = decode.phoneNumber;
        } catch (err) {
            return res.status(400).json({
                success: false,
                message: "توکن نامعتبر هست لطفا دورباره ثبت نام کنید"
            })
        }

        let allForm = {
            name: formSignup[0],
            family: formSignup[1],
            email: formSignup[2],
            passwrod: formSignup[3],
            phoneNumber: phone
        }


        if (!allForm.phoneNumber.startsWith("+98")) {
            allForm.phoneNumber = `+98${allForm.phoneNumber}`;
        }
        const request = new sql.Request();
        const passwordhash = await hasedPassword(allForm.passwrod);
        request.input("name", allForm.name);
        request.input("family", allForm.family);
        request.input("email", allForm.email);
        request.input("password", passwordhash);
        request.input("phoneNumber", allForm.phoneNumber);
        request.input("urlImageProfile", "assets/images/porfile.png")
        request.input("isActive", true);

        const checkEmailQuery = `select email from userList where email = @email`;
        const emailResult = await request.query(checkEmailQuery);


        if (emailResult.recordset.length > 0) {
            return res.status(400).json({
                success: false,
                message: "ایمیل تکراری است "
            });
        }

        const list = `insert userList (name , family , email , password ,  phoneNumber , isActive , urlImageProfile)
                   values (@name , @family , @email , @password ,  @phoneNumber , @isActive , @urlImageProfile)`

        const insertResult = await request.query(list);

        const formToken = jwt.sign(
            {
                email: allForm.email
            },
            JWT_SECRET,
            { expiresIn: "1d" }
        );


        return res.status(200).json({
            success: true,
            message: "ثبت نام با موفیقت انجام شد ",
            token: formToken
        });

    } catch (err) {
        console.error("Error in verifyCode", err);
        return res.status(500).json({
            success: false,
            message: "خطا در در یافت ارطلاعات ",
            error: err.message
        })
    }
});


router.post("/tokenprofile", async (req, res) => {
    try {
        const authHeader = req.headers.authorization;


        if (!authHeader) {
            return res.status(401).json({
                success: false,
                message: "توکنی یافت نشد ",
            });

        }
        const token = authHeader.split(' ')[1];
        let deCodeToken;
        let email;
        try {
            deCodeToken = jwt.verify(token, JWT_SECRET);
            email = deCodeToken.email
        } catch (error) {
            return res.status(400).json({
                success: false,
                message: "توکنی یافت نشد"
            })
        }

        const request = new sql.Request();

        const findEmail = 'select * from userList where email = @email'
        request.input("email", email);
        const result = await request.query(findEmail);

        if (result.recordset.length == 0) {
            return res.status(401).json({
                success: false,
                message: "خطا در انجام عملیات ثبت نام "
            });
        }

        const form = {
            id: result.recordset[0].id,
            name: result.recordset[0].name,
            family: result.recordset[0].family,
            email: result.recordset[0].email,
            urlImageProfile: result.recordset[0].urlImageProfile
        }

        return res.status(200).json({
            success: true,
            message: " ارسال توکن فورم موفقیت آمیز بود",
            token: form
        })
    } catch (e) {
        return res.status(500).json({
            success: false,
            message: "خطا در اجرای عملیات " + e
        })

    }

});


router.post("/postLoginForm", async (req, res) => {
    try {
        const formListLogin = req.body.formLogin;

        if (!formListLogin || formListLogin.length === 0) {
            return res.status(401).json({
                success: false,
                message: "خطا در دریافت اطلاعات "
            });
        }
        const request = new sql.Request();
        const findToEmail = "select  * from  userList where email = @email"
        request.input("email", formListLogin[0]);
        const resulTotEmail = await request.query(findToEmail);


        if (resulTotEmail.recordset.length === 0) {
            return res.status(403).json({
                success: false,
                message: "کاربری پیدا نشد "
            });
        }
        const password = await bcryptjs.compare(formListLogin[1], resulTotEmail.recordset[0].password);
        if (!password) {
            return res.status(404).json({
                success: false,
                message: "همچین پسورد صحیح وارد نشده است "
            });
        }

        const token = jwt.sign({
            email: resulTotEmail.recordset[0].email
        }, JWT_SECRET,
            { expiresIn: "1d" });


        if (!token.length) {
            return res.status(402).json({
                success: false,
                message: "خطا در ساخت توکن "
            });
        }
        return res.status(200).json({
            success: true,
            message: "با موفقت  لاگین شدید",
            token: token
        });
    } catch (error) {
        console.log("ERROR:", error); // 👈 خیلی مهم
        return res.status(500).json({
            success: false,
            message: "مشکل در ارتباط با سرور"
        });
    }
});

router.get("/getCategory", async (req, res) => {
    try {
        const request = new sql.Request();
        const selectCategory = `select * from Category`;

        const result = await request.query(selectCategory);
        if (!result.recordset.length) {
            return res.status(401).json({
                success: false,
                message: "اطلاعاتی یافت نشد"
            });
        }
        return res.status(200).json({
            success: true,
            message: "با موفقیت کتگوری ارسال شد ",
            data: result.recordset
        })
    } catch (e) {
        return res.status(500).json({
            success: false,
            message: "مشکل در ارتباط با سرور ارور => ", e
        })
    }
});

router.post("/postarticlesnew", async (req, res) => {
    try {
        const listNew = req.body.listNewArticles
        const listNewCategory = req.body.listNewCategory


        if (!listNew.length || !listNewCategory.length) {
            return res.status(400).json({
                success: false,
                message: "خطا در ارسال اطلاعات"
            });
        }

        const request = new sql.Request();

        request.input("imageArticles", listNew[0].imageArticles);
        request.input("titleArticles", listNew[0].titleArticles);
        request.input("userNameArticles", listNew[0].userNameArticles);
        request.input("visitArticles", listNew[0].visitArticles);
        request.input("articlesType", listNew[0].articlesType);
        request.input("imageUserArticles", listNew[0].imageUserArticles);
        request.input("articleDescriptionOne", listNew[0].articleDescriptionOne);
        request.input("idUser", listNew[0].idUser);

        const insertNewArticle = `INSERT INTO Articles 
                                (imageArticles, titleArticles, userNameArticles, visitArticles, articleType, imageUserArticle, articleDescriptionOne, idUser)
                                OUTPUT INSERTED.Id
                                VALUES
                                (@imageArticles, @titleArticles, @userNameArticles, @visitArticles, @articlesType, @imageUserArticles, @articleDescriptionOne, @idUser)
`; const result = await request.query(insertNewArticle);
        const articleId = result.recordset[0].Id;
        for (const category of listNewCategory) {
            const categoryRequest = new sql.Request();
            categoryRequest.input("ArticleId", articleId);
            categoryRequest.input("CategoryId", category.id);

            await categoryRequest.query(`
                 INSERT ArticleCategories
                 (ArticleId,CategoryId)
                 VALUES
                (@ArticleId,@CategoryId)`)
        }


        return res.status(200).json({
            success: true,
            message: "succese this  a connect  server post new articles"
        });

    } catch (e) {
        console.log("========== ERROR ==========");
        console.log(e);
        return res.status(500).json({
            success: false,
            message: "do not connect server this a post articles new "
        });

    }

});


router.post("/checkistruetoken", async (req, res) => {
    try {
        const authHeader = req.headers.authorization;

        if (!authHeader) {
            return res.status(401).json({
                success: false,
                message: "توکن وجود ندارد"
            });
        }

        const token = authHeader.split(" ")[1];

        const decoded = jwt.verify(token, JWT_SECRET);

        return res.status(200).json({
            success: true,
            message: "توکن معتبر است",
            user: decoded
        });

    } catch (error) {
        return res.status(401).json({
            success: false,
            message: "توکن نامعتبر یا منقضی شده است"
        });
    }
});

router.post("/listcategoryArticles", async (req, res) => {
    try {
        const idarticle = req.body.listcategoryarticle;
        if (!idarticle) {
            return res.status(404).json({
                success: false,
                message: "not the find is idartice"
            })
        }

        const requsetListcategory = new sql.Request();
        requsetListcategory.input("idarticle", idarticle)
        const getArticeCategories = `select CategoryId from ArticleCategories where ArticleId = @idarticle`
        const resultIdCategory = await requsetListcategory.query(getArticeCategories)
        const listIdCategory = resultIdCategory.recordset;

        let list = [];
        // console.log(listIdCategory);

        for (const catId of listIdCategory) {
            const categorylistRequsetDB = new sql.Request();
            categorylistRequsetDB.input("id", catId.CategoryId)
            const listqurey = `
                select nameCategory from Category where id = @id
                `
            list = [
                ...list,
                (await categorylistRequsetDB.query(listqurey)).recordset[0]]

        }

        if (!resultIdCategory.recordset && !list.length) {
            return res.status(404).json({
                success: false,
                message: "not find is selected category and list "

            });
        }

        return res.status(200).json({
            success: true,
            message: "success is list category articles get",
            list: list
        })

    } catch (e) {
        console.log("========== ERROR ==========");
        console.log(e);
        return res.status(500).json({
            success: false,
            message: "do not connect server this a post category list articles"
        });



    }

})





router.post("/postpodcastnew", async (req, res) => {
    try {
        const listPlayPodcast = req.body.listPlayPodcast;
        const podcastNew = req.body.podcastNew;

        if (listPlayPodcast.length === 0 || podcastNew.length === 0) {
            return res.status(400).json({
                success: false,
                message: "خطا در دریافت اطلاعات"
            });
        }

        const request = new sql.Request();
        request.input("namePadcast", podcastNew[0].namePadcast)
        request.input("imageUrlPadcast", podcastNew[0].imageUrlPadcast)
        request.input("nameUserPadcast", podcastNew[0].nameUserPadcast)
        request.input("imageUrlUserName", podcastNew[0].imageUrlUserName)
        request.input("userId", podcastNew[0].userId)
        const insertNewPodcast = `insert padcastsList (namePadcast ,
imageUrlPadcast ,
nameUserPadcast,
imageUrlUserName, 
userId) OUTPUT INSERTED.Id values
 (@namePadcast , @imageUrlPadcast , @nameUserPadcast , @imageUrlUserName , @userId)`
        resultQueryNewPodcast = await request.query(insertNewPodcast);
        if (resultQueryNewPodcast.recordset.length === 0) {
            return res.status(400).json({
                success: false,
                message: "خطا در ارسال اطلاعات پادکست"
            });
        }
        const id = resultQueryNewPodcast.recordset[0].Id;

        for (const playPodcast of listPlayPodcast) {
            const requestPlayPodcast = new sql.Request();
            requestPlayPodcast.input("padcastFileList", playPodcast.padcastFileList);
            requestPlayPodcast.input("padcastFileNameList", playPodcast.padcastFileNameList);
            requestPlayPodcast.input("choseTimeListPodcast", playPodcast.choseTimeListPodcast);
            requestPlayPodcast.input("idPodcast", id);

            const insertPlayPodcast = ` insert playListPadcasts (idPadcast , padcastFileNameList , padcastFileList , choseTimeListPodcast)
            values (@idPodcast , @padcastFileNameList , @padcastFileList , @choseTimeListPodcast)`
            const resultPlayPodcastQuery = await requestPlayPodcast.query(insertPlayPodcast);

        }
        return res.status(200).json({
            success: true,
            message: "succese this  a connect  server post new podcast"
        });

    } catch (e) {
        console.log("------Error-------");
        console.log(e);


    }
});

router.post("/deleteArticles", async (req, res) => {
    try {
        const idArticles = req.body.deleteArticles;

        if (!idArticles) {
            return res.status(400).json({
                success: false,
                message: "خطا در دریافت اطلاعات"
            });
        }
        const requset = new sql.Request();
        requset.input("idArticles", idArticles);
        const queryDeletedArticleCategory = `delete from ArticleCategories where ArticleId = @idArticles`;
        const resultDeletedArticleCategories = await requset.query(queryDeletedArticleCategory);
        const queryDeletedArticle = `delete from Articles where id = @idArticles`;
        const resultDeletedArtciles = await requset.query(queryDeletedArticle);

        if (resultDeletedArtciles.rowsAffected[0] === 0) {
            return res.status(404).json({
                success: false,
                message: "مقاله مورد نظر یافت نشد و حذف نشد"
            });
        }
        return res.status(200).json({
            success: true,
            message: "با موفقیت مقاله مورد نظر حذف شد "
        });
    } catch (e) {
        return res.status(500).json({
            success: false,
            message: "خطا در ارتباط با سرور"
        });
    }
});


router.post("/deletedPodcasts", async (req, res) => {
    try {
        const idPodcasts = req.body.idPodcasts;

        if (!idPodcasts) {
            return res.status(400).json({
                success: false,
                message: "خطا در دریافت اطلاعات"
            });
        }
        const requset = new sql.Request();
        requset.input("idPodcasts", idPodcasts);
        const queryDeletedPodcastPlayListPodcast = `delete from playListPadcasts where idPadcast = @idPodcasts`;
        const resultDeletedPodcastPlayListPodcast = await requset.query(queryDeletedPodcastPlayListPodcast);
        const queryDeletedPodcast = `delete from padcastsList where id = @idPodcasts`;
        const resultDeletedPodcasts = await requset.query(queryDeletedPodcast);

        if (resultDeletedPodcasts.rowsAffected[0] === 0) {
            return res.status(404).json({
                success: false,
                message: "پادکست مورد نظر یافت نشد و حذف نشد"
            });
        }
        return res.status(200).json({
            success: true,
            message: "با موفقیت پادکست مورد نظر حذف شد "
        });
    } catch (e) {
        return res.status(500).json({
            success: false,
            message: "خطا در ارتباط با سرور"
        });
    }
});

module.exports = router;

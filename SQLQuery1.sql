CREATE TABLE Posts (
    id INT PRIMARY KEY IDENTITY(1,1),
    imagePost TEXT,
    nameUserPost NVARCHAR(100),
    datePost DATETIME,
    amountOfLike INT DEFAULT 0,
    titlePostImage TEXT
);
INSERT INTO Posts (imagePost, nameUserPost, datePost, amountOfLike, titlePostImage) 
VALUES (
    'uploads/images/programming.png', 
    N'ملیکا عزیزی', 
    GETDATE(),  -- تاریخ و ساعت الان رو ثبت می‌کنه
    444, 
    N'دوازده قدم برنامه نویسی یک دوره است'
);


SELECT 
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_SET_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Posts';

ALTER TABLE Posts
ALTER COLUMN titlePostImage NVARCHAR(MAX);

ALTER TABLE category
ALTER COLUMN nameCategory NVARCHAR(MAX);


ALTER TABLE Category
ALTER COLUMN nameCategory NVARCHAR(100);


create table Category (id int  primary key IDENTITY(1,1) ,  nameCategory varchar(100) )
insert into category (nameCategory) values
(N'جاوا') , 
(N'برنامه نویسی وب ') ,
(N'پادکست ها ') ,
(N'برنامه نویسی گوشی ') , 
(N'هک و امنیت ')


create table Articles (
id int primary key IDENTITY(1,1) ,
imageArticles text , 
titleArticles nvarchar(100) , 
userNameArticles nvarchar(100) , 
visitArticles int ,
articleType Nvarchar(100) , 
dateArticles DATETIME ,
imageUserArticle text , 
articleDescriptionOne ntext, 
)
ALTER TABLE Articles
ADD CONSTRAINT DF_Articles_DateArticles
DEFAULT GETDATE() FOR dateArticles;

select * from ArticleCategories
insert into ArticleCategories (ArticleId , CategoryId)
values
(43 , 6) , 
(43 , 7) ,
(43 , 8) , 
(44 , 9) , 
(44 , 10) , 
(44 , 12) , 
(45 , 6 ) , 
(45 , 8) , 
(45 , 10) , 
(46 , 12) , 
(46 , 10) , 
(46 , 9) , 
(46 , 7) ,
(47 , 6) ,
(47 , 7) , 
(47 , 8) ,
(47 , 9) ,
(47 , 10) , 
(47 , 12)
select *from Category
update Articles 
set imageUserArticle = 'assets/images/porfile.png' 
where id = 43 

select *from Articles

insert into Articles 
(imageArticles , 
titleArticles , 
userNameArticles ,
visitArticles ,
articleType ,
dateArticles,
imageUserArticle ,
articleDescriptionOne ,
idUser)
values
('uploads/images/ar1.png',
N'رازهای اساسینز کرید والهالا؛ از هری پاتر و ارباب حلقه‌ها تا دارک سولز' ,
N'ملیکا عزیزی' , 
255 ,
N'بازی رایانه ای' ,
GETDATE() ,
'assets/images/profile.png', 
N'چند ماه پیش جدیدترین قسمت از مجموعه بازی‌های اساسینز کرید عرضه شد. بازی اساسینز کرید والهالا ماجرای قاتلان تاریخی را در سرزمین وایکینگ‌ها روایت می‌کند و تفاوت عظیمی با بازی‌های اصلی این سری دارد. البته چیزی که در این بازی حاضر هست و در دیگر بازی‌های این سری هم همیشه موجود بوده، حجم بالایی از محتوای مخفی و رازهای عجیب و غریب است. قصد داریم تا نگاهی به آن‌ها داشته باشیم تا در صورتی که آن‌ها را ندیده‌اید، غافل نمانید
سری بازی‌های اساسینز کرید این روز‌ها شباهت بیش‌تری به بازی‌های نقش‌آفرینی دارند تا اساسینز کرید. گیم‌پلی این بازی‌ها تا حد زیادی تغییر کرده و المان‌های نقش‌آفرینی زیادی به آن‌ها اضافه شده. بازی اساسینز کرید والهالا همانند بازی‌های نقش‌آفرینی بسیار بزرگ شده و جارو کردن دنیای پهناور آن بیش‌تر از صد ساعت زمان می‌خواهد. در میان این نقشه‌ی بزرگ، نکات مخفی زیادی که در جوامع گیمرها به آن‌ها «ایستر اگ» (Easter Egg) گفته می‌شود وجود دارند.
',
30),
('uploads/images/ar2.png' ,
N'با اصطلاحات رایج و کاربردی دنیای ارز دیجیتال آشنا شوید' ,
N'عرفان صادقی' ,
255 ,
N'رمز ارز ها' ,
GETDATE() ,
'assets/images/porfile.png' , 
N'چند ماه پیش جدیدترین قسمت از مجموعه بازی‌های اساسینز کرید عرضه شد. بازی اساسینز کرید والهالا ماجرای قاتلان تاریخی را در سرزمین وایکینگ‌ها روایت می‌کند و تفاوت عظیمی با بازی‌های اصلی این سری دارد. البته چیزی که در این بازی حاضر هست و در دیگر بازی‌های این سری هم همیشه موجود بوده، حجم بالایی از محتوای مخفی و رازهای عجیب و غریب است. قصد داریم تا نگاهی به آن‌ها داشته باشیم تا در صورتی که آن‌ها را ندیده‌اید، غافل نمانید
سری بازی‌های اساسینز کرید این روز‌ها شباهت بیش‌تری به بازی‌های نقش‌آفرینی دارند تا اساسینز کرید. گیم‌پلی این بازی‌ها تا حد زیادی تغییر کرده و المان‌های نقش‌آفرینی زیادی به آن‌ها اضافه شده. بازی اساسینز کرید والهالا همانند بازی‌های نقش‌آفرینی بسیار بزرگ شده و جارو کردن دنیای پهناور آن بیش‌تر از صد ساعت زمان می‌خواهد. در میان این نقشه‌ی بزرگ، نکات مخفی زیادی که در جوامع گیمرها به آن‌ها «ایستر اگ» (Easter Egg) گفته می‌شود وجود دارند.
' ,
25 
),
('uploads/images/ar3.png' ,
N'بررسی بازی سینگینگ مانستر ' ,
N'عرفان صادقی' ,
405 ,
N'بازی رایانه ای' ,
GETDATE() ,
'assets/images/porfile.png' , 
N'چند ماه پیش جدیدترین قسمت از مجموعه بازی‌های اساسینز کرید عرضه شد. بازی اساسینز کرید والهالا ماجرای قاتلان تاریخی را در سرزمین وایکینگ‌ها روایت می‌کند و تفاوت عظیمی با بازی‌های اصلی این سری دارد. البته چیزی که در این بازی حاضر هست و در دیگر بازی‌های این سری هم همیشه موجود بوده، حجم بالایی از محتوای مخفی و رازهای عجیب و غریب است. قصد داریم تا نگاهی به آن‌ها داشته باشیم تا در صورتی که آن‌ها را ندیده‌اید، غافل نمانید.
سری بازی‌های اساسینز کرید این روز‌ها شباهت بیش‌تری به بازی‌های نقش‌آفرینی دارند تا اساسینز کرید. گیم‌پلی این بازی‌ها تا حد زیادی تغییر کرده و المان‌های نقش‌آفرینی زیادی به آن‌ها اضافه شده. بازی اساسینز کرید والهالا همانند بازی‌های نقش‌آفرینی بسیار بزرگ شده و جارو کردن دنیای پهناور آن بیش‌تر از صد ساعت زمان می‌خواهد. در میان این نقشه‌ی بزرگ، نکات مخفی زیادی که در جوامع گیمرها به آن‌ها «ایستر اگ» (Easter Egg) گفته می‌شود وجود دارند.
' , 
25
) ,
('uploads/images/ar4.png' ,
N'چگونه تبدیل شدن به یک توسعه دهنده خودآموز زندگی مرا تغییر داد' ,
N'نگین ملکی' ,
220 ,
N'برنامه نویسی' ,
GETDATE() ,
'assets/images/porfile.png' , 
N'چند ماه پیش جدیدترین قسمت از مجموعه بازی‌های اساسینز کرید عرضه شد. بازی اساسینز کرید والهالا ماجرای قاتلان تاریخی را در سرزمین وایکینگ‌ها روایت می‌کند و تفاوت عظیمی با بازی‌های اصلی این سری دارد. البته چیزی که در این بازی حاضر هست و در دیگر بازی‌های این سری هم همیشه موجود بوده، حجم بالایی از محتوای مخفی و رازهای عجیب و غریب است. قصد داریم تا نگاهی به آن‌ها داشته باشیم تا در صورتی که آن‌ها را ندیده‌اید، غافل نمانید.
سری بازی‌های اساسینز کرید این روز‌ها شباهت بیش‌تری به بازی‌های نقش‌آفرینی دارند تا اساسینز کرید. گیم‌پلی این بازی‌ها تا حد زیادی تغییر کرده و المان‌های نقش‌آفرینی زیادی به آن‌ها اضافه شده. بازی اساسینز کرید والهالا همانند بازی‌های نقش‌آفرینی بسیار بزرگ شده و جارو کردن دنیای پهناور آن بیش‌تر از صد ساعت زمان می‌خواهد. در میان این نقشه‌ی بزرگ، نکات مخفی زیادی که در جوامع گیمرها به آن‌ها «ایستر اگ» (Easter Egg) گفته می‌شود وجود دارند.
' ,
31
) ,
('uploads/images/ar5.png' ,
N'معرفی پلاتلی :پلاتلی یکی دیگر از ابزارهای تجسم داده برای زبان هایی مثل پایتون و جاوااسکریپت است' ,
N'عرفان صادقی' ,
444 ,
N'برنامه نویسی' ,
GETDATE() ,
'assets/images/porfile.png' ,
N'چند ماه پیش جدیدترین قسمت از مجموعه بازی‌های اساسینز کرید عرضه شد. بازی اساسینز کرید والهالا ماجرای قاتلان تاریخی را در سرزمین وایکینگ‌ها روایت می‌کند و تفاوت عظیمی با بازی‌های اصلی این سری دارد. البته چیزی که در این بازی حاضر هست و در دیگر بازی‌های این سری هم همیشه موجود بوده، حجم بالایی از محتوای مخفی و رازهای عجیب و غریب است. قصد داریم تا نگاهی به آن‌ها داشته باشیم تا در صورتی که آن‌ها را ندیده‌اید، غافل نمانید.
سری بازی‌های اساسینز کرید این روز‌ها شباهت بیش‌تری به بازی‌های نقش‌آفرینی دارند تا اساسینز کرید. گیم‌پلی این بازی‌ها تا حد زیادی تغییر کرده و المان‌های نقش‌آفرینی زیادی به آن‌ها اضافه شده. بازی اساسینز کرید والهالا همانند بازی‌های نقش‌آفرینی بسیار بزرگ شده و جارو کردن دنیای پهناور آن بیش‌تر از صد ساعت زمان می‌خواهد. در میان این نقشه‌ی بزرگ، نکات مخفی زیادی که در جوامع گیمرها به آن‌ها «ایستر اگ» (Easter Egg) گفته می‌شود وجود دارند.
' , 25
);


create table listItemImage (
id int primary key IDENTITY(1,1) , 
imageItemList nvarchar(100) ,
userItemList nvarchar(100) ,
likeitemList int ,
titleItemList nvarchar(100) 
)

insert into listItemImage (
imageItemList,
userItemList ,
likeitemList ,
titleItemList 
) values
('uploads/images/pic1.png' ,
N'ملیکا عزیزی' ,
120 ,
N'سالیدیتی چیست؛ معرفی زبان معروف برنامه‌نویسی ...ع' 
) ,
('uploads/images/pic2.png' ,
N'عرفان صادقی ',
120 ,
N'سالیدیتی چیست؛ معرفی زبان معروف برنامه‌نویسی ...ع' 
) ,
('uploads/images/pic3.jpg' ,
N'نکین ملکی' ,
44 ,
N'سالیدیتی چیست؛ معرفی زبان معروف برنامه‌نویسی ...ع' 
) ,
('uploads/images/pic4.jpg' ,
N'ملیکا عزیزی' ,
100 ,
N'سالیدیتی چیست؛ معرفی زبان معروف برنامه‌نویسی ...ع' 
) 

create table listItemArticles (
    id int primary key IDENTITY(1,1),
    articleId int not null,
    nameList nvarchar(100),
    CONSTRAINT FK_listItemArticles_Articles FOREIGN KEY (ArticleId) REFERENCES Articles(id)
)

create table padcastsList (
id int primary key identity(1,1) ,
namePadcast nvarchar(100) ,
imageUrlPadcast text , 
nameUserPadcast nvarchar(100) ,
imageUrlUserName text 
)

create table playListPadcasts (
id int primary key identity(1,1) ,
idPadcast int not null ,
padcastFileNameList nvarchar(max) ,
padcastFileList text  ,
CONSTRAINT FK_playListPadcasts_padcastsList foreign key (idPadcast) references padcastsList(id) 
)

insert into padcastsList ( namePadcast , imageUrlPadcast ,nameUserPadcast , imageUrlUserName , userId ) 
values
(N'جافکری' ,'uploads/images/j.jpg' , N'امیرعلی' , 'uploads/images/porfile.png' , 32 ) ,
(N'جافکری' , 'uploads/images/j2.jpg' , N'عرفان صادقی' , 'uploads/images/porfile.png' , 25 ) ,
(N'جافکری' , 'uploads/images/j3.jfif' , N'عرفان صادقی ' , 'uploads/images/porfile.png' , 25 ) ,
(N'بنفش' , 'uploads/images/b1.jfif' , N'نگین' , 'uploads/images/profile.jpg'  , 31) , 
(N'بنفش' , 'uploads/images/b2.jfif' , N'ملیکا' , 'uploads/images/profile2.jpg' , 30 ) , 
(N'بنفش' , 'uploads/images/b3.jfif' , N'نگین' , 'uploads/images/pic1.png' , 31) 

select * from playListPadcasts

insert into playListPadcasts (idPadcast , padcastFileNameList , padcastFileList , choseTimeListPodcast) 
values
(25 , N'قسمت اول : هدف گذاری ' , 'uploads/audio/j1.mp3' , '56:37') ,
(25 , N'قسمت دوم : قانون طلایی' , 'uploads/audio/j2.mp3' , '37:21') ,
(25 , N'قسمت سوم : بازی زندگی' , 'uploads/audio/j4.mp3' , '37:08') ,
(24 , N'قسمت اول : معیارهای انتخاب  شریک زندگی چیست' , 'uploads/audio/j3.mp3' , '33:24') ,
(24 , N'قسمت دوم : رشد فردی' , 'uploads/audio/j5.mp3' , '49:30') ,
(26 , N'قسمت اول : احساس گم شدن ' , 'uploads/audio/j6.mp3' , '54:59') ,
(26 , N'قسمت دوم : انگیزه ' , 'uploads/audio/j7.mp3' , '46:27') ,
(27 , N'قسمت اول : توهمات ' , 'uploads/audio/b1.mp3' , '49:47') ,
(27 , N'قسمت دوم : ادبیات غیر داستانی ' , 'uploads/audio/b2.mp3' , '01:06:58') ,
(28 , N'قسمت اول : خیالبافی کردن  ' , 'uploads/audio/b3.mp3' , '01:22:32') ,
(29 , N'قسمت اول : راز درمورد رابطه   ' , 'uploads/audio/b5.mp3' , '01:12:32') 


CREATE TABLE userList (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100),
    family NVARCHAR(100),
    phoneNumber VARCHAR(15),  -- تغییر از INT به VARCHAR برای شماره موبایل
    email VARCHAR(100) NOT NULL ,
    password NVARCHAR(255),  -- برای هش پسورد فضا کافی باشه
    urlImageProfile NVARCHAR(500),
    registrationDate DATETIME DEFAULT GETDATE(),
    isActive BIT DEFAULT 1  -- برای غیرفعال کردن کاربر بدون حذف
);

CREATE TABLE saveArticles (
    id INT PRIMARY KEY IDENTITY(1,1),
    userId INT NOT NULL,
    articlesId INT NOT NULL,
    isSaveArticles BIT NOT NULL DEFAULT 0,  -- پیش‌فرض ذخیره شده
    savedAt DATETIME DEFAULT GETDATE(),  -- زمان ذخیره‌سازی
    CONSTRAINT FK_UserId_UserList 
        FOREIGN KEY (userId) REFERENCES userList(id)
        ON DELETE CASCADE,  -- اگه کاربر حذف شد، سیوهایش هم حذف بشه
    CONSTRAINT FK_Articles_Id 
        FOREIGN KEY (articlesId) REFERENCES Articles(id)
        ON DELETE CASCADE,  -- اگه مقاله حذف شد، سیوهایش هم حذف بشه
    CONSTRAINT UQ_User_Article UNIQUE (userId, articlesId)  -- هر کاربر هر مقاله رو فقط یکبار می‌تونه سیو کنه
);

CREATE TABLE ArticleCategories (
    ArticleId INT NOT NULL,
    CategoryId INT NOT NULL,

    CONSTRAINT FK_ArticleCategories_Articles
        FOREIGN KEY (ArticleId) REFERENCES Articles(id),

    CONSTRAINT FK_ArticleCategories_Categories
        FOREIGN KEY (CategoryId) REFERENCES Category(id),

    CONSTRAINT PK_ArticleCategories
        PRIMARY KEY (ArticleId, CategoryId)
);

select * from  padcastsList
delete padcastsList where id= 20
select * from  playListPadcasts
delete playListPadcasts where id = 40

update padcastsList  
set nameUserPadcast = N'عرفان صادقی ' 
where id =11 

select * from ArticleCategories


delete from Articles where id = 37 

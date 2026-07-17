 
CREATE DATABASE K3_4

USE K3_4


CREATE TABLE GNDERR
(
    id_G     UNIQUEIDENTIFIER PRIMARY KEY,
    name_G   VARCHAR (50) NOT NULL  -- صبي / بنت
)

CREATE TABLE brand
(
    brand_id   UNIQUEIDENTIFIER PRIMARY KEY,
    brand_name  VARCHAR(100)  
)


CREATE TABLE customer
    (
    customer_id   UNIQUEIDENTIFIER PRIMARY KEY,
    customer_name   VARCHAR (100) ,
    customer_phone  VARCHAR (15) ,
    id_GNDER    UNIQUEIDENTIFIER FOREIGN KEY REFERENCES GNDERR (ID_G)   -- مفتاح خارجي لجدول النوع
    )
 

 CREATE TABLE product_
   (
    product_id      UNIQUEIDENTIFIER PRIMARY KEY,
    product_name    VARCHAR (200) NOT NULL,
    product_price   INT NOT NULL ,
     id_br    UNIQUEIDENTIFIER FOREIGN KEY REFERENCES brand ( brand_id )  -- مفتاح خارجي لجدول العلامة

   )

   CREATE TABLE bill
   (
    invoice_id      UNIQUEIDENTIFIER PRIMARY KEY,
    id_cus     UNIQUEIDENTIFIER FOREIGN KEY REFERENCES customer( customer_id),
    id_pr     UNIQUEIDENTIFIER FOREIGN KEY REFERENCES product_(product_id)
    
    )
  
    /* هون الادخال يلي بدو يصير */ 

    
    
  insert into GNDERR values
  (NEWID(),'ذكر '),
  (NEWID(),'مؤنث')

  SELECT * FROM GNDERR ;

       
  insert into brand values
  (NEWID(), 'Apple'),--/1/
  (NEWID(), 'Samsung'),--/2/
  (NEWID(), 'Sony'),--/3/--
  (NEWID(), 'Nike')--4--

  SELECT * FROM brand;


  /* هون الاساس بس بدنا نركز */

  insert into customer values --هون عنا ايدي و اسم ورقم الهاتف ونوع الزبون 
(NEWID(),'amad','09564123','EC2AAE2F-71A5-483A-82FA-E692D7F2A630'),
(NEWID(),'fofo','09564135','D0775F4F-9EAB-4AA2-B50A-ABC467500FC2'),
(NEWID(),'mhsen','06548897','EC2AAE2F-71A5-483A-82FA-E692D7F2A630'),
(NEWID(),'soso','09564871','D0775F4F-9EAB-4AA2-B50A-ABC467500FC2'),
(NEWID(),'mhamed','095684215','EC2AAE2F-71A5-483A-82FA-E692D7F2A630'),
(NEWID(),'meme','095654782','D0775F4F-9EAB-4AA2-B50A-ABC467500FC2'),
(NEWID(),'yoesef','0554988524','EC2AAE2F-71A5-483A-82FA-E692D7F2A630'),
(NEWID(),'rame','09564458','EC2AAE2F-71A5-483A-82FA-E692D7F2A630')

SELECT * FROM customer;



insert into product_ values -- هون رقم الفاتورة و اسم المنتج وسعر وعلامة التجارية 
(NEWID(), 'phoon 15 Pro', 300, 'A7B2D53D-E9A6-4E7F-A50A-E2FB72991A77'),
(NEWID(), 'Samsung Galaxy S24', 700, '07915636-656B-4163-BF1E-E6DA68D97AFB'),
(NEWID(),'phoon',500,'07915636-656B-4163-BF1E-E6DA68D97AFB'),
(NEWID(),'labtob',1500,'07915636-656B-4163-BF1E-E6DA68D97AFB'),
(NEWID(),'labtob',1200,'A7B2D53D-E9A6-4E7F-A50A-E2FB72991A77'),
(NEWID(),'phoon',600,'A7B2D53D-E9A6-4E7F-A50A-E2FB72991A77'),
(NEWID(),'phoon',100,'72996454-7039-47D2-8C58-0F0DF3860520'),
(NEWID(), 'Sony WH-1000XM5', 120, 'E4B0A4DA-9989-4BCA-A0C8-3276B7AA809C'),
(NEWID(), 'Nike Air Max', 300, '72996454-7039-47D2-8C58-0F0DF3860520'),
(NEWID(), 'iPad Pro', 290, 'A7B2D53D-E9A6-4E7F-A50A-E2FB72991A77')

SELECT * FROM product_ ;



insert into bill values --- رقم الفاتورة رقم الزبون رقم المنتج 
(NEWID(), 'E3E12934-7A0F-40C8-AED3-0AE0EAD8D8FE', '84CEC457-1B80-473C-8617-0D70DA764586' ),
(NEWID(), 'CB81D480-F65B-43D1-89ED-4DEF2B5F51D4', 'D2D9AC23-EB6A-4C8F-ABE2-2F9DF2B8B60D'),
(NEWID(), 'DFE0C555-ECBA-489F-A178-74C638E7FFD7', '4970D8C1-5CFA-4C9D-A16E-4314A00021CD'),
(NEWID(), '9C51DCF2-D520-45EC-B557-82DA68F4901E', '0A7C23C5-061D-4179-AA55-92E7FD4728AE'),
(NEWID(), 'BE3F51BC-A2F8-43A7-A01F-9463F782190D', 'ED35EA35-917F-4E07-AC2F-CEB0361307A6'),
(NEWID(), 'B8AFE1CC-1872-4422-B37A-CA2458F4B764', '129D217B-D901-40F7-8F30-E30CB42A9466'),
(NEWID(), '673E16EE-29B0-4B23-8CD3-CA92A970112A', '006B6046-ADF1-4B89-9E0F-F1C91F9D243E'),
(NEWID(), 'DFE0C555-ECBA-489F-A178-74C638E7FFD7', 'BF8DEFAC-1120-4419-862D-FAEA31101737'),
(NEWID(), 'E3E12934-7A0F-40C8-AED3-0AE0EAD8D8FE', 'ED35EA35-917F-4E07-AC2F-CEB0361307A6'),
(NEWID(),'673E16EE-29B0-4B23-8CD3-CA92A970112A' , '0A7C23C5-061D-4179-AA55-92E7FD4728AE'),
(NEWID(), 'CB81D480-F65B-43D1-89ED-4DEF2B5F51D4', 'D2D9AC23-EB6A-4C8F-ABE2-2F9DF2B8B60D')
 
 SELECT * FROM bill;

 

SELECT  p.product_name AS "اسم المنتج", 
b.brand_name AS "اسم العلامة التجارية"
FROM product_ p
INNER JOIN brand b ON p.id_br = b.brand_id



SELECT 
    p.product_name AS "اسم المنتج",
    b.brand_name AS "اسم العلامة التجارية"
FROM product_ p
LEFT JOIN brand b ON p.id_br = b.brand_id


SELECT 
    p.product_name AS "اسم المنتج",
    b.brand_name AS "اسم العلامة التجارية"
FROM product_ p
RIGHT JOIN brand b ON p.id_br = b.brand_id


SELECT 
    p.product_name AS "اسم المنتج",
    b.brand_name AS "اسم العلامة التجارية"
FROM product_ p
FULL  JOIN brand b ON p.id_br = b.brand_id


SELECT 
    i.invoice_id AS "رقم الفاتورة",
    c.customer_name AS "اسم الزبون",
    p.product_name AS "اسم المنتج",
    p.product_price AS "سعر المنتج"
FROM bill i
INNER JOIN customer c ON i.id_cus = c.customer_id
INNER JOIN product_ p ON i.id_pr = p.product_id


/* هههوووووو لازم هون استراحة مجاهد ههههه*/


/* هون التخبيص الأكبر */


SELECT 
    i.invoice_id AS "رقم الفاتورة",
    c.customer_name AS "اسم الزبون",
    c.customer_phone AS "رقم هاتف الزبون",
    t.name_G AS "اسم نوع الزبون",
    p.product_name AS "اسم المنتج",
    p.product_price AS "سعر المنتج",
    b.brand_name AS "العلامة التجارية"
FROM bill i
INNER JOIN customer c ON i.id_cus = c.customer_id
INNER JOIN GNDERR t ON c.id_GNDER = t.id_G
INNER JOIN product_ p ON i.id_pr = p.product_id
INNER JOIN brand b ON p.id_br = b.brand_id

/*

SELECT 
    c.customer_name AS "اسم الزبون",
    c.customer_phone AS "رقم هاتف الزبون",
    g.name_G AS "اسم نوع الزبون",
    p.product_name AS "اسم المنتج",
    p.product_price AS "سعر المنتج",
    b.brand_name AS "العلامة التجارية"
FROM bill i
INNER JOIN customer c ON i.id_cus = c.customer_id
INNER JOIN GNDERR g ON c.customer_id = g.id_G
INNER JOIN product_ p ON i.id_pr = p.product_id
INNER JOIN brand b ON p.id_br = b.brand_id
*/
-- الاستعلام الصحيح 
SELECT 
    c.customer_name AS "اسم الزبون",
    c.customer_phone AS "رقم هاتف الزبون",
    g.name_G AS "اسم نوع الزبون",
    p.product_name AS "اسم المنتج",
    p.product_price AS "سعر المنتج",
    b.brand_name AS "العلامة التجارية"
FROM bill i
INNER JOIN customer c ON i.id_cus = c.customer_id
INNER JOIN GNDERR g ON c.id_GNDER = g.id_G   -- ← هون التغيير
INNER JOIN product_ p ON i.id_pr = p.product_id
INNER JOIN brand b ON p.id_br = b.brand_id;
  

  /* هون بدنا نبلش بل شكلون */

  
-- 1. عدد الزبائن من كل نوع
SELECT 
    g.name_G AS "النوع",
    COUNT(*) AS "العدد"
FROM customer c
INNER JOIN GNDERR g ON c.id_GNDER = g.id_G
GROUP BY g.name_G;

-- 2. عدد الزبائن الرجال فقط
SELECT 
    COUNT(*) AS "عدد الرجال"
FROM customer c
INNER JOIN GNDERR g ON c.id_GNDER = g.id_G


-- 3. عدد المنتجات من كل ماركة
SELECT 
    b.brand_name AS "العلامة التجارية",
    COUNT(*) AS "عدد المنتجات"
FROM product_ p
INNER JOIN brand b ON p.id_br = b.brand_id
GROUP BY b.brand_name
ORDER BY COUNT(*) DESC;

-- 4. عدد المنتجات حسب النوع (باستخدام اسم المنتج)
SELECT 
    product_name AS "نوع المنتج",
    COUNT(*) AS "العدد"
FROM product_
GROUP BY product_name
ORDER BY COUNT(*) DESC;

-- 5. مجموع مشتريات كل زبون
SELECT 
    c.customer_name AS "اسم الزبون",
    SUM(p.product_price) AS "المجموع الكلي"
FROM bill i
INNER JOIN customer c ON i.id_cus = c.customer_id
INNER JOIN product_ p ON i.id_pr = p.product_id
GROUP BY c.customer_id, c.customer_name
ORDER BY SUM(p.product_price) DESC;

-- 6. عدد المنتجات التي انباعت (حسب الفواتير)
SELECT 
    p.product_name AS "اسم المنتج",
    COUNT(*) AS "عدد المبيعات"
FROM bill i
INNER JOIN product_ p ON i.id_pr = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY COUNT(*) DESC;

-- 7. أرباح المنتجات حسب النوع (باستخدام اسم المنتج)
SELECT 
    p.product_name AS "نوع المنتج",
    SUM(p.product_price) AS "إجمالي الأرباح"
FROM bill i
INNER JOIN product_ p ON i.id_pr = p.product_id
GROUP BY p.product_name
ORDER BY SUM(p.product_price) DESC;

-- ============================================================
--                    التحقق من صحة البيانات
-- ============================================================

SELECT 'إجمالي الزبائن' AS "البيان", COUNT(*) AS "العدد" FROM customer
UNION ALL
SELECT 'إجمالي المنتجات', COUNT(*) FROM product_
UNION ALL
SELECT 'إجمالي الفواتير', COUNT(*) FROM bill
UNION ALL
SELECT 'إجمالي الأرباح الكلي', SUM(p.product_price) 
FROM bill i
INNER JOIN product_ p ON i.id_pr = p.product_id;

-----------------------------------------------------------------------

---هون عنا عمل ابروسيجرات ---


----1-- هون عم استدعي عدد الرجال او نساء يلي عندي 
CREATE PROC COM_MAEM @NAEM VARCHAR(200) AS BEGIN
SELECT COUNT(*) AS "عدد الزبائن " FROM customer c
    INNER JOIN GNDERR g ON c.id_GNDER = g.id_G
    WHERE g.name_G = @NAEM;
END;

GO;
EXEC COM_MAEM 'ذكر ';
EXEC COM_MAEM 'مؤنث';


-----2-- عدد المنتجات حسب الأسم المدخل 
-- مبدء الوظيفة يلي قبل نفس
--(عدد أنواع المنتج بغض النظر عن الماركة )

CREATE PROC COM_PRODUCT @NAME_PROD VARCHAR (50) AS 
  SELECT   COUNT(*) AS "عدد المنتجات"  FROM product_
    WHERE product_name = @NAME_PROD;

GO ;


 EXEC COM_PRODUCT 'phoon';
  EXEC COM_PRODUCT 'labtob';
  

  --------3--- بعت أسم المنتج بيعطيني أديش ربح منو

  CREATE PROC SUM_PROFIT @NAME_PROFIT VARCHAR (50) AS 
  SELECT      p.product_name AS "اسم المنتج",
        SUM(p.product_price) AS "إجمالي الأرباح"
    FROM bill i
      INNER JOIN product_ p ON i.id_pr = p.product_id
    WHERE p.product_name = @NAME_PROFIT
    GROUP BY p.product_name;

    GO; 

 EXEC SUM_PROFIT 'phoon';
  EXEC SUM_PROFIT 'labtob';

  ------


  ----4--- أبعت اسم الزبون بيعطني أديش ربحي منو


  CREATE PROCEDURE CUSTOMER_NAME @NAME_COST VARCHAR(50)
AS
    SELECT 
        c.customer_name AS "اسم الزبون",
        SUM(p.product_price) AS "إجمالي الأرباح"
    FROM bill i
    INNER JOIN customer c ON i.id_cus = c.customer_id
    INNER JOIN product_ p ON i.id_pr = p.product_id
    WHERE c.customer_name = @NAME_COST
    GROUP BY c.customer_name;

    GO;

    EXEC CUSTOMER_NAME 'amad'
    EXEC CUSTOMER_NAME 'fofo'
    EXEC CUSTOMER_NAME 'soso'

    


    ------5---- سم العلامة التجارية يقلي أديش ربحت منها 

    CREATE PROCEDURE SUM_@TEJARA @NAME_TEJARA VARCHAR(100)
AS
    SELECT 
        b.brand_name AS "العلامة التجارية",
        SUM(p.product_price) AS "إجمالي الأرباح"
    FROM bill i
    INNER JOIN product_ p ON i.id_pr = p.product_id
    INNER JOIN brand b ON p.id_br = b.brand_id
    WHERE b.brand_name = @NAME_TEJARA
    GROUP BY b.brand_name;

    GO;

    EXEC SUM_@TEJARA 'Apple';
       EXEC SUM_@TEJARA 'Samsung';
          EXEC SUM_@TEJARA 'Sony';


          ------------6------ تجبلي أرباح المنتاج المحلية يعني بدون علامة تجارية

CREATE PROCEDURE sum_prod @name_prod VARCHAR(50)  AS
    SELECT 
        p.product_name AS "اسم المنتج",
        p.product_price AS "سعر المنتج"
    FROM product_ p
    WHERE p.id_br   IS NULL;
    
    go;

    exec sum_prod 'Apple' ;
    ---------- النهاية 

    CREATE PROCEDURE fllu_null as

    SELECT 
        p.product_name AS "اسم المنتج",
        p.product_price AS "سعر المنتج",
        'منتج محلي' AS "العلامة التجارية"
    FROM product_ p
    WHERE p.id_br IS NULL;
GO;

 EXEC fllu_null ;
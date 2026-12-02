--CREATE DATABASE PORTFOLIO_RFM;
--DROP SCHEMA IF EXISTS RFM;

CREATE SCHEMA rfm;
GO
-- فایلارو وارد میکنیم

-- بررسی یکتا بودن ایدی
SELECT customer_id, COUNT(*) AS cnt
FROM RFM.customer_info
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT customer_id, COUNT(*) AS cnt
FROM rfm.customer_credit
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- ساخت جدول اصلی مشتریان
CREATE TABLE RFM.customer
(
    customer_id NVARCHAR(10) NOT NULL,
    signup_date DATE NULL,
    club_grade NVARCHAR(8) NULL,
    wallet_balance MONEY NULL,

    CONSTRAINT PK_customer
        PRIMARY KEY (customer_id)
);
GO

INSERT INTO RFM.customer
(
    customer_id,
    signup_date,
    club_grade,
    wallet_balance
)
SELECT
    i.customer_id,
    i.signup_date,
    i.customer_club_grade,
    ISNULL(c.wallet_balance, 0)
FROM RFM.customer_info i
LEFT JOIN RFM.customer_credit c
    ON i.customer_id = c.customer_id;
GO

SELECT TOP 5* FROM rfm.customer

-- ساخت جدول فاکتورها
CREATE TABLE rfm.transactions
(
    transaction_id NVARCHAR(10) NOT NULL,
    customer_id NVARCHAR(10) NOT NULL,
    transaction_date DATE NULL,
    product_category NVARCHAR(50) NULL,
    net_sales MONEY NULL,
    gross_sales MONEY NULL,
    quantity INT NULL,

    CONSTRAINT PK_customer_transaction
        PRIMARY KEY (transaction_id),

    CONSTRAINT FK_transaction_customer
        FOREIGN KEY (customer_id)
        REFERENCES rfm.customer(customer_id)
);
GO
-- 
INSERT INTO rfm.transactions
(
    transaction_id,
    customer_id,
    transaction_date,
    product_category,
    net_sales,
    gross_sales,
    quantity
)
SELECT
    transaction_id,
    customer_id,
    transaction_date,
    product_category,
    net_sales,
    gross_sale,
    quantity
FROM rfm.customer_transaction;
GO

SELECT TOP 5* FROM rfm.customer
-----------------------------------
-- جدول اصلی انالیز
-----------------------------------
DROP TABLE IF EXISTS rfm.customer_rfm;
GO

DECLARE @AnalysisDate DATE;

SELECT @AnalysisDate = MAX(transaction_date)
FROM rfm.customer_transaction;

WITH RFM_Base AS
(
    SELECT
        c.customer_id,

        DATEDIFF
        (
            DAY,
            MAX(t.transaction_date),
            @AnalysisDate
        ) AS recency,

        COUNT(DISTINCT t.transaction_id) AS frequency,

        SUM(ISNULL(t.net_sales, 0)) AS monetary

    FROM rfm.customer c

    LEFT JOIN rfm.transactions t
        ON c.customer_id = t.customer_id

    GROUP BY
        c.customer_id
)

SELECT
    customer_id,
    recency,
    frequency,
    monetary
INTO rfm.customer_rfm
FROM RFM_Base;
GO

SELECT * FROM rfm.customer_rfm
GO

-- امتیاز یک تا پنج
ALTER TABLE RFM.customer_rfm
ADD
    R_Score INT,
    F_Score INT,
    M_Score INT,
    RFM_Score VARCHAR(3),
    RFM_Total INT;
GO

WITH Scored AS
(
    SELECT
        customer_id,

        NTILE(5) OVER
        (
            ORDER BY recency DESC
        ) AS R_Score,

        NTILE(5) OVER
        (
            ORDER BY frequency ASC
        ) AS F_Score,

        NTILE(5) OVER
        (
            ORDER BY monetary ASC
        ) AS M_Score

    FROM RFM.customer_rfm
    WHERE frequency > 0
)
UPDATE r
SET
    R_Score = s.R_Score,
    F_Score = s.F_Score,
    M_Score = s.M_Score,

    RFM_Score =
        CONCAT(
            s.R_Score,
            s.F_Score,
            s.M_Score
        ),

    RFM_Total =
        s.R_Score +
        s.F_Score +
        s.M_Score

FROM RFM.customer_rfm r
INNER JOIN Scored s
    ON r.customer_id = s.customer_id;
GO

-- اضافه کردن ستون های کش بک، دسته بندی و ووچر

ALTER TABLE rfm.customer_rfm
ADD
    customer_segment VARCHAR(20),
    wallet_credit INT,
    voucher_amount MONEY;
GO


UPDATE r
SET r.wallet_credit = c.wallet_balance
FROM rfm.customer_rfm AS r
INNER JOIN rfm.customer_credit AS c
    ON r.customer_id = c.customer_id;


DECLARE @AnalysisDate DATE;
SELECT @AnalysisDate = MAX(transaction_date)
FROM rfm.customer_transaction;
UPDATE r
SET customer_segment =
    CASE

        -- 1. NEW
        WHEN DATEDIFF(DAY, c.signup_date, @AnalysisDate) <= 90
             AND ISNULL(r.frequency, 0) <= 1
        THEN 'New'

        -- 2. REACTIVATION
        WHEN r.recency > 180
             AND r.frequency >= 2
        THEN 'Reactivation'

        -- 3. AT-RISK
        WHEN r.recency BETWEEN 91 AND 180
             AND
             (
                 r.frequency >= 3
                 OR r.R_Score >= 3
                 OR r.M_Score >= 3
             )
        THEN 'At-Risk'

        -- 4. ACTIVE GROWTH
        WHEN r.recency <= 90
             AND
             (
                 r.R_Score >= 4
                 OR r.F_Score >= 3
                 OR r.M_Score >= 3
             )
        THEN 'Active Growth'
        -- 
        ELSE 'Active Growth'

    END
FROM rfm.customer_rfm r
INNER JOIN rfm.customer c
    ON r.customer_id = c.customer_id;

-----------------------------------
-- قوانین ووچر
-----------------------------------

UPDATE rfm.customer_rfm
SET voucher_amount =
    CASE

 -- NEW
        WHEN customer_segment = 'New'
             AND wallet_credit < 100
            THEN 300

        WHEN customer_segment = 'New'
             AND wallet_credit  BETWEEN 100 AND 200
            THEN 250

        WHEN customer_segment = 'New'
             AND wallet_credit  BETWEEN 200 AND 300
            THEN 200

        WHEN customer_segment = 'New'
            THEN 150

 -- Active Growth
        WHEN customer_segment = 'Active Growth'
             AND wallet_credit < 100
            THEN 300

        WHEN customer_segment = 'Active Growth'
             AND wallet_credit  BETWEEN 100 AND 200
            THEN 250

        WHEN customer_segment = 'Active Growth'
             AND wallet_credit  BETWEEN 200 AND 300
            THEN 200

        WHEN customer_segment = 'Active Growth'
            THEN 150


 -- AT RISK
        WHEN customer_segment = 'At-Risk'
             AND wallet_credit < 100
            THEN 300

        WHEN customer_segment = 'At-Risk'
             AND wallet_credit  BETWEEN 100 AND 200
            THEN 250

        WHEN customer_segment = 'At-Risk'
             AND wallet_credit  BETWEEN 200 AND 300
            THEN 200

        WHEN customer_segment = 'At-Risk'
            THEN 150
     

 -- Reactivation
        WHEN customer_segment = 'Reactivation'
             AND wallet_credit < 100
            THEN 300

        WHEN customer_segment = 'Reactivation'
             AND wallet_credit  BETWEEN 100 AND 200
            THEN 250

        WHEN customer_segment = 'Reactivation'
             AND wallet_credit  BETWEEN 200 AND 300
            THEN 200

        WHEN customer_segment = 'Reactivation'
            THEN 150
    
    END;
GO


-------------------
-- result

SELECT customer_segment, voucher_amount, COUNT(*) AS count_customer 
FROM rfm.customer_rfm
GROUP BY customer_segment, voucher_amount
ORDER BY customer_segment

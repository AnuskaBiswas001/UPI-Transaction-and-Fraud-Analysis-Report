Create Database UPI_Transaction;

Create Table customer_master
(
customer_id VARCHAR(50) PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
mobile_number VARCHAR(10) NOT NULL UNIQUE,
age INT CHECK(age BETWEEN 18 AND 100),
gender VARCHAR(10) CHECK(gender in('male','female','other')),
region VARCHAR(50),
date_joined DATE NOT NULL,
is_business_user BOOLEAN NOT NULL,
risk_score DECIMAL(3,2) CHECK(risk_score BETWEEN 0 AND 1) NOT NULL
);

Create Table customer_feedback_surveys
(
feedback_id VARCHAR(50) PRIMARY KEY,
customer_id VARCHAR(50) NOT NULL,
date_submitted DATE NOT NULL,
feedback_text TEXT,
satisfaction_score INT CHECK(satisfaction_score BETWEEN 1 AND 5),
issue_type VARCHAR(30) CHECK(issue_type in('fraud','transaction','app_usability','other')) NOT NULL,
resolved BOOLEAN NOT NULL,
FOREIGN KEY (customer_id) REFERENCES customer_master(customer_id)
);

Create Table device_info
(
device_id VARCHAR(50) PRIMARY KEY,
customer_id VARCHAR(50) NOT NULL,
device_type VARCHAR(30) CHECK(device_type in('android','tablet','feature_phone','ios'))NOT NULL,
app_version VARCHAR(10),
is_rooted BOOLEAN NOT NULL,
last_active DATE NOT NULL,
FOREIGN KEY (customer_id) REFERENCES customer_master(customer_id)
);

Create Table upi_account_details
(
upi_id VARCHAR(50) PRIMARY KEY,
customer_id VARCHAR(50) NOT NULL,
bank_name VARCHAR(30) NOT NULL,
account_type VARCHAR(30) NOT NULL,
date_added DATE NOT NULL,
status VARCHAR(30) CHECK(status in('active','blocked','suspended'))NOT NULL,
FOREIGN KEY (customer_id) REFERENCES customer_master(customer_id)
);

Create Table merchant_info
(
merchant_id VARCHAR(50) PRIMARY KEY,
merchant_name VARCHAR(100) NOT NULL,
merchant_type VARCHAR(30) NOT NULL,
region VARCHAR(50) CHECK(region in('central','north','south','east','west'))NOT NULL,
onboard_date DATE NOT NULL,
risk_score DECIMAL(3,2) CHECK(risk_score BETWEEN 0 AND 1) NOT NULL
);

Create Table upi_transaction_history
(
transaction_id VARCHAR(50),
upi_id VARCHAR(50) NOT NULL,
customer_id VARCHAR(50) NOT NULL,
timestamp DATE NOT NULL,
amount DECIMAL(12,2) CHECK(amount > 0) NOT NULL,
transaction_type VARCHAR(50) CHECK(transaction_type in('receive','send','merchant_payment','bill_pay')) NOT NULL,
merchant_id VARCHAR(50),
counterparty_upi VARCHAR(50),
status VARCHAR(20) CHECK(status in('success','failed','pending')) NOT NULL,
device_id VARCHAR(50),
device_type VARCHAR(30) CHECK(device_type in('android','tablet','feature_phone','ios'))NOT NULL,
channel VARCHAR(30) CHECK(channel in('app','intent','qr_code'))NOT NULL,
fraud_flag BOOLEAN NOT NULL,
reversal_flag BOOLEAN NOT NULL,
failure_reason VARCHAR(100)
);

UPDATE upi_transaction_history
Set merchant_id = NULL
Where TRIM(merchant_id) = '';

Select COUNT(*)
From upi_transaction_history 
Where transaction_id IS NULL;

Select transaction_id, COUNT(*) AS duplicates
From upi_transaction_history
Group By transaction_id
Having COUNT(*) > 1;

ALTER TABLE upi_transaction_history ADD PRIMARY KEY(transaction_id);
ALTER TABLE upi_transaction_history ADD FOREIGN KEY(upi_id) REFERENCES upi_account_details(upi_id);
ALTER TABLE upi_transaction_history ADD FOREIGN KEY(customer_id) REFERENCES customer_master(customer_id);
ALTER TABLE upi_transaction_history ADD FOREIGN KEY(device_id) REFERENCES device_info(device_id);
ALTER TABLE upi_transaction_history ADD FOREIGN KEY(merchant_id) REFERENCES merchant_info(merchant_id);

Create Table fraud_alert_history
(
alert_id VARCHAR(50) PRIMARY KEY,
transaction_id VARCHAR(50) NOT NULL,
alert_type VARCHAR(30) NOT NULL,
alert_date DATE NOT NULL,
resolved BOOLEAN NOT NULL,
resolution_date DATE,
remarks TEXT,
FOREIGN KEY (transaction_id) REFERENCES upi_transaction_history(transaction_id)
);


Select * from  merchant_info;
Select * from customer_master;
Select * from customer_feedback_surveys;
Select * from upi_account_details;
Select * from device_info;
Select * from upi_transaction_history;
Select * from fraud_alert_history;

Select count(*) as Number_of_rows from customer_master;
Select count(*) as Number_of_rows from customer_feedback_surveys;
Select count(*) as Number_of_rows from device_info;
Select count(*) as Number_of_rows from upi_account_details;
Select count(*) as Number_of_rows from merchant_info;
Select count(*) as Number_of_rows from upi_transaction_history;
Select count(*) as Number_of_rows from fraud_alert_history;

Select count(*) as Blank_rows from upi_transaction_history as U
LEFT JOIN customer_master as C
ON U.customer_id = C.customer_id
Where C.customer_id is NULL;

Select count(*) as Blank_rows from upi_transaction_history as U
LEFT JOIN upi_account_details as A
ON U.upi_id = A.upi_id
Where A.upi_id is NULL;

Select count(*) as Blank_rows from upi_transaction_history as U
LEFT JOIN device_info as D
ON U.device_id = D.device_id
Where D.device_id is NULL;

Select count(*) as Blank_rows from customer_feedback_surveys as C
LEFT JOIN customer_master as CM
ON C.customer_id = CM.customer_id
Where CM.customer_id is NULL;

Select count(*) as Blank_rows from device_info as D
LEFT JOIN customer_master as C
ON D.customer_id = C.customer_id
Where C.customer_id is NULL;

Select count(*) as Blank_rows from upi_account_details as U
LEFT JOIN customer_master as C
ON U.customer_id = C.customer_id
Where C.customer_id is NULL;

Select count(*) as Blank_rows from fraud_alert_history as F
LEFT JOIN upi_transaction_history as U
ON F.transaction_id = U.transaction_id
Where U.transaction_id is NULL;

Select M.merchant_type, sum(U.amount) as Total_transaction_amount
From merchant_info as M
INNER JOIN upi_transaction_history as U
On M.merchant_id = U.merchant_id
Group By M.merchant_type
Order By Total_transaction_amount DESC;

Select C.gender , sum(U.amount) as Total_transaction_amount
From customer_master as C
LEFT JOIN upi_transaction_history as U
On C.customer_id = U.customer_id
Group By C.gender;

Select resolved as Solved_alert_cases, count(*) as Number_of_cases
From fraud_alert_history
Group By resolved;

Select customer_id, count(*)
From customer_master
Group By customer_id
Having customer_id > 1;

Select device_id, count(*)
From device_info
Group By device_id
Having device_id > 1;

Select merchant_id, count(*)
From merchant_info
Group By merchant_id
Having merchant_id > 1;

Select upi_id, count(*)
From upi_account_details
Group By upi_id
Having upi_id > 1;

Select alert_id, count(*)
From fraud_alert_history
Group By alert_id
Having alert_id > 1;





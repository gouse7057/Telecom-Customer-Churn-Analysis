use churn;
select * from customer_data;

select Gender, count(Gender) as total_count,
count(Gender)* 100.0 / (select count(*) from customer_data) as Percentage
from customer_data
group by Gender;

select Contract, count(Contract) as total_contract,
count(Contract)*100.0 / (select count(*) from customer_data) as Percentage
from customer_data
group by Contract; 

select Customer_Status, count(Customer_Status)as total_count, sum(Total_Revenue) as TotalRev,
sum(Total_Revenue) / (select sum(Total_Revenue) from customer_data) * 100 as RevPercentage
from customer_data
group by Customer_Status;  

select State,count(State) as Total_count,
count(state)* 100 / (select count(*) from customer_data) as Percentage
from customer_data
group by State
order by Percentage desc;

select distinct Internet_Type, count(Internet_Type)
from customer_data
group by Internet_Type;

select
sum(case when Internet_Type is null then 1 else 0 end) as internt_type_Null_Count
from customer_data;

SELECT *
FROM customer_data
WHERE Internet_Type is null;

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_data SET Internet_Type = NULL WHERE TRIM(Internet_Type) = '';
UPDATE customer_data
SET
    Customer_ID = NULLIF(TRIM(Customer_ID), ''),
    Gender = NULLIF(TRIM(Gender), ''),
    Age = NULLIF(TRIM(Age), ''),
    Married = NULLIF(TRIM(Married), ''),
    State = NULLIF(TRIM(State), ''),
    Number_of_Referrals = NULLIF(TRIM(Number_of_Referrals), ''),
    Tenure_in_Months = NULLIF(TRIM(Tenure_in_Months), ''),
    Value_Deal = NULLIF(TRIM(Value_Deal), ''),
    Phone_Service = NULLIF(TRIM(Phone_Service), ''),
    Multiple_Lines = NULLIF(TRIM(Multiple_Lines), ''),
    Internet_Service = NULLIF(TRIM(Internet_Service), ''),
    Online_Security = NULLIF(TRIM(Online_Security), ''),
    Online_Backup = NULLIF(TRIM(Online_Backup), ''),
    Device_Protection_Plan = NULLIF(TRIM(Device_Protection_Plan), ''),
    Premium_Support = NULLIF(TRIM(Premium_Support), ''),
    Streaming_TV = NULLIF(TRIM(Streaming_TV), ''),
    Streaming_Movies = NULLIF(TRIM(Streaming_Movies), ''),
    Streaming_Music = NULLIF(TRIM(Streaming_Music), ''),
    Unlimited_Data = NULLIF(TRIM(Unlimited_Data), ''),
    Contract = NULLIF(TRIM(Contract), ''),
    Paperless_Billing = NULLIF(TRIM(Paperless_Billing), ''),
    Payment_Method = NULLIF(TRIM(Payment_Method), ''),
    Monthly_Charge = NULLIF(TRIM(Monthly_Charge), ''),
    Total_Charges = NULLIF(TRIM(Total_Charges), ''),
    Total_Refunds = NULLIF(TRIM(Total_Refunds), ''),
    Total_Extra_Data_Charges = NULLIF(TRIM(Total_Extra_Data_Charges), ''),
    Total_Long_Distance_Charges = NULLIF(TRIM(Total_Long_Distance_Charges), ''),
    Total_Revenue = NULLIF(TRIM(Total_Revenue), ''),
    Customer_Status = NULLIF(TRIM(Customer_Status), ''),
    Churn_Category = NULLIF(TRIM(Churn_Category), ''),
    Churn_Reason = NULLIF(TRIM(Churn_Reason), '');
    
CREATE TABLE prod_Churn AS
SELECT 
    Customer_ID,
    Gender,
    Age,
    Married,
    State,
    Number_of_Referrals,
    Tenure_in_Months,
    IFNULL(Value_Deal, 'None') AS Value_Deal,
    Phone_Service,
    IFNULL(Multiple_Lines, 'No') AS Multiple_Lines,
    Internet_Service,
    IFNULL(Internet_Type, 'None') AS Internet_Type,
    IFNULL(Online_Security, 'No') AS Online_Security,
    IFNULL(Online_Backup, 'No') AS Online_Backup,
    IFNULL(Device_Protection_Plan, 'No') AS Device_Protection_Plan,
    IFNULL(Premium_Support, 'No') AS Premium_Support,
    IFNULL(Streaming_TV, 'No') AS Streaming_TV,
    IFNULL(Streaming_Movies, 'No') AS Streaming_Movies,
    IFNULL(Streaming_Music, 'No') AS Streaming_Music,
    IFNULL(Unlimited_Data, 'No') AS Unlimited_Data,
    Contract,
    Paperless_Billing,
    Payment_Method,
    Monthly_Charge,
    Total_Charges,
    Total_Refunds,
    Total_Extra_Data_Charges,
    Total_Long_Distance_Charges,
    Total_Revenue,
    Customer_Status,
    IFNULL(Churn_Category, 'Others') AS Churn_Category,
    IFNULL(Churn_Reason , 'Others') AS Churn_Reason
FROM customer_data;

select * from prod_churn;

CREATE VIEW vw_ChurnData AS
SELECT *
FROM prod_Churn
WHERE Customer_Status IN ('Churned', 'Stayed');

CREATE VIEW vw_JoinData AS
SELECT *
FROM prod_Churn
WHERE Customer_Status = 'Joined';
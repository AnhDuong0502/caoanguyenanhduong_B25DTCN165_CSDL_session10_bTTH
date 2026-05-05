CREATE DATABASE hospital_management;
USE hospital_management;
CREATE TABLE Patients (
    Patient_ID CHAR(5) PRIMARY KEY,               
    Full_Name VARCHAR(100) NOT NULL,
    Admission_Time DATETIME DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Vitals_Logs (
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,
    Patient_ID CHAR(5),
    Heart_Rate INT CHECK (Heart_Rate > 0),
    Blood_Pressure VARCHAR(10),                   
    Record_Time DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_patient
        FOREIGN KEY (Patient_ID)
        REFERENCES Patients(Patient_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
create index idx_Patient_ID_Record_Time on Vitals_Logs(Patient_ID,Record_Time);

create view ER_Dashboard_View as
select 
p.Patient_ID,p.Full_Name,p.Admission_Time ,
ifnull(cast(v.heart_rate as char), 'pending') as heart_rate,
v.Blood_Pressure,
v.Record_Time,
case 
when  v.Heart_Rate > 120 or v.Heart_Rate<50 then 'CRITICAL'
when v.heart_rate is null then 'pending'
else  'STABLE'
end as Urgency_Level
from Patients p
left join Vitals_Logs v 
on p.Patient_ID=v.Patient_ID;
select * from ER_Dashboard_View;
 UPDATE ER_Dashboard_View
SET Heart_Rate = 200
WHERE Patient_ID = 'BN001';
INSERT INTO ER_Dashboard_View 
(Patient_ID, Full_Name, Heart_Rate)
VALUES ('BN999', 'Test User', 80);
-- vì ở đây nó có join nên nó sẽ ko có cập nhât dữ liệu và thêm dữ liệu để nó bảo vệ sự toàn vẹn của dữ liệu mẫu
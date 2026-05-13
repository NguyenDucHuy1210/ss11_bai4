CREATE DATABASE hospital_db;
USE hospital_db;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Total_Debt DECIMAL(10,2)
);

INSERT INTO Patients
VALUES
(1, 'Nguyen Van A', '0909123456', 2500000),
(2, 'Tran Thi B', '0911222333', 1800000),
(3, 'Le Van C', '0988777666', 3200000),
(4, 'Pham Thi D', '0977555444', 500000),
(5, 'Hoang Van E', '0966888999', 1200000);

DELIMITER //

CREATE PROCEDURE GetPatientDebt(
    IN p_PatientID INT,
    IN p_Phone VARCHAR(20),
    OUT o_TotalDebt DECIMAL(10,2),
    OUT o_Message VARCHAR(255)
)
BEGIN
    DECLARE v_Count INT;
    IF p_PatientID IS NULL AND p_Phone IS NULL THEN
        SET o_TotalDebt = 0;
        SET o_Message = 'Vui long nhap ID hoac So dien thoai';
    ELSE
        SELECT COUNT(*)
        INTO v_Count
        FROM Patients
        WHERE
            (Patient_ID = p_PatientID OR p_PatientID IS NULL)
        AND
            (Phone = p_Phone OR p_Phone IS NULL);
        IF v_Count = 0 THEN
            SET o_TotalDebt = 0;
            SET o_Message = 'Khong tim thay benh nhan';
        ELSE
            SELECT Total_Debt
            INTO o_TotalDebt
            FROM Patients
            WHERE
                (Patient_ID = p_PatientID OR p_PatientID IS NULL)
            AND
                (Phone = p_Phone OR p_Phone IS NULL)
            LIMIT 1;
            SET o_Message = 'Tra cuu thanh cong';
        END IF;
    END IF;
END //
DELIMITER ;
CALL GetPatientDebt(1, NULL, @debt, @msg);
SELECT @debt, @msg;
CALL GetPatientDebt(NULL, '0911222333', @debt, @msg);
SELECT @debt, @msg;
CALL GetPatientDebt(NULL, NULL, @debt, @msg);
SELECT @debt, @msg;
CALL GetPatientDebt(9999, NULL, @debt, @msg);
SELECT @debt, @msg;
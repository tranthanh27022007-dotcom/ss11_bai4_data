DELIMITER //

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15),
    OUT p_total_due DECIMAL(18,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    DECLARE v_patient_id INT;

    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET p_total_due = 0;
        SET p_message = 'Lỗi: Phải nhập ID hoặc SĐT';
    ELSE
        IF p_patient_id IS NOT NULL THEN
            SELECT patient_id INTO v_patient_id
            FROM Patients
            WHERE patient_id = p_patient_id;
        ELSE
            SELECT patient_id INTO v_patient_id
            FROM Patients
            WHERE phone = p_phone;
        END IF;
        IF v_patient_id IS NULL THEN
            SET p_total_due = 0;
            SET p_message = 'Không tìm thấy bệnh nhân';
        ELSE
            SELECT total_due INTO p_total_due
            FROM Patient_Invoices
            WHERE patient_id = v_patient_id;
            SET p_message = 'Tra cứu thành công';
        END IF;
    END IF;
END //
DELIMITER ;

CALL GetPatientDebt(1, NULL, @due, @msg);
SELECT @due, @msg;

CALL GetPatientDebt(NULL, '0912222333', @due, @msg);
SELECT @due, @msg;

CALL GetPatientDebt(NULL, NULL, @due, @msg);
SELECT @due, @msg;

CALL GetPatientDebt(999, NULL, @due, @msg);
SELECT @due, @msg;
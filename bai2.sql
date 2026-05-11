DELIMITER //
CREATE PROCEDURE TransferBed(
    IN p_Patient_ID INT, 
    IN p_New_Bed_ID INT
)
BEGIN
    -- CƠ CHẾ BẮT LỖI: Tự động ROLLBACK nếu có bất kỳ lỗi nào xảy ra (SQLEXCEPTION)
    DECLARE EXIT HANDLER FOR SQLEXCEPTION 
    BEGIN
        ROLLBACK;
        SELECT 'Lỗi hệ thống: Đã hoàn tác toàn bộ quá trình chuyển giường!' AS Message;
    END;

    -- BẮT ĐẦU GIAO DỊCH
    START TRANSACTION;

    -- BƯỚC 1: Giải phóng giường cũ (Chuyển trạng thái về trống)
    UPDATE Beds 
    SET Status = 'Empty', Patient_ID = NULL 
    WHERE Patient_ID = p_Patient_ID;

    -- BƯỚC 2: Gán bệnh nhân vào giường mới (Chuyển trạng thái thành có người)
    UPDATE Beds 
    SET Status = 'Occupied', Patient_ID = p_Patient_ID 
    WHERE Bed_ID = p_New_Bed_ID;

    -- CẬP NHẬT THÀNH CÔNG: Lưu vĩnh viễn
    COMMIT;
    SELECT 'Chuyển giường thành công!' AS Message;

END //
DELIMITER ;
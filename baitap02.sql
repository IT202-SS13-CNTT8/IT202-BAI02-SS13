DROP TRIGGER IF EXISTS PreventStatusRevert;
DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Nếu trạng thái cũ đã là Completed thì cấm mọi thao tác sửa đổi
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Không được phép thao tác trên lịch khám đã hoàn thành';
    END IF;
END //
DELIMITER ;
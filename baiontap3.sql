USE QLSinhVien;

DELIMITER //
CREATE PROCEDURE sp_CapNhatDiem(
    IN p_MaSV VARCHAR(10),
    IN p_MaMH VARCHAR(10),
    IN p_DiemMoi FLOAT,
    OUT p_ThongBao VARCHAR(100)
)
BEGIN
    DECLARE v_Count INT;

    IF p_DiemMoi < 0 OR p_DiemMoi > 10 THEN
        SET p_ThongBao = 'Điểm không hợp lệ!';
    ELSE
        SELECT COUNT(*) INTO v_Count
        FROM Diem
        WHERE MaSV = p_MaSV AND MaMH = p_MaMH;

        IF v_Count = 0 THEN
            SET p_ThongBao = 'Sinh viên chưa đăng ký môn học này!';
        ELSE
            UPDATE Diem
            SET Diem = p_DiemMoi
            WHERE MaSV = p_MaSV AND MaMH = p_MaMH;

            SET p_ThongBao = 'Cập nhật điểm thành công!';
        END IF;
    END IF;

END 
//DELIMITER ;

CALL sp_CapNhatDiem('SV001', 'MH001', 8.5, @msg);
SELECT @msg;
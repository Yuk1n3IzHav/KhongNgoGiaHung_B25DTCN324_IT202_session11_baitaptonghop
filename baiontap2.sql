USE QLSinhVien;

DELIMITER //
CREATE PROCEDURE sp_DangKyMonHoc(
    IN p_MaSV VARCHAR(10),
    IN p_MaMH VARCHAR(10),
    OUT p_ThongBao VARCHAR(100)
)
BEGIN
    DECLARE v_Count INT;
    
    SELECT COUNT(*) INTO v_Count
    FROM Diem
    WHERE MaSV = p_MaSV AND MaMH = p_MaMH;

    IF v_Count > 0 THEN
        SET p_ThongBao = 'Sinh viên đã đăng ký môn này!';
    ELSE
        INSERT INTO Diem(MaSV, MaMH, Diem, LanThi, NgayThi)
        VALUES (p_MaSV, p_MaMH, 0, 1, CURDATE());

        SET p_ThongBao = 'Đăng ký môn học thành công!';
    END IF;

END
// DELIMITER ;

CALL sp_DangKyMonHoc('SV001', 'MH001', @msg);
SELECT @msg;

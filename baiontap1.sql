USE QLSinhVien;

DELIMITER //
CREATE PROCEDURE sp_XepLoaiSinhVienTheoDiemTB (IN p_MaSV VARCHAR(10), OUT p_ThongBao VARCHAR(100))
BEGIN
	DECLARE v_diemTB FLOAT;

	SELECT ROUND(AVG(Diem),2) INTO v_diemTB
    FROM Diem d
    JOIN SinhVien sv
    ON d.MaSV = sv.MaSv
    WHERE MaSV = p_MaSV;
    
    IF v_diemTB IS NULL THEN
		SET p_ThongBao='Chưa có dữ liệu điểm';
    ELSEIF (SELECT COUNT(*) FROM SinhVien WHERE MaSV = p_MaSV) = 0 THEN 
		SET p_ThongBao = 'Không tồn tại mã SV';
    ELSEIF v_diemTB > 8.5 THEN 
		SET p_ThongBao = 'Hỏng bổng cao';
	ELSEIF v_diemTB > 8 THEN 
		SET p_ThongBao = 'Target met - Giỏi';
	ELSEIF v_diemTB < 8 THEN 
		SET p_ThongBao = 'Normal - Cần nỗ lực thêm';
	END IF;
END
// DELIMITER ;

CALL sp_XepLoaiSinhVienTheoDiemTB('SV001', @msg);
SELECT @msg;
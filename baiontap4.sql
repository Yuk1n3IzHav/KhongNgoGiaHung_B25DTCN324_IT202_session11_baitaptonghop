USE QLSinhVien;

DELIMITER //
CREATE PROCEDURE sp_ThongKeSinhVienKhoa(
    IN p_MaKhoa VARCHAR(10),
    OUT p_SoSinhVien INT,
    OUT p_DiemTB FLOAT,
    OUT p_ThongBao VARCHAR(100)
)
BEGIN
    SELECT COUNT(*) INTO p_SoSinhVien
    FROM SinhVien
    WHERE MaKhoa = p_MaKhoa;
    
    SELECT ROUND(AVG(d.Diem), 2) INTO p_DiemTB
    FROM Diem d
    JOIN SinhVien sv ON d.MaSV = sv.MaSV
    WHERE sv.MaKhoa = p_MaKhoa;
    
    SET p_ThongBao = CONCAT(
        'Khoa ', p_MaKhoa,
        ' có ', p_SoSinhVien,
        ' sinh viên, điểm TB: ',
        IFNULL(p_DiemTB, 0)
    );

END 
// DELIMITER ;

CALL sp_ThongKeSinhVienKhoa('CNTT', @sosv, @dtb, @msg);
SELECT @sosv, @dtb, @msg;
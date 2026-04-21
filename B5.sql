-- Sử dụng LEFT JOIN: Nối bảng Rooms với Bookings. Những phòng không có đơn đặt sẽ có các cột từ bảng Bookings mang giá trị NULL. Đây là cách làm trực quan và thường có hiệu năng rất tốt.

SELECT 
    r.room_id, 
    r.room_name
FROM 
    Rooms r
LEFT JOIN 
    Bookings b ON r.room_id = b.room_id
WHERE 
    b.room_id IS NULL;
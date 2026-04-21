/*
	Khi dùng: where room_id not in (select room_id from Bookings)
	Nếu trong bảng Bookings có 1 dòng room_id = NULL thì:

	So sánh sẽ thành: room_id NOT IN (1, 2, 3, NULL)

	So sánh với NULL → kết quả = UNKNOWN (không phải TRUE)
	Mà WHERE chỉ lấy TRUE
	=> Tất cả các dòng đều không thỏa điều kiện
	=> trả về 0 bản ghi
    
    Thiết kế giải pháp an toàn:
    1. Loại NULL trong subquery:
    where room_id not in (
		select room_id 
		from Bookings 
		where room_id is not null
	)
    
    2. Muốn tốt hơn dùng LEFT JOIN + IS NULL:
    select r.room_id, r.room_name
	from Rooms r
	left join Bookings b
	on r.room_id = b.room_id
	where b.room_id is null;
*/
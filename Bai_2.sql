create database emering_restaurant;
use emering_restaurant;

create table restaurants (
	resID int primary key,
    restaurantName varchar(255) not null,
    create_at date default (current_date())
);

insert into restaurants values
(1, 'Nhà hàng 1', '2026-04-20'),
(2, 'Nhà hàng 2', '2026-03-15'),
(3, 'Nhà hàng 3', '2026-02-28'),
(4, 'Nhà hàng 4', '2026-01-25'),
(5, 'Nhà hàng 5', '2026-01-07'),
(6, 'Nhà hàng 6', '2025-12-26');

-- Không sử dụng order by để sắp xếp thứ tự ngày tháng theo giảm dần nên không cố địng và không phải quán mới nhất.

select restaurantName, create_at
from restaurants order by create_at desc limit 5;


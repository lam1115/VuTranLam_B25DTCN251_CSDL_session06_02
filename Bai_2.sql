create database room;
use room;

CREATE TABLE Rooms (
    roomId INT PRIMARY KEY,
    hotelId INT,
    roomName VARCHAR(100),
    pricePerNight DECIMAL(10,2)
);

INSERT INTO Rooms (roomId, hotelId, roomName, pricePerNight) VALUES
(1, 101, 'Standard', 500000),
(2, 101, 'Deluxe', 800000),
(3, 101, 'Suite', 1200000),
(4, 102, 'Standard', 400000),
(5, 102, 'Deluxe', 900000);

-- Khi cố nhét roomName vào vi phạm quy tắc của phép gom nhóm GROUP BY do mệnh đề này chỉ nhóm những dữ liệu có giá trị giống nhau, còn tên thì mỗi khách sạn 1 tên khác nhau => lỗi.4

select hotelID, MIN(pricePerNight)
from Rooms
group by hotelID;

drop database finalexam;
create database finalexam;
use finalexam;

-- TẠO BẢNG 
create table guests (
    guest_id int primary key,
    full_name varchar(100) not null,
    email varchar(100) unique not null,
    phone varchar(20),
    points int default 0 check (points >= 0)
);

create table guest_profiles (
    profile_id int primary key,
    guest_id int unique not null,
    address varchar(200),
    birthday date,
    national_id varchar(20) unique not null
);

create table rooms (
    room_id int primary key,
    room_name varchar(50) not null,
    room_type varchar(20) check (room_type in ('Standard', 'Deluxe', 'Suite')),
    price_per_night varchar(20),
    room_status varchar(20) 
    check (room_status in ('Available', 'Occupied', 'Maintenance'))
);

create table bookings (
    booking_id int primary key,
    guest_id int not null,
    room_id int not null,
    check_in_date datetime not null,
    check_out_date datetime not null,
    total_charge decimal(15,2),
    booking_status varchar(20) 
    check (booking_status in ('Pending', 'Completed', 'Cancelled')),
    created_at datetime default current_timestamp
);

create table room_logs (
    log_id int primary key,
    room_id int not null,
    action_type varchar(20) 
    check (action_type in ('Check-in', 'Check-out', 'Maintenance', 'Cancelled')),
    change_note varchar(200),
    logged_at datetime 
);

-- TẠO CƠ SỞ DỮ LIỆU
insert into guests (guest_id, full_name, email, phone, points) values
(1, 'Nguyen Van A', 'anv@gmail.com', '901234567', 150),
(2, 'Tran Thi B', 'btt@gmail.com', '912345678', 500),
(3, 'Le Van C', 'cle@yahoo.com', '922334455', 0),
(4, 'Pham Minh D', 'dpham@hotmail.com', '933445566', 1000),
(5, 'Hoang Anh E', 'ehoang@gmail.com', '944556677', 20);

insert into guest_profiles (profile_id, guest_id, address, birthday, national_id) values
(101, 1, '123 Le Loi, Q1, HCM', '1990-05-15', '12345'),
(102, 2, '456 Nguyen Hue, Q1, HCM', '1985-10-20', '23456'),
(103, 3, '789 Phan Chu Trinh, Da Nang', '1995-12-01', '34567'),
(104, 4, '101 Hoang Hoa Tham, Ha Noi', '1988-03-25', '45678'),
(105, 5, '202 Tran Hung Dao, Can Tho', '2000-07-10', '56789');

insert into rooms (room_id, room_name, room_type, price_per_night, room_status) values
(1, 'Room 101', 'Standard', 10, 'Available'),
(2, 'Room 202', 'Deluxe', 5, 'Occupied'),
(3, 'Room 303', 'Suite', 50, 'Available'),
(4, 'Room 104', 'Standard', 0, 'Occupied'),
(5, 'Room 205', 'Deluxe', 20, 'Maintenance');

insert into bookings (booking_id, guest_id, room_id, check_in_date, check_out_date, total_charge, booking_status, created_at) values
(1001, 1, 1, '2023-11-15 10:30:00', '2023-11-18 12:00:00', 35500000, 'Completed', '2023-11-15 10:30:00'),
(1002, 2, 2, '2023-12-01 14:20:00', '2023-12-04 12:00:00', 28000000, 'Completed', '2023-12-01 14:20:00'),
(1003, 1, 3, '2024-01-10 09:15:00', '2024-01-11 12:00:00', 500000, 'Pending', '2024-01-10 09:15:00'),
(1004, 3, 4, '2023-05-20 16:45:00', '2023-05-22 12:00:00', 7000000, 'Cancelled', '2023-05-20 16:45:00'),
(1005, 4, 5, '2024-01-18 11:00:00', '2024-01-20 12:00:00', 1200000, 'Completed', '2024-01-18 11:00:00');

insert into room_logs (log_id, room_id, action_type, change_note, logged_at) values
(1, 1, 'Check-in', 'Guest checked in', '2023-10-01 08:00:00'),
(2, 1, 'Check-out', 'Guest checked out', '2023-11-15 10:35:00'),
(3, 4, 'Maintenance', 'Room reported as damaged', '2023-11-20 15:00:00'),
(4, 2, 'Check-in', 'New guest arrival', '2023-11-25 09:00:00'),
(5, 3, 'Maintenance', 'Schedule maintenance', '2023-12-01 13:00:00');

--  Viết câu lệnh UPDATE cộng 200 điểm tích lũy cho các khách hàng có email là đuôi '@gmail.com'
update guests set points = points + 200 
where email like '%@gmail.com';

--  Viết câu lệnh DELETE xóa các bản ghi trong Room_Log có logged_at trước ngày 10/11/2023.
delete from room_logs 
where logged_at < '2023-11-10';

-- PHẦN 2:TRUY VẤN DỮ LIỆU CƠ BẢN
-- Câu 1:Lấy danh sách phòng
select room_name, price_per_night, room_status 
from rooms 
where price_per_night > 1000000 or room_status = 'Maintenance' or room_type = 'Suite';

-- Câu 2:Lấy thông tin khách 
select full_name, email 
from guests 
where email like '%@gmail.com' and points > 50 and points <300;

-- Câu 3:Hiển thị 3 booking có total_charge cao nhất
select booking_id, guest_id, check_in_date, check_out_date, total_charge 
from bookings 
order by total_charge desc 
limit 3 offset 1;

-- PHẦN 3:TRUY VẤN DỮ LIỆU NÂNG CAO
-- Câu 1:Truy vấn lấy ra các thông tin lịch đặt phòng
select g.full_name, gp.national_id, b. booking_id, b.check_in_date, b.total_charge 
from guests g 
inner join guest_profiles gp on g.guest_id = gp.guest_id
inner join bookings b on g.guest_id = b.guest_id;

-- Câu 2: Tổng số tiền thanh toán của mỗi khách
select g.guest_id,g.full_name,sum(b.total_charge) as total_spent 
from guests g
inner join bookings b on g.guest_id = b.guest_id
where b.booking_status = 'Completed'
group by g.guest_id, g.full_name 
having sum(b.total_charge) > 20000000;

-- Câu 3:Thông tin phòng có price_per_night cao nhất
select r.room_id, r.room_name, r.room_type, r.price_per_night 
from rooms r 
where r. price_per_night = (select max(rhgpn.price_per_night) 
from rooms rhgpn 
inner join bookings b on rhgpn.room_id = b.room_id 
where b.booking_status = 'Completed');

-- PHẦN 4:INDEX VÀ VIEW
-- Câu 1:
create index idx_booking_status_date on bookings(booking_status, created_at);
-- Câu 2








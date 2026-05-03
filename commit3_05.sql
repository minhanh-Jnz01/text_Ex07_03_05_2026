drop database Cine_Magic_db;
create database Cine_Magic_db;
use Cine_magic_db;

create table movies (
movie_id int primary key auto_increment,
title varchar(255) not null,
duration_minutes smallint not null,
age_restriction int default 0 
check (age_restriction in (0, 13, 16, 18))
);

create table rooms (
    room_id int primary key auto_increment,
    name varchar(100) not null,
    max_seats int not null,
    status varchar(20) default 'active'
    check (status in ('active','maintenance'))
);

create table showtimes (
    showtime_id int primary key auto_increment,
    movie_id int not null,
    room_id int not null,
    show_time datetime not null,
    ticket_price decimal(10,2) not null check (ticket_price >= 0),
    foreign key (movie_id) references movies(movie_id),
    foreign key (room_id) references rooms(room_id)
);

create table bookings (
    booking_id int primary key auto_increment,
    showtime_id int not null,
    customer_name varchar(255) not null,
    phone varchar(20),
    booking_date datetime default current_timestamp,
    foreign key (showtime_id) references showtimes(showtime_id)
);


insert into movies (title, duration_minutes, age_restriction) values
('avengers: secret wars', 150, 13),
('inside out 2', 100, 0),
('deadpool 3', 130, 18),
('kung fu panda 4', 95, 0);

insert into rooms (name, max_seats, status) values
('phong 1', 100, 'active'),
('phong 2', 120, 'active'),
('phong 3', 90, 'maintenance');

insert into showtimes (movie_id, room_id, show_time, ticket_price) values
(1, 1, '2026-05-01 18:00:00', 80000),
(2, 1, '2026-05-01 20:30:00', 175000),
(3, 2, '2026-05-01 19:00:00', 90000),
(4, 2, '2026-05-02 17:00:00', 110000),
(1, 1, '2026-05-02 21:00:00', 85000);

insert into bookings (showtime_id, customer_name, phone) values
(1, 'nguyen van a', '0900000001'),
(1, 'tran thi b', '0900000002'),
(2, 'le van c', '0900000003'),
(2, 'pham thi d', '0900000004'),
(3, 'hoang van e', '0900000005'),
(3, 'do thi f', '0900000006'),
(4, 'vu van g', '0900000007'),
(4, 'bui thi h', '0900000008'),
(5, 'pham van i', '0900000009'),
(5, 'ngo thi k', '0900000010');

update rooms
set status = 'maintenance'
where name = 'phong 1' and room_id > 0;

update showtimes 
set room_id = 2
where room_id = 1;

insert into bookings (showtime_id, customer_name, phone) values
(2, 'nguyen van anh', '0987654321'),
(2, 'tran thi ba', '0987654321'),
(2, 'le van chau', '0987654321');

delete from bookings 
where phone = '0987654321' and booking_id > 0;

delete from bookings
where showtime_id in (
	select showtime_id from showtimes where movie_id = 3
);
delete from showtimes
where movie_id = 3;

delete from movies 
where movie_id = 3;

select * from movies 
where  duration_minutes between 90 and 120;

select * from bookings
where showtime_id = 2
order by booking_date desc;

select * from movies
where age_restriction = 18;

insert into showtimes (movie_id, room_id, show_time, ticket_price) values
(1, 1, '2026-05-02 21:00:00', 185000),
(2, 1, '2026-05-01 22:30:00', 175000);

select * from showtimes 
where ticket_price > 100000 and 
month(show_time) = month(current_date)
and year(show_time) = year(current_date);


select * from rooms;
create database person_hobby;
use person_hobby;

create table persons (
	personId int primary key,
    lastName varchar(255) not null,
    firstName varchar(255) not null,
    email varchar(100) unique,
    address varchar(255),
    city varchar(255)
);

create table hobbies (
	id int primary key,
    name varchar(100),
    personId int,
    check (length(name) > 4),
    foreign key (personId) references persons(personId)
);

-- thêm cột phone
alter table persons
add phone varchar(20);

-- xóa cột city
alter table persons
drop column city;
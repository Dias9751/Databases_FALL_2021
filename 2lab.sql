create  database Week3;
drop database   Week3;

create table lab_2(
    student     text,
    cours       integer,
    years       integer check(years>2020),
    number_of   serial

);
insert into lab_2 (student, cours, years)
VALUES ('Dias', 2, 2021);
select * from lab_2;

create table lab_2_1(
    student     text check (char_length(student)>4),
    cours        integer default 2
);
insert into lab_2_1 (student, cours)
VALUES ('Azamat', 4);
select * from lab_2_1;
update lab_2_1 set cours = 3
where cours =4;


create table customers(
    id integer not null UNIQUE primary key,
    full_name varchar(50) not null,
    timestamp1 timestamp not null,
    addres  text not null
);
create table orders(
    code integer not null UNIQUE primary key,
    costomer_id integer  REFERENCES customers (id),
    total_sum double precision not null check ( total_sum>0 ),
    is_paid boolean not null
);
create table products(
    id varchar(50) not null UNIQUE primary key ,
    name varchar(50) not null UNIQUE ,
    description text not null ,
    price double precision not null check ( price>0 )
);
create table order_items(
    order_code integer not null,
    product_id varchar(50) not null,
    quantity integer not null check ( quantity>0 ),
    foreign key (order_code) references orders(code),
    foreign key (product_id) references products(id)
);
insert into customers (id, full_name, timestamp1, addres)
values (1, 'Child', TIMESTAMP '2021-09-22 11:49:37', 'Shugyla');

insert into orders (code, costomer_id, total_sum, is_paid)
values (87, 1, 1000, true);

UPDATE customers SET full_name='Dias_Uzakbay' where full_name='Child';
DELETE from customers where full_name = 'Child';



create table student(
    full_name varchar(50) primary key ,
    age integer,
    birth_date date,
    gender varchar(10),
    average_grade float(10),
    yourself_info text,
    need_dormitory boolean,
    additional_info text
);

create table instructor(
    full_name varchar(50) primary key ,
    sp_languages integer,
    work_experience integer,
    possible_remote_l boolean
);
create table practicpant(
    lesson_title text,
    teach_instructor varchar(50) references instructor(full_name),
    studing_student varchar(50) references student(full_name),
    room_number integer
);

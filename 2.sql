varchar(5)           char(5)
'abc'->'abc'         'abc'->'abc  '
varchar
text = varchar without limit /*без лимитный*/


create database Week3;
    /*template team1;  бул бызге по умолчаниямен тур, брак баскасына озгерте аламыз*/ /*teamplate шаблон по созданию база данных*/
    /*encoding encoding_1;   кодировка*/
    /*lc_collate lcl1;  сортировка*/
    /*lc_ctype lcc1; сортировка*/
    /*tablespace table1; это папка дата база сакталады*/
    /*allow_connections true; бул булеан егер тру койсак баска адамдар менын базама косыла алады*/
    /*connection limit; макс канша  адам кыре алады, поумал стоит -1 типа бесконечный, брак озгертсе болады*/
    /*is_template TRUE; буллеани шаблон для база данных типа осынын ышындегы функцияны шаблон кылып колдансакболады*/
    /*with owner user1; *//* владелец база данных */
drop database Week3; /*удаляет дата базу*/

create table instructor(
    id            serial,
    name          varchar(20),
    dept_name     varchar(20),
    salary        integer
);

insert into instructor (name, dept_name, salary)
VALUES ('Kuralbaev', 'PC_science', 100000);

insert into instructor (name, dept_name, salary)
VALUES ('Kuralbaev1', 'PC_science1', 1000000);

select * from instructor;

create table products_test(
    product         integer,
    name            text check ( char_length(name)>3 ),
    price           numeric check ( price > 0 )
);

insert into products_test (product, name, price) VALUES (10, 'abcd', 100);

create table department(
    dept_name        varchar(20) check ( char_length(dept_name) >3 ),
    building         varchar(20) default 'Main building',
    budget           integer check ( budget > 0 )
);
insert into department (dept_name, building, budget) VALUES ('PC_1', 'Taylor', 1000000);
select  * from department;

insert into department (dept_name, building, budget) VALUES ('Physics', 'Taylor', 1000000);
select * from department;

insert into department (dept_name, budget) VALUES ('Physics', 1000000);
select * from department;

insert into department (dept_name, building, budget) VALUES ('Physics', default, 1000000);
select * from department;

create table dealer (
    id integer primary key ,
    name varchar(255),
    location varchar(255),
    charge float
);

INSERT INTO dealer (id, name, location, charge) VALUES (101, 'Ерлан', 'Алматы', 0.15);
INSERT INTO dealer (id, name, location, charge) VALUES (102, 'Жасмин', 'Караганда', 0.13);
INSERT INTO dealer (id, name, location, charge) VALUES (105, 'Азамат', 'Нур-Султан', 0.11);
INSERT INTO dealer (id, name, location, charge) VALUES (106, 'Канат', 'Караганда', 0.14);
INSERT INTO dealer (id, name, location, charge) VALUES (107, 'Евгений', 'Атырау', 0.13);
INSERT INTO dealer (id, name, location, charge) VALUES (103, 'Жулдыз', 'Актобе', 0.12);

create table client (
    id integer primary key ,
    name varchar(255),
    city varchar(255),
    priority integer,
    dealer_id integer references dealer(id)
);

INSERT INTO client (id, name, city, priority, dealer_id) VALUES (802, 'Айша', 'Алматы', 100, 101);
INSERT INTO client (id, name, city, priority, dealer_id) VALUES (807, 'Даулет', 'Алматы', 200, 101);
INSERT INTO client (id, name, city, priority, dealer_id) VALUES (805, 'Али', 'Кокшетау', 200, 102);
INSERT INTO client (id, name, city, priority, dealer_id) VALUES (808, 'Ильяс', 'Нур-Султан', 300, 102);
INSERT INTO client (id, name, city, priority, dealer_id) VALUES (804, 'Алия', 'Караганда', 300, 106);
INSERT INTO client (id, name, city, priority, dealer_id) VALUES (809, 'Саша', 'Шымкент', 100, 103);
INSERT INTO client (id, name, city, priority, dealer_id) VALUES (803, 'Маша', 'Семей', 200, 107);
INSERT INTO client (id, name, city, priority, dealer_id) VALUES (801, 'Максат', 'Нур-Султан', null, 105);

create table sell (
    id integer primary key,
    amount float,
    date timestamp,
    client_id integer references client(id),
    dealer_id integer references dealer(id)
);

INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (201, 150.5, '2012-10-05 00:00:00.000000', 805, 102);
INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (209, 270.65, '2012-09-10 00:00:00.000000', 801, 105);
INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (202, 65.26, '2012-10-05 00:00:00.000000', 802, 101);
INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (204, 110.5, '2012-08-17 00:00:00.000000', 809, 103);
INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (207, 948.5, '2012-09-10 00:00:00.000000', 805, 102);
INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (205, 2400.6, '2012-07-27 00:00:00.000000', 807, 101);
INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (208, 5760, '2012-09-10 00:00:00.000000', 802, 101);
INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (210, 1983.43, '2012-10-10 00:00:00.000000', 804, 106);
INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (203, 2480.4, '2012-10-10 00:00:00.000000', 809, 103);
INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (212, 250.45, '2012-06-27 00:00:00.000000', 808, 102);
INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (211, 75.29, '2012-08-17 00:00:00.000000', 803, 107);
INSERT INTO sell (id, amount, date, client_id, dealer_id) VALUES (213, 3045.6, '2012-04-25 00:00:00.000000', 802, 101);

select * from dealer full outer join client on dealer.id = client.dealer_id;  /*1a*/

select d.id, d.name, c.name as client_name, c.city, s.id, c.priority, s.date, s.amount from dealer d
    full outer join client c on d.id = c.dealer_id
    full outer join sell s on c.id = s.client_id and d.id = s.dealer_id;   /*1b*/

select * from dealer inner join client c on dealer.location = c.city; /*1c*/

select s.id, s.amount, c.name, c.city from sell s
    inner join client c on s.amount>=100 and s.amount<=500 and c.id=s.client_id;   /*1d*/

select d.id, d.name, count(c."id") from dealer d left join client c on d.id = c.dealer_id group by d.id; /*1e*/

select d.id as dealer, c.name as client_name, c.city, d.charge
       from dealer d inner join client c on d.id = c.dealer_id; /*1g*/

select d.id as dealer, c.name as client_name, c.city, d.charge
       from dealer d inner join client c on d.id = c.dealer_id and d.charge>0.12; /*1g*/

select c.name as client, c.city, s.id, s.date, s.amount, d.name as seller, d.charge  /*1h*/
from dealer d left join client c on d.id = c.dealer_id
    right join sell s on d.id=s.dealer_id and c.id=s.client_id;

select c.name as client, c.priority, d.name as seller, s.id ,s.amount
from client c full join dealer d on c.dealer_id = d.id
    full join sell s on c.id = s.client_id and d.id = s.dealer_id;




create view order9 as select date ,count("id") as orders from sell group by date;  /*2a*/
create view orders7 as select s.date, count(c."id") as client from client c
    inner join sell s on s.client_id = c.id group by s.date;
create view average as select avg(orders) from order9;
select *  from order9 inner join  orders7 using (date) cross join average;

select date, orders from order9 order by orders desc limit 5;   /*2b*/

create view average_of_dealer as select dealer_id, count("id") from sell group by dealer_id;
create view general_average as select avg(count) from average_of_dealer;
select * from average_of_dealer cross join general_average;            /*2c*/

create view average_city1 as select d.id, c.city, s.amount*d.charge as salary FROM sell s
    full outer join client c on s.client_id = c.id
    inner join dealer d on c.dealer_id = d.id;
create view general as select city, sum(salary) from average_city1 group by city;               /*2d*/

create view general_salsryofcity as select avg(sum) from general;
create view g_s as select * from general cross join general_salsryofcity;             /*2e*/

select * from g_s where sum>avg;       /*2f*/

-- drop table client;
-- drop table dealer;
-- drop table sell;

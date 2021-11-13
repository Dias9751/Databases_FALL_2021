create table customers123 (
    id integer primary key,
    name varchar(255),
    birth_date date
);

create table accounts123(
    account_id varchar(40) primary key ,
    customer_id integer references customers123(id),
    currency varchar(3),
    balance float,
    "limit" float not null /*3b*/
);


create table transactions123 (
    id serial primary key ,
    date timestamp,
    src_account varchar(40) references accounts123(account_id),
    dst_account varchar(40) references accounts123(account_id),
    amount float,
    status varchar(20)
);

INSERT INTO customers123 VALUES (201, 'John', '2021-11-05');
INSERT INTO customers123 VALUES (202, 'Anny', '2021-11-02');
INSERT INTO customers123 VALUES (203, 'Rick', '2021-11-24');

INSERT INTO accounts123 VALUES ('NT10204', 201, 'KZT', 1000, null);
INSERT INTO accounts123 VALUES ('AB10203', 202, 'USD', 100, 0);
INSERT INTO accounts123 VALUES ('DK12000', 203, 'EUR', 500, 200);
INSERT INTO accounts123 VALUES ('NK90123', 201, 'USD', 400, 0);
INSERT INTO accounts123 VALUES ('RS88012', 203, 'KZT', 5000, -100);

INSERT INTO transactions123 VALUES (1, '2021-11-05 18:00:34.000000', 'NT10204', 'RS88012', 1000, 'commited');
INSERT INTO transactions123 VALUES (2, '2021-11-05 18:01:19.000000', 'NK90123', 'AB10203', 500, 'rollback');
INSERT INTO transactions123 VALUES (3, '2021-06-05 18:02:45.000000', 'RS88012', 'NT10204', 400, 'init');

create role administrator1 superuser;
grant all privileges on accounts123, transactions123 to administrator;   /*2a*/
create role accountant;
grant update on accounts123 to accountant;
create  role support;
grant select on accounts123, transactions123, customers123 to support;


create user person123;
create user person124;
create user person125; /*2b*/
grant administrator to person123;
grant accountant to person124;
grant support to person125;


create role createroler123 createrole;
grant all privileges on accounts123, transactions123, customers123 to createroler123;
create user owner_p;
grant createroler123 to owner_p;

revoke all privileges on customers123 from owner_p;  /*2d*/
revoke select on customers123 from person125;


alter table accounts123 alter column currency type text; /*4*/
update accounts123 set currency = 'USD', balance = balance*1.2 where currency = 'EUR'; /*4*/

create unique index  index_account12 on accounts123 (customer_id, currency);  /*5a*/

create index index_transaction on accounts123 (currency, balance); /*5b*/

begin isolation level read committed;
create view init5 as select transactions123.id, transactions123.src_account,   /*6a*/
                            transactions123.amount, accounts123.balance  - transactions123.amount as src_p
    from transactions123, accounts123 where transactions123.status = 'init'
                                        and transactions123.src_account = accounts123.account_id;

create view init7 as select  transactions123.id ,transactions123.dst_account,   /*6b*/
                            accounts123.balance + transactions123.amount as dst_p
    from transactions123, accounts123 where transactions123.status = 'init'
                                        and transactions123.dst_account = accounts123.account_id;
create view init11 as select * from init5 inner join init7 using (id);
commit;

begin;
select * from transactions123 where status = 'rollback';      /*6c*/
update accounts123 set balance = balance + 400 where account_id = 'NK90123';
update accounts123 set balance = balance -400 where account_id =  'AB10203';
rollback;        /*6d*/
commit;

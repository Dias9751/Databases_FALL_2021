create table student12                 /*Exercise 2a*/
(
    ID       varchar(8) not null unique primary key,
    semester integer,
    grate varchar(2)
);

create table name(
    student_ID varchar(8),
    first_ varchar (10),
    middle_ varchar(10),
    last_ text,
    foreign key (student_ID) references student12(ID)
);

create table address(
    id_of_student varchar(8) references student12(ID),
    country  text,
    city varchar(20),
    state varchar(20)
);

create table street(
    id_student varchar(8) references student12(ID),
        n_city varchar(20),
    s_name varchar(12),
    home_number integer
);






create table University12                       /*Exercise 2b*/ /*University*/
(
    ID       varchar(8) not null unique primary key,
    university_name text,
    phone_number varchar(18)
);

create table street12(
    ID_building varchar(8) references University12(ID),
    n_city varchar(20),
    s_name varchar(12),
    home_number integer
);


create table course12       /*Course*/
(
    id_course12 varchar(8) primary key ,
    course_name       varchar(20) ,
    number_of_credit integer,
    departament_name varchar(20)
);

create table dormitory12(
    building12_ID varchar(8) primary key ,
    dor_name varchar (10),
    day_of_built date
);                /*  |
                     \ /
                      |     */
create table dormitory_street12(
    b_ID varchar(8) references dormitory12(building12_ID),
    street_name varchar(12),
    street_number integer
);

create table teachers13(
    id_teachers13 varchar(18) primary key,
    city text
);
create table full_name(
    id_of_teachers12 varchar(18) references teachers13(id_teachers13),
    first_name12 varchar(10),
    last_name12 varchar (10)
);

create table office_of_registrar(
    id_people varchar(18) primary key,
    faculty varchar(5),
    phone_number12 varchar(20)
);
create table name_of_people(
    id_of_people varchar(18) references office_of_registrar(id_people),
    first_12 varchar(10),
    middle_12 varchar(10),
    last_12 varchar(10)
);




create table professor(
    id_professor varchar(8) primary key,
    name text,                              /*professor has many students */
    years integer,
    experience smallint
);                                                 /*one   to  many*/
create table pupil(
    id_of_proffessor varchar(8) references professor(id_professor),
    name_pupil varchar(25),
    cours integer,
    faculty_pupil varchar(5)
);

create table professor(
    id_professor varchar(8) primary key,
    name text,                              /*professor has many students */
    years integer,
    experience smallint
);                                                 /*one   to  many*/
create table pupil(
    id_of_proffessor varchar(8) references professor(id_professor),
    name_pupil varchar(25),
    cours integer,
    faculty_pupil varchar(5)
);

create table pupil1(
    id_of_pupil1 varchar(8) primary key,
    name_pupil1 varchar(25),
    cours1 integer,
    faculty_pupil1 varchar(5)
);                                     /*many to one*/
create table professor1(
    id_pupil1 varchar(8) references pupil1(id_of_pupil1),
    id_professor1 varchar(8),
    name1 text,                              /*professors have one student */
    years1 integer,
    experience1 smallint
);

create table document(
    document_id varchar(20) primary key unique,
    name_document text
);                                    /*one to one*/
create table person1(
    person_id1 varchar(18) unique,            /*person has only one document(у.л.)*/
    full_name text,
    id_of_document varchar(20) references document(document_id)
);


create table parents(
    parents_id varchar(18) primary key,
    name_parents varchar(20),
    years_parents integer
);          /*many to many*/            /*parents have many children*/ /*or students have many courses*/
create table children12(
    children1_id varchar(18) primary key,
    name_children1 varchar(20),
    years_children1 integer
);

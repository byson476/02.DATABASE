--usera
--테이블제약조건(contraint)

/*
1 . not null
2 . unique
3 . primary key(unique + not null)
4 . foreign key(다른테이블의 primary key컬럼의 데이타만저장가능)
5 . check(컬럼의 값제한)
*/
/**********************************
1.not null(컬럼수준에서만 정의가능)
**********************************/
drop table sawon1;
create table sawon1(
    no number(4) constraint swaon1_no_nn not null,
    name varchar2(50) constraint sawon1_name_nn not null,
    hiredate date constraint sawon1_hiredate_nn not null
);
desc sawon1;
insert into sawon1 values(1,'홍길동',sysdate);
insert into sawon1 values(null,'홍길서',sysdate);
insert into sawon1 values(3,null,sysdate);
insert into sawon1(no) values(4);
/*
SQL 오류: ORA-01400: NULL을 ("SCOTT"."SAWON1"."NAME") 안에 삽입할 수 없습니다
01400. 00000 -  "cannot insert NULL into (%s)"
*Cause:    An attempt was made to insert NULL into previously listed objects.
*Action:   These objects cannot accept NULL values.
*/
drop table sawon11;
create table sawon11(
    no number(4)  not null,
    name varchar2(50)  not null,
    hiredate date  not null
);

/**********************************
2.unique(중복값허용안함,null은허용)
***********************************/
--컬럼수준(컬럼정의할때 선언)
drop table sawon2;
create table sawon2(
    no number(4) primary key,
    id varchar2(50) constraint sawon2_id_uq unique constraint sawon2_id_nn not null,
    name varchar2(50) not null,
    email varchar2(50) constraint sawon2_email_uq unique
);
insert into sawon2 values(1,'guard','일순신','aaa@gmail.com');

insert into sawon2 values(2,'guard','이순신','bbb@gmail.com');
--ORA-00001: 무결성 제약 조건(USERA.SAWON2_ID_UQ)에 위배됩니다

insert into sawon2 values(3,'apple','삼순신','aaa@gmail.com');
--ORA-00001: 무결성 제약 조건(USERA.SAWON2_EMAIL_UQ)에 위배됩니다

insert into sawon2 values(4,null,'사순신','ccc@gmail.com');
--SQL 오류: ORA-01400: NULL을 ("USERA"."SAWON2"."ID") 안에 삽입할 수 없습니다

insert into sawon2 values(5,'tomato','오순신',null);
insert into sawon2 values(6,'melon','육순신',null);

drop table sawon22;
create table sawon22(
    no number(4) primary key,
    id varchar2(50) unique  not null,
    name varchar2(50) not null,
    email varchar2(50) unique
);


--테이블수준(컬럼정의한후 테이블레벨에서선언)
drop table sawon3;
create table sawon3(
    no number(4) primary key,
    id varchar2(50) constraint sawon3_id_nn not null,
    name varchar2(50) not null,
    email varchar2(50) ,
    constraint sawon3_id_uq unique(id), 
    constraint sawon3_email_uq unique(email)
);
/*********************************
3. primary key (unique + not null)
    - 테이블당 한개의 primary key 만설정가능
********************************/
--컬럼레벨
drop table sawon4;
create table sawon4(
    no number(4) constraint  sawon4_no_pk primary key,
    name varchar2(50),
    sal number(10,1) default 0 not null

);

insert into sawon4 values(1,'일소라',2000000.9);
insert into sawon4 values(2,'이소라',2400000.9);
insert into sawon4 values(3,'삼소라',2300000.9);

insert into sawon4 values(3,'세소라',2300000.9);
--ORA-00001: 무결성 제약 조건(USERA.SAWON4_NO_PK)에 위배됩니다.

insert into sawon4 values(null,'뿔소라',2300000.9);
insert into sawon4(name,sal) values('오소라',2300000.9);
--SQL 오류: ORA-01400: NULL을 ("USERA"."SAWON4"."NO") 안에 삽입할 수 없습니다

drop table sawon44;
create table sawon44(
    no number(4) primary key,
    name varchar2(50),
    sal number(10,1) default 0 not null

);
--테이블레벨
drop table sawon5;
create table sawon5(
    no number(4),
    name varchar2(50),
    sal number(10,1) default 0 not null,
    constraint sawon5_no_pk primary key(no)
);

/*************테이블생성 이후에 primary key 추가 제거************/

drop table sawon6;
create table sawon6(
    no number(4),
    name varchar2(50),
    sal number(10,1) default 0 not null
);
--primary key추가
alter table sawon6 add constraint sawon6_no_pk primary key(no);

--primary key제거
alter table sawon6 drop constraint sawon6_no_pk;


/***********************************
primary key 복합키인경우
    - 컬럼 여러개가 primary key인경우
***********************************/
drop table student_locker;
create table student_locker(
    ban number(2),
    locker_no number(2),
    name varchar2(20)/*,constraint student_locker_pk primary key(ban,locker_no)*/
);

--primary key추가
alter table student_locker add constraint student_locker_pk primary key(ban,locker_no);
--primary key제거
alter table student_locker drop constraint student_locker_pk;

insert into student_locker values(1,1,'KIM');
insert into student_locker values(1,2,'LIM');
insert into student_locker values(1,3,'MIM');

insert into student_locker values(2,1,'FIM');
insert into student_locker values(2,2,'SIM');
insert into student_locker values(2,3,'AIM');

insert into student_locker values(3,1,'QIM');
insert into student_locker values(3,2,'WIM');
insert into student_locker values(3,3,'PIM');

insert into student_locker values(3,3,'TIM');
--ORA-00001: 무결성 제약 조건(USERA.STUDENT_LOCKER_PK)에 위배됩니다

insert into student_locker values(null,3,'TIM');
insert into student_locker values(3,null,'TIM');
insert into student_locker values(null,null,'TIM');
--SQL 오류: ORA-01400: NULL을 ("USERA"."STUDENT_LOCKER"."BAN") 안에 삽입할 수 없습니다
/********************************************
4.foreign key(외래키)
    parent table(dept):부모(parent)테이블,참조되는 테이블
    child  table(emp) :자식(child) 테이블,참조하는 테이블(foreign key column)
    
   - 다른(dept)테이블의 PK컬럼(unique)의데이타를 값으로가져야한다 
   - null허용 
   - 중복허용 
*********************************************/
/****case1 컬럼레벨*******/
--parent table(pk)
drop table dept2;
create table dept2(
    deptno number(2) primary key,
    dname varchar2(30) not null,
    loc varchar2(30)
);

--child table(fk)
drop table emp2;
create table emp2(
    empno number(4) primary key,
    ename varchar2(30) not null,
    sal number(10),
    deptno number(2) constraint emp2_deptno_fk references dept2(deptno)
);


/*****case2테이블레벨****/
--parent table(pk)
drop table dept3;
create table dept3(
    deptno number(2) primary key,
    dname varchar2(30) not null,
    loc varchar2(30)
);

--child table(fk)
drop table emp3;
create table emp3(
    empno number(4) primary key,
    ename varchar2(30) not null,
    sal number(10),
    deptno number(2),
    constraint emp3_deptno_fk foreign key(deptno)  references dept3(deptno)
);

--add  foreign key
--drop foreign key

insert into dept3 values(10,'인사','서울');
insert into dept3 values(20,'생상','부산');
insert into dept3 values(30,'영업','대전');
insert into dept3 values(40,'홍보','광주');

insert into emp3 values(1111,'KIM',3000,10);
insert into emp3 values(2222,'DIM',5000,10);
insert into emp3 values(3333,'CIM',9000,10);

insert into emp3 values(4444,'ZIM',2300,20);
insert into emp3 values(5555,'VIM',8900,20);

insert into emp3 values(6666,'GIM',9000,30);
insert into emp3 values(7777,'FIM',9900,30);

insert into emp3 values(8888,'KAN',1200,null);

insert into emp3 values(9999,'GUN',1000,50);
--ORA-02291: 무결성 제약조건(SCOTT.EMP3_DEPTNO_FK)이 위배되었습니다- 부모 키가 없습니다

/**********************************************************************************************************************
FOREIGN KEY OPTION
  1. NO ACTION	       : 부모 테이블(dept)의 행을 참조하는 자식 테이블(emp)의 행이존재하면 
                         부모테이블행을 삭제불가능하다.
  2. ON DELETE CASCADE : 부모 테이블(dept)의 행이 삭제되면 자식 테이블(emp)의 관련 행도 
                         삭제된다. 
  3. ON DELETE SET NULL: 부모 테이블(dept)의 행이 삭제되면 자식 테이블(emp)의 관련 행의 
                         속성(deptno)값을 NULL로 변경한다.
**********************************************************************************************************************/
delete from  dept3 where deptno=10;

--1.foreign key option(on delete cascade)
--parent table(pk)
drop table dept4;
create table dept4(
    deptno number(2) primary key,
    dname varchar2(30) not null,
    loc varchar2(30)
);

--child table(fk)
drop table emp4;
create table emp4(
    empno number(4) primary key,
    ename varchar2(30) not null,
    sal number(10),
    deptno number(2),
    constraint emp4_deptno_fk foreign key(deptno)  references dept4(deptno) on delete cascade
);
insert into dept4 values(10,'인사','서울');
insert into dept4 values(20,'생상','부산');
insert into dept4 values(30,'영업','대전');
insert into dept4 values(40,'홍보','광주');

insert into emp4 values(1111,'KIM',3000,10);
insert into emp4 values(2222,'DIM',5000,10);
insert into emp4 values(3333,'CIM',9000,10);

insert into emp4 values(4444,'ZIM',2300,20);
insert into emp4 values(5555,'VIM',8900,20);

insert into emp4 values(6666,'GIM',9000,30);
insert into emp4 values(7777,'FIM',9900,30);


--부서 10번삭제시 소속된사원도삭제 
delete from dept4 where deptno=10;
delete from dept4 where deptno=20;
delete from dept4 where deptno=30;

--2.foreign key option(on delete set null)
drop table dept5;
create table dept5(
    deptno number(2) primary key,
    dname varchar2(30) not null,
    loc varchar2(30)
);

--child table(fk)
drop table emp5;
create table emp5(
    empno number(4) primary key,
    ename varchar2(30) not null,
    sal number(10),
    deptno number(2),
    constraint emp5_deptno_fk foreign key(deptno)  references dept5(deptno) on delete set null
);

insert into dept5 values(10,'인사','서울');
insert into dept5 values(20,'생상','부산');
insert into dept5 values(30,'영업','대전');
insert into dept5 values(40,'홍보','광주');

insert into emp5 values(1111,'KIM',3000,10);
insert into emp5 values(2222,'DIM',5000,10);
insert into emp5 values(3333,'CIM',9000,10);

insert into emp5 values(4444,'ZIM',2300,20);
insert into emp5 values(5555,'VIM',8900,20);

insert into emp5 values(6666,'GIM',9000,30);
insert into emp5 values(7777,'FIM',9900,30);


--부서 10번삭제시 소속된사원의 deptno(FK) 를 null set
delete from dept5 where deptno=10;
delete from dept5 where deptno=20;
delete from dept5 where deptno=30;



/*************테이블생성이후에 foreign key 추가제거*************/
drop table dept55;
create table dept55(
    deptno number(2) ,
    dname varchar2(30) not null,
    loc varchar2(30)
);

--child table(fk)
drop table emp55;
create table emp55(
    empno number(4) ,
    ename varchar2(30) not null,
    sal number(10),
    deptno number(2)
);

--parent table(pk)
alter table dept55 add constraint dept55_deptno_pk primary key(deptno);
--child table(pk)
alter table emp55 add constraint emp55_empno_pk primary key(empno);
--child table(fk)
alter table emp55 add constraint emp55_deptno_fk foreign key(deptno) references dept55(deptno) on delete cascade;

--fk drop
alter table emp55 drop constraint emp55_deptno_fk;
--pk drop 
alter table dept55 drop constraint dept55_deptno_pk;
alter table emp55 drop constraint emp55_empno_pk;

/************************
5. check constraint
*************************/
drop table emp6;
create table emp6(
    empno number(4) primary key,
    ename varchar2(50) not null,
    sal number(10),
    gender char(1),
    constraint emp6_sal_ck check(sal>=50 and sal<=5000),
    constraint emp6_gender_ck check(gender='M' or gender='F'),
    constraint emp6_ename_ck check(length(ename)>=5)

);
insert into emp6 values(1,'KIMKYUNGHO',800,'M');
insert into emp6 values(2,'GIMKYUNGHO',3000,'F');

insert into emp6 values(3,'HONG',3000,'F');
--ORA-02290: 체크 제약조건(USERA.EMP6_ENAME_CK)이 위배되었습니다

insert into emp6 values(4,'HONGKYUNGHO',9000,'M');
--ORA-02290: 체크 제약조건(USERA.EMP6_SAL_CK)이 위배되었습니다


insert into emp6 values(5,'KANGKYUNGHO',4500,'X');
--ORA-02290: 체크 제약조건(USERA.EMP6_GENDER_CK)이 위배되었습니다

/*
drop :테이블삭제하는 명령어(DDL) -  복구할수없다.(rollback안됨) 
*/

create table emp7(
    empno number(4) primary key,
    ename varchar2(50) not null,
    sal number(10),
    gender char(1)
);
drop table emp7;

rollback;



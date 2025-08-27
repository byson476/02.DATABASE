--DDL(Data Definition Language)
create table dept(
    deptno number(2),
    dname varchar2(50),
    loc varchar2(50)
);
-- ORA-00955: 기존의 객체가 이름을 사용하고 있습니다.
-- 00955. 00000 -  "name is already used by an existing object"
drop table dept2;
create table dept2(
    deptno number(2),
    dname varchar2(50),
    loc varchar2(50)
);
insert into dept2 values(10,'개발팀','서울');
--default값설정
drop table default_table;
create table default_table(
    no number(2) default null,
    writer varchar2(50) default null,
    write_day date default null
);
desc default_table;
insert into default_table(no,writer,write_day) values(1,'강수지',sysdate);
insert into default_table(no) values(2);
insert into default_table(writer) values('김수지');

drop table default_table2;
create table default_table2(
    no number(2) default 0,
    writer varchar2(50) default 'guest',
    write_day date default sysdate
);
insert into default_table2(no,writer,write_day) values(1,'강수지',sysdate);
insert into default_table2(no) values(2);
insert into default_table2(writer) values('김수지');
insert into default_table2(no,writer) values(3,'홍수지');
insert into default_table2(no,writer,write_day) values(4,'이수지',to_date('2025/02/02','YYYY/MM/DD'));
insert into default_table2(no,writer,write_day) values(null,null,null);
insert into default_table2(no,writer,write_day) values(5,'박수지',sysdate-1);

drop table default_board;
create table default_board(
    no number(4) primary key,
    title varchar2(100),
    content varchar2(1000),
    write_day date default sysdate,
    read_count number(5) default 0,
    is_secrete varchar2(1) default 'F',
    write_user varchar2(30) default '익명'
);

insert into default_board(no,title,content) values(1,'오늘은 화요일','ㅠㅠㅠㅠ');
insert into default_board(no,title,content) values(2,'오늘은 수요일','아직도ㅠㅠㅠㅠ');
insert into default_board(no,title,content) values(3,'오늘은 목요일','화이팅!!!!');
insert into default_board(no,title,content) values(4,'오늘은 금요일','야호!!!!!!');
--column data type
drop table data_type;
create table data_type(
    no number(4,0) primary key,
    name varchar2(20),
    gender char(1) default 'M',
    height number(5,2) default 0,
    weight number(4,1) default 0
);

insert into data_type values(1234,'김경호','M',185.32,78.4);
--소수점이하자리수는 반올림후 삽입
insert into data_type values(1234.999999999,'김경호','M',185.3299999999999,78.49999999999);
--소수점이상자리수는 삽입에러
insert into data_type values(12345,'김경호','M',1854.32,7888.4);
/*
[number]SQL 오류: ORA-01438: 이 열에 대해 지정된 전체 자릿수보다 큰 값이 허용됩니다.
01438. 00000 -  "value larger than specified precision allowed for this column"
*/
insert into data_type values(1111,'김경호는강사다','M',185.32,78.4);
/*
SQL 오류: ORA-12899: "SCOTT"."DATA_TYPE"."NAME" 열에 대한 값이 너무 큼(실제: 21, 최대값: 20)
12899. 00000 -  "value too large for column %s (actual: %s, maximum: %s)"
*/
insert into data_type values(2222,'김경호','MALE',185.32,78.4);

--SQL 오류: ORA-12899: "SCOTT"."DATA_TYPE"."GENDER" 열에 대한 값이 너무 큼(실제: 4, 최대값: 1)
--12899. 00000 -  "value too large for column %s (actual: %s, maximum: %s)"


--date,timestamp
drop table date_time;
create table date_time(
    day1 date default sysdate,
    day2 timestamp(6) default systimestamp,
    day3 timestamp(9) default systimestamp
);

insert into date_time values(sysdate,systimestamp,systimestamp);

insert into date_time values( 
        to_date('2022/02/02 05:13:12','YYYY/MM/DD HH:MI:SS'),
        to_timestamp('2022/02/02 05:13:12.123456','YYYY/MM/DD HH:MI:SS.FF6'),
        to_timestamp('2022/02/02 05:13:12.123456789','YYYY/MM/DD HH:MI:SS.FF9'));

select  to_char(day1,'YYYY/MM/DD HH:MI:SS'),
        to_char(day2,'YYYY/MM/DD HH:MI:SS.FF6'),
        to_char(day2,'YYYY/MM/DD HH:MI:SS.FF9') 
from date_time;

--서브쿼리를 이용한 테이블생성(CTAS :Create Table As Select)
create table depta
as
select deptno,dname,loc from dept;

--table만생성
create table deptb
as
select deptno,dname,loc from dept where 1=2;

-- ITAS(Insert Table as Select)
create table empa
as
select * from emp where 1=2;

insert into empa
select * from emp;














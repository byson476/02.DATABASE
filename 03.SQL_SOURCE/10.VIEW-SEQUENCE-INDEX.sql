--VIEW
--단순VIEW(base table 1개)
create or replace view emp_salesman_view
as
select empno,ename,job,sal from emp
where job='SALESMAN';

select empno,ename,job,sal from emp_salesman_view;

select empno,ename,job,sal from (select empno,ename,job,sal
                                 from emp
                                 where job='SALESMAN');
select empno,ename,job,sal,deptno from emp_salesman_view;
-- ORA-00904: "DEPTNO": invalid identifier

create or replace view dept_no_name_view
as
select deptno "부서번호",dname "부서이름" from dept;

desc dept_no_name_view;

select 부서번호,부서이름 from dept_no_name_view;
select deptno,부서이름 from dept_no_name_view;
--ORA-00904: "DEPTNO": invalid identifier


--복합VIEW ( base 테이블 여러개)
create or replace view student_total_view 
as
select s.studno,s.name "학생이름",s.deptno1,d1.dname "주전공" ,s.deptno2,d2.dname "부전공",s.profno ,p.name "담당교수"
from student s 
left outer join department d1
on s.deptno1=d1.deptno
left outer join department d2
on s.deptno2=d2.deptno
left outer join professor p
on s.profno=p.profno;

select * from student_total_view;

--view 삭제
drop view student_total_view;

--sequence객체생성
drop sequence test_seq1;           
create sequence test_seq1;           

drop sequence test_seq2;
create sequence test_seq2 
            start with 1 
            maxvalue 99999999999
            increment by 1
            nocycle 
            nocache;

--sequence값생성
select test_seq1.nextval from dual;
--sequence값참조
select test_seq1.currval from dual;

select test_seq2.currval from dual;
/*
시퀀스객체생성이후에 nextval을 한번도 호출하지않은경우 currval을 사용하지못함
*/ 
/*
ORA-08002: 시퀀스 TEST_SEQ2.CURRVAL은 이 세션에서는 정의 되어 있지 않습니다
08002. 00000 -  "sequence %s.CURRVAL is not yet defined in this session"
*Cause:    sequence CURRVAL has been selected before sequence NEXTVAL
*Action:   select NEXTVAL from the sequence before selecting CURRVAL
*/

drop table free_board;
create table free_board(
    board_no number(10) primary key,
    board_title varchar2(700),
    board_content varchar2(2000),
    board_read_count number(10) default 0,
    board_write_day date default sysdate
);
drop sequence free_board_no_seq;
create sequence free_board_no_seq nocache;

insert into free_board(board_no,board_title,board_content) 
            values(free_board_no_seq.nextval,'제목'||free_board_no_seq.currval ,'내용'||free_board_no_seq.currval);



/*
- 시퀀스를 사용할 수 없는 곳
    WHERE 절
    HAVING 절
    GROUP BY 절
    ORDER BY 절
    DISTINCT 절
    SET 절 (UPDATE문에서)
- 시퀀스를 사용할 수 있는 곳
    SELECT 절
    VALUES 절 (INSERT문에서)
    SET 절 (INSERT INTO ... SELECT ... 사용 시)

*/
--ORA-02287: 시퀀스 번호는 이 위치에 사용할 수 없습니다
--select * from free_board where b_no = free_board_no_seq.currval;
--select * from free_board where b_no = (select free_board_no_seq.currval from dual);

select count(*) from free_board;
select free_board_no_seq.currval from dual;

--ORA-00903: 테이블명이 부적합합니다. user,order

--orders
drop table orders;
create table orders(
    o_no number(10) primary key,
    o_code char(20) unique not null,
    o_title varchar2(100),
    o_price number(10),
    o_date date default sysdate
);
drop sequence orders_no_seq;
create sequence orders_no_seq nocache;

insert into orders(o_no,o_code,o_title,o_price)
            values( orders_no_seq.nextval,
                    to_char(sysdate,'YYYYMMDD-')||lpad(to_char(orders_no_seq.currval),11,'0'),
                    '바지외3종',
                    89000
                    );






--index


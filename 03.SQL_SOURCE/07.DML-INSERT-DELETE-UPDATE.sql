/*
DML(Data Manupulation Language)
*/
desc dept;
select * from dept;
-- insert 는 한번에 1행씩 만 가능하다
-- 한행이 insert 될때 한행의 모든컬럼에 데이타가 필요하다.
insert into dept(deptno,dname,loc) values(90,'인사과','서울');
insert into dept(loc,deptno,dname) values('제주도',91,'개발부');
insert into dept values(92,'홍보부','인천');
--null값입력
insert into dept(deptno,dname,loc) values(93,null,null);
--컬럼에 값을입력하지않는경우에는 디폴트값으로 null을 삽입(null값을허용하는경우)
insert into dept(deptno,dname) values (94,'생산1팀');
insert into dept(deptno) values (95);
insert into dept(deptno,dname,loc) values (96,null,null);

insert into dept(deptno,dname,loc) values(null,null,null);
insert into dept(dname,loc) values('마케팅','LA');
insert into dept(loc) values('부산');
--ORA-01400: NULL을 ("SCOTT"."DEPT"."DEPTNO") 안에 삽입할 수 없습니다

/*
insert시 오류나는경우
*/
--primary key가 중복되는경우
insert into dept(deptno,dname,loc) values(96,'마케팅2','대전');
--ORA-00001: 무결성 제약 조건(SCOTT.PK_DEPT)에 위배됩니다

--primary key가 null인경우
insert into dept(deptno,dname,loc) values(null,'마케팅3','대구');
--SQL 오류: ORA-01400: NULL을 ("SCOTT"."DEPT"."DEPTNO") 안에 삽입할 수 없습니다

--데이타가 큰경우
insert into dept(deptno,dname,loc) values(100,' 총무과','광주');
/*
SQL 오류: ORA-01438: 이 열에 대해 지정된 전체 자릿수보다 큰 값이 허용됩니다.
01438. 00000 -  "value larger than specified precision allowed for this column"
*/
insert into dept(deptno,dname,loc) values(97,'미래비젼팀','공주');
--SQL 오류: ORA-12899: "SCOTT"."DEPT"."DNAME" 열에 대한 값이 너무 큼(실제: 15, 최대값: 14)
--한글한글자 --> 3바이트

--타입이일치하지않는경우
--숫자는 문자화되서 삽입된다(o)
insert into dept(deptno,dname,loc) values(98,5000,'대전');
--문자(숫자형태)는 숫자화되서 삽입된다(o)
insert into dept(deptno,dname,loc) values('99','개발팀','오산');
insert into dept(deptno,dname,loc) values('구십구','개발팀','오산');
/*
SQL 오류: ORA-01722: 수치가 부적합합니다
01722. 00000 -  "invalid number"
*/
commit;
desc emp;
/*
이름       널?       유형           
-------- -------- ------------ 
EMPNO    NOT NULL NUMBER(4)    
ENAME             VARCHAR2(10) 
JOB               VARCHAR2(9)  
MGR               NUMBER(4)    
HIREDATE          DATE         
SAL               NUMBER(7,2)  
COMM              NUMBER(7,2)  
DEPTNO            NUMBER(2) 
*/
select * from emp;
insert into emp(empno,ename,job,mgr,hiredate,sal,comm,deptno) 
            values(9000,'강감찬','MANAGER',7839,to_date('2025/03/10','YYYY/MM/DD'),2000,0,40);

insert into emp(empno,ename,job,mgr,hiredate,sal,comm,deptno) 
            values(9001,'홍길동','MANAGER',null,sysdate,2000,null,40);

insert into emp(empno,ename,job,mgr,hiredate,sal,comm,deptno) 
            values(9002,'이순신',null,null,null,null,null,null);    

insert into emp(empno) values(9003);

            
/*
insert 시오류나는경우
*/
insert into emp values(9004,'누구게',null,null,null,null,null);
/*
SQL 오류: ORA-00947: 값의 수가 충분하지 않습니다
00947. 00000 -  "not enough values"
*/
insert into emp values(9006,'아무개',null,null,null,null,null,36);
--ORA-02291: 무결성 제약조건(SCOTT.FK_DEPTNO)이 위배되었습니다- 부모 키가 없습니다
--number(7,2)
insert into emp values(9007,'신명숙',null,null,null,12345.6789,null,40);
--소수점이하자리는 반올림해서 삽입한다.
insert into emp values(9008,'김미영',null,null,null,123456.789,null,40);
/*
SQL 오류: ORA-01438: 이 열에 대해 지정된 전체 자릿수보다 큰 값이 허용됩니다.
01438. 00000 -  "value larger than specified precision allowed for this column"
*/
commit;

--UPDATE
update dept set dname='인사팀',loc='LA' where deptno=90;
--1 행 이(가) 업데이트되었습니다.
update dept set dname='인사팀',loc='LA' where deptno=33;
--0개 행 이(가) 업데이트되었습니다.
--dname xx팀 --> xx부
update dept set dname=replace(dname,'팀','부') ;
--3개 행 이(가) 업데이트되었습니다.
--loc LA-->서울
update dept set loc='서울' where loc='LA';

--dname --> loc||deptno||'팀'  
update dept set dname = loc||deptno||'팀' where deptno=98;
update dept set dname=deptno||'팀' where dname is null;
update dept set loc='서울' where loc is null;

--PK update
update dept set deptno=97 where deptno=99;
update dept set deptno=41 where deptno=40;
--ORA-02292: 무결성 제약조건(SCOTT.FK_DEPTNO)이 위배되었습니다- 자식 레코드가 발견되었습니다
commit;
update emp set ename='김유신',
                job='ANALYST',
                mgr=7839,
                hiredate=to_date('2022/12/31','YYYY/MM/DD'),
                sal=9000,
                comm=900,
                deptno=90
where empno=9003;

update emp set hiredate=hiredate+7,sal=sal*1.1 where empno=9000;
update emp set comm=0 where comm is null;       
update emp set mgr=7839 where mgr is null and empno!=7839;
update emp set job='SALEMAN' where job is null;
--user 현재접속계정이름함수
select user from dual;
update emp set ename=user where ename='김유신';

--delete
delete from dept where deptno=10;
--ORA-02292: 무결성 제약조건(SCOTT.FK_DEPTNO)이 위배되었습니다- 자식 레코드가 발견되었습니다

--child(emp) delete
delete from emp where empno=9000;
delete from emp where deptno=40;
delete from emp where deptno=90;
delete from emp where hiredate is null;
--parent(dept) delete
delete from dept where deptno=40;
delete from dept 
where deptno=(select 
                max(deptno) 
                from dept);

delete from dept where deptno>=90;




         
         
         
         
         
         
         
         
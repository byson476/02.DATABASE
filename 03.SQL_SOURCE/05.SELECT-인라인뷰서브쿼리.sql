--in line view subquery
--view(논리적테이블)
create or replace view emp10_view
as
select empno,ename,job,sal,deptno
from emp
where deptno=10;
/*
ORA-01031: 권한이 불충분합니다
01031. 00000 -  "insufficient privileges"
*/
--sys로접속
grant create view to scott;
--Grant을(를) 성공했습니다.

--scott으로접속
create or replace view emp10_view
as
select empno,ename,job,sal,deptno
from emp
where deptno=10;

--View EMP10_VIEW이(가) 생성되었습니다.
select empno,ename,job,sal,deptno from emp10_view;

select empno,ename,job,sal,deptno from (select empno,ename,job,sal,deptno
                                            from emp
                                            where deptno=10);

create or replace view emp_dept
as
select e.empno,e.ename,e.job,e.sal,d.dname,d.loc 
from emp e 
left outer join dept d
on e.deptno=d.deptno;
--View EMP_DEPT이(가) 생성되었습니다.

select empno,ename,job,sal,dname,loc from emp_dept;
select empno,ename,job,sal,dname,loc from (select e.empno,e.ename,e.job,e.sal,d.dname,d.loc 
                                            from emp e 
                                            left outer join dept d
                                            on e.deptno=d.deptno);


--in line view(임시뷰)

/**********************************************************
부서별로 최소연봉을 가진직원의 사번,이름,연봉을 읽어오세요
**********************************************************/

--부서별 최소연봉(in line view)
select deptno,min(sal) from emp group by deptno;
/*
  DEPTNO    MIN_SAL
---------- ----------
        30        950
        20        800
        10       1300
*/

--직원의 사번,이름,연봉테이블
select empno,ename,sal,deptno from emp;
/*
     EMPNO ENAME             SAL     DEPTNO
---------- ---------- ---------- ----------
      7369 SMITH             800         20
      7499 ALLEN            1600         30
      ...
*/

select e1.empno,e1.ename,e1.sal,e1.deptno,e2.deptno,e2."min_sal" 
from emp e1 
inner join (select deptno,min(sal) "min_sal" 
            from emp 
            group by deptno) e2
on e1.deptno=e2.deptno and e1.sal=e2."min_sal";




    
/********************************************************
동일한직급을가진 사원의 평균연봉보다 연봉이 높은 사원들만출력
*********************************************************/
--1.직급별사원 평균연봉테이블(inline view)

/*
JOB        job_avg_sal
--------- -----------
CLERK          1037.5
SALESMAN         1400
PRESIDENT        5000
MANAGER       2758.33
ANALYST          3000
*/
select job , round(avg(sal),2) "job_avg_sal" from emp group by job;

--2.사원테이블(emp)
/*
 EMPNO ENAME      JOB              MGR HIREDATE          SAL       COMM     DEPTNO
---------- ---------- --------- ---------- ---------- ---------- ---------- ----------
 7369 SMITH      CLERK           7902 1980/12/17        800                    20
 ...
*/
select * from emp;


select * 
from emp e1 inner join (select job ,
                        round(avg(sal),2) "job_avg_sal" 
                        from emp 
                        group by job) e2
on e1.job=e2.job and e1.sal > e2."job_avg_sal";
--rank()함수,dense_rank()함수

select empno,ename,job,sal ,rank() over (order by sal desc) "급여순위" from emp;
--select empno,ename,job,sal ,rank() over (order by sal desc) "급여순위" from emp where "급여순위"<=3;
--select empno,ename,job,sal ,rank() over (order by sal desc) "급여순위" from emp where rank() over (order by sal desc) <=3;



--순위가부여된 inline view를 사용해서 where절에서 filtering
select e.empno,e.ename,e.job,e.sal,e."급여순위" 
from (select empno,ename,job,sal ,
      rank() over (order by sal desc) "급여순위" 
      from emp) e
where  e."급여순위"<=3;

select empno,ename,job,sal ,dense_rank() over (order by sal desc) "급여순위" from emp;


--row_number()
select row_number() over (order by sal desc ,empno asc) "행번호" ,empno,ename,job,sal 
from emp;
/*
select row_number() over (order by sal desc ,empno asc) "행번호" ,empno,ename,job,sal 
from emp
where "행번호">=1 and "행번호"<=5;
*/

select * from 
(select row_number() over (order by sal desc ,empno asc) "행번호" ,empno,ename,job,sal from emp) e
where e."행번호">=1 and e."행번호"<=5;--1 page  1~5

select * from 
(select row_number() over (order by sal desc ,empno asc) "행번호" ,empno,ename,job,sal from emp) e
where e."행번호">=6 and e."행번호"<=10;--2 page 6~10

--rownum
/*
 rownum (pseudo(유사) column)
    - 오라클에서만 사용가능한컬럼
    - select시에 조건에맞는 행에 순차적부여
    - where 조건문에서 1번을 포함하는범위조건내에서는 사용가능
    - where 조건문에서 1번을 포함하지않는 범위조건내에서는 사용불가능
*/
select rownum ,emp.* from emp;
select rownum ,emp.* from emp order by sal desc;--(X)
select rownum rn ,e.* from (select * from emp order by sal desc) e  where rownum >=1 and rownum<=5 ; --(X)
select rownum rn ,e.* from (select * from emp order by sal desc) e  where rownum >=6 and rownum<=10 ;--(X)

select e1.* from (select rownum rn ,e.* 
                    from (select * 
                            from emp 
                            order by sal desc) e
                          ) e1 
where e1.rn>=1 and e1.rn<=5;

select e1.* from (select rownum rn ,e.* 
                    from (select * 
                            from emp 
                            order by sal desc) e
                         ) e1 
where e1.rn>=6 and e1.rn<=10;

-- fetch rows
--oracle 12 부터추가
--offset 0 base --> 1번행부터
select empno,ename,job,sal from emp order by sal desc offset 0 row fetch first 5 rows only;  -- 1page[1~5행]
select empno,ename,job,sal from emp order by sal desc offset 5 row fetch first 5 rows only;  -- 2page[6~10행]
select empno,ename,job,sal from emp order by sal desc offset 10 row fetch first 5 rows only; -- 3page[11~15행]
select empno,ename,job,sal from emp order by sal desc offset 15 row fetch first 5 rows only; -- 3page[16~20행]
--offset 0 base 9(10번째이후~)
--offset 0 base 9(10번째이후 2 row)









    







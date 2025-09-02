--scalar subquery(where 절)
select sal from emp where ename='SCOTT';--3000
select sal from emp where ename='SMITH';--800

--SCOTT의 급여이상의 급여를 받는사원

select * from emp where sal >= 3000;

select * from emp where sal >= (select sal 
                                from emp 
                                where ename='SCOTT');

--SMITH의 급여보다 많고 SCOTT급여보다적은사원
select * from emp where sal>=(select sal 
                                from emp 
                                where ename='SMITH') 
                    and sal<=(select sal 
                                from emp 
                                where ename='SCOTT');

--scalar subquery(column)

select empno,ename,
       (select dname from dept where emp.deptno=dept.deptno) "부서이름" ,
       (select loc from dept where emp.deptno=dept.deptno) "부서위치"
from emp;

--join
select empno,ename,dname,loc 
from emp e left outer join dept d 
on e.deptno=d.deptno;


--단일행이반환되는 서브쿼리
--단일행연산자(=,!=,>,<)

select min(sal) from emp where deptno=20;--1100
select empno,ename,job,sal from emp where sal>=1100;

select empno,ename,job,sal from emp where sal>=(select min(sal) 
                                                from emp 
                                                where deptno=20);
--scalar subquery(having)

select deptno,min(sal) 
from emp
group by deptno
having min(sal)>= (select min(sal)  
                    from emp 
                    where deptno=30);



--복수행이 반환되는 서브쿼리
--복수행연산자(in,any,all)
--in    

/*
800
950
1300
*/


/****************all********************/

/*
2975
2850
2450
*/
--모든MANAGER의 월급보다 월급이 적은사원들


--모든MANAGER의 월급보다 월급이 많은사원들


/***************any*********************/
--한명의 MANAGER보다 월급이 적은사원들


--한명의MANAGER보다 월급이 많은사원들




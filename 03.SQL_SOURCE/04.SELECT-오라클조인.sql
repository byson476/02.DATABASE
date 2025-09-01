--ORCLE JOIN
--cross join(catesian product)
select * from emp,dept;
--equi join(동등조인)
select empno,ename,emp.deptno "사원부서번호",dept.deptno "부서의 부서번호",dname,loc 
from emp,dept 
where emp.deptno=dept.deptno;

select empno,ename,e.deptno "사원부서번호",d.deptno "부서부서번호",dname,loc 
from  emp e ,dept d
where e.deptno=d.deptno;
/*
 inner join : 조인조건에 만족하는     행만 출력
 outer join : 조인조건에 만족하지않는 행도 출력
*/

/*
inner join :
    - 조인조건에 만족하는     행만 출력
    - 부서번호를 가진사원만출력(부서를 배정받은사원출력)
*/
--smith부서번호 --> null
select e.empno,e.ename,d.dname,d.loc 
from emp e,dept d 
where e.deptno=d.deptno;

/*
left outer join :
    - 조인조건에 만족하지않는 왼쪽테이블의 행도 출력
    - 부서번호를 가지지않는 사원도출력(부서를 배정받지못한사원도출력)
*/
select e.empno,e.ename,d.dname,d.loc 
from emp e,dept d 
where e.deptno = d.deptno(+) ;


/*
right outer join :
    - 조인조건에 만족하지않는 오른쪽테이블의 행도 출력
    - 사원이소속되있지않은 부서정보도출력
*/
select e.empno,e.ename,d.dname,d.loc 
from emp e,dept d 
where e.deptno(+) = d.deptno ;


/*
full outer join:
    - 조인조건에 만족하지않는 오른쪽,왼쪽 테이블의 행도 출력
    - 부서번호를 가지지않는 사원도출력(부서를 배정받지못한사원도출력)
    - 사원이소속되있지않은 부서정보도출력
*/
select e.empno,e.ename,d.dname,d.loc 
from emp e,dept d 
where e.deptno = d.deptno(+);

select e.empno,e.ename,d.dname,d.loc 
from emp e,dept d 
where e.deptno(+) = d.deptno;


--non-equi-join(비동등조인)





--3개 테이블조인
--student + prefessor + department(주전공) + department(부전공)




--self join 
--inner join

--left outer join(매니져가없는 사원도 출력)

/*
--right outer join(사원이없는 매니져도 출력)????
*/

/*
--full outer join(매니져가없는 사원+사원이없는 매니져도 출력)
*/

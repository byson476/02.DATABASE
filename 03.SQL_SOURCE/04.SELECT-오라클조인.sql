--ORCLE JOIN
--cross join(catesian product)
select * from emp,dept;
--select * from emp cross join dept;
--equi join(동등조인)
select * from emp e , dept d where e.deptno=d.deptno;
--select * from emp e inner join dept d on e.deptno=d.deptno;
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
select e.empno,e.ename,e.sal,d.dname,d.loc 
from emp e ,dept d 
where e.deptno=d.deptno;

/*
left outer join :
    - 조인조건에 만족하지않는 왼쪽테이블의 행도 출력
    - 부서번호를 가지지않는 사원도출력(부서를 배정받지못한사원도출력)
*/
select e.empno,e.ename,e.sal,d.dname,d.loc 
from emp e ,dept d 
where e.deptno = d.deptno(+);
/*
select e.empno,e.ename,e.sal,d.dname,d.loc 
from emp e left outer join dept d 
on e.deptno = d.deptno;
*/
/*
right outer join :
    - 조인조건에 만족하지않는 오른쪽테이블의 행도 출력
    - 사원이소속되있지않은 부서정보도출력
*/
select e.empno,e.ename,e.sal,d.dname,d.loc 
from emp e ,dept d 
where e.deptno(+) = d.deptno;
/*
select e.empno,e.ename,e.sal,d.dname,d.loc 
from emp e right outer join dept d 
on e.deptno = d.deptno;
*/

/*
full outer join:
    - 조인조건에 만족하지않는 오른쪽,왼쪽 테이블의 행도 출력
    - 부서번호를 가지지않는 사원도출력(부서를 배정받지못한사원도출력)
    - 사원이소속되있지않은 부서정보도출력
*/
select e.empno,e.ename,e.sal,d.dname,d.loc 
from emp e ,dept d 
where e.deptno(+) = d.deptno
union
select e.empno,e.ename,e.sal,d.dname,d.loc 
from emp e ,dept d 
where e.deptno = d.deptno(+);

/*
select e.empno,e.ename,e.sal,d.dname,d.loc 
from emp e full outer join dept d 
on e.deptno = d.deptno;
*/
--non-equi-join(비동등조인)
select emp.empno,emp.ename,emp.sal,salgrade.grade 
from emp,salgrade
where emp.sal>=salgrade.losal and emp.sal<=salgrade.hisal;


select emp.empno,emp.ename,emp.sal,salgrade.grade 
from emp inner join salgrade
on emp.sal>=salgrade.losal and emp.sal<=salgrade.hisal;



--3개 테이블조인
--student + prefessor + department(주전공) + department(부전공)
select  s.studno,
        s.name "학생이름",
        p.name "교수이름",
        d1.dname "주전공",
        d2.dname "부전공"
from student s ,professor p ,department d1,department d2
where s.profno=p.profno(+) 
and s.deptno1=d1.deptno(+) 
and s.deptno2=d2.deptno(+);

select  s.studno,
        s.name "학생이름",
        p.name "교수이름",
        d1.dname "주전공",
        d2.dname "부전공"
from student s 
left outer join professor p 
on s.profno=p.profno 
left outer join department d1
on s.deptno1=d1.deptno
left outer join department d2
on s.deptno2=d2.deptno;

--self join 
--inner join
select e.empno,e.ename,m.empno,m.ename 
from emp e,emp m 
where  e.mgr=m.empno;

--left outer join(매니져가없는 사원도 출력)
select e.empno,e.ename,m.empno,m.ename 
from emp e,emp m 
where  e.mgr=m.empno(+);
/*
--right outer join(사원이없는 매니져도 출력)????
*/
select e.empno,e.ename,m.empno,m.ename 
from emp e,emp m 
where  e.mgr(+)=m.empno;

/*
--full outer join(매니져가없는 사원+사원이없는 매니져도 출력)
*/
select e.empno,e.ename,m.empno,m.ename 
from emp e,emp m 
where  e.mgr=m.empno(+)
union
select e.empno,e.ename,m.empno,m.ename 
from emp e,emp m 
where  e.mgr(+)=m.empno;
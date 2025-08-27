/****************SELECT문실행순서************************
- FROM, JOIN > WHERE, GROUP BY, HAVING > SELECT > ORDER BY

1.FROM과 JOIN
    JOIN이 먼저 실행되어 데이터가 SET으로 모아지게 됌.
    여기에는 서브쿼리도 함께 포함되어 임시적인 테이블을 만들 수 있게 도와줌.
2.WHERE
    데이터셋을 형성하게 되면 WHERE의 조건이 개별 행에 적용이 된다. 
    이 WHERE절의 제약 조건은 FROM절로 가져온 테이블에 적용이 될 수 있다.
3.GROUP BY
    WHERE의 조건 적용 후 나머지 행은 GROUP BY절에 지정된 열의 공통 값을 기준으로 그룹화된다. 
    쿼리에 집계 기능이 있는 경우에만 이 기능을 사용해야 한다.
4.HAVING
    GROUP BY 절이 쿼리에 있을 경우 HAVING 절의 제약조건이 그룹화된 행에 적용됌.
5.SELECT
    SELECT에 표현된 식이 마지막으로 적용됌.
6.DISTINCT
    표현된 행에서 중복된 행은 삭제됌
7.ORDER BY
    지정된 데이터를 기준으로 오름차순, 내림차순을 지정
*******************************************************************************/

--JOIN[ANSI,SQL3,SQL1999]
--CROSS JOIN
select * from emp e cross join dept d;
--table alias( as 를 사용하지않는다)

--NATURAL JOIN(emp.deptno,dept.deptno 사용불가능):같은이름을가진 컬럼을 조인조건으로사용
select * from emp e natural join dept d;

--join ~ using 이용한 Join: 동일이름의 컬럼이 여러 개인 경우 조인 컬럼을 지정


--join ~ on 을 이용한조인
/*
   inner join:조인조건에만족하는     행만출력
   outer join:조인조건에만족하지않는 행도출력
*/
/******************************************************************************
inner join[조인조건에만족하는     행만출력]
******************************************************************************/
select empno,ename,job,sal,e.deptno "사원부서번호(FK)",d.deptno "부서부서번호(PK)", dname,loc 
from emp e inner join dept d 
on e.deptno=d.deptno;
--table alias( as를 사용하지않는다)
/*************************************************************************
left outer join
    - 조인조건에만족하지않는 왼쪽테이블의행도출력
    - 부서번호를 가지지않은 사원도 출력(부서를 배정받지 못한사원도 출력)
************************************************************************/
--smith부서번호 --> null
select empno,ename,job,sal,e.deptno "사원부서번호(FK)",d.deptno "부서부서번호(PK)", dname,loc 
from emp e left outer join dept d 
on e.deptno=d.deptno;

/*************************************************************************
right outer join
    - 조인조건에만족하지않는 오른쪽테이블의행도출력
    - 사원이소속되어있지않은 부서정보도출력
************************************************************************/
--40번부서 사원이참조하고있지않음
select empno,ename,job,sal,e.deptno "사원부서번호(FK)",d.deptno "부서부서번호(PK)", dname,loc 
from emp e right outer join dept d 
on e.deptno=d.deptno;

/*************************************************************************
full outer join
    - 조인조건에만족하지않는 왼쪽,오른쪽테이블의행도출력
    - 부서번호를 가지지않은 사원도 출력(부서를 배정받지 못한사원도 출력)
    - 사원이소속되어있지않은 부서정보도출력
************************************************************************/
select empno,ename,job,sal,e.deptno "사원부서번호(FK)",d.deptno "부서부서번호(PK)", dname,loc 
from emp e full outer join dept d 
on e.deptno=d.deptno;

-- on절 (조인조건)
--temp(dept_code),tdept(dept_code)
--select * from temp cross join tdept;
--select * from temp natural join tdept;

select  e.emp_id,
        e.emp_name,
        e.dept_code "사원부서번호(FK)" ,
        d.dept_code "부서부서번호" ,
        d.dept_name,
        d.area    
from temp e inner join tdept d 
on e.dept_code=d.dept_code;

--student(deptno1),department(deptno)
--주전공이있는 학생들의 학생정보와 주전공이름출력
select s.*,d.dname from student s inner join department d on s.deptno1 = d.deptno;

--student(deptno1,deptno2),department(deptno)
--주전공과 부전공이있는 학생들의 학생정보와 주전공,부전공 이름출력
select  s.studno,s.name,
        s.deptno1 "학생주전공번호",
        d1.deptno "주전공전공번호" ,
        d1.dname  "주전공전공이름",
        s.deptno2 "학생부전공번호",
        d2.deptno "부전공전공번호",
        d2.dname  "부전공전공이름"
from student s inner join department d1 
on s.deptno1=d1.deptno
inner join department d2
on s.deptno2=d2.deptno;

--모든학생들의 번호,이름,주전공과 부전공을출력
 select s.studno,s.name,
        s.deptno1 "주전공번호",d1.dname "주전공이름",
        s.deptno2 "부전공번호",d2.dname "부전공이름"
 from student s 
 left outer join department d1
 on s.deptno1=d1.deptno
 left outer join department d2
  on s.deptno2=d2.deptno;
/*
Non-EquiJoin
 : 조인조건이정확하게일치하는경우가아닌조인방식.
*/

--emp(sal) + salgrade(losal,hisal)

select e.empno,e.ename,e.sal,g.grade "급여등급" ,g.losal,g.hisal 
from emp  e 
join salgrade g
on e.sal>=g.losal and e.sal<=g.hisal;


--3개테이블조인
--emp(sal,deptno) + salgrade(losal,hisal)+ dept(deptno)



--3개테이블조인
--student(profno,deptno1) + professor(profno) + department(deptno)

/*
join순서
  1. student 와 professor조인
  2. student 와 professor조인결과 set(테이블) 과 department테이블조인(deptno)
*/
--inner join
select s.studno "학생번호",s.name "학생이름",
       s.profno "학생교수번호(FK)",p.profno "교수교수번호(PK)", p.name "교수교수이름",
       s.deptno1 "학생주전공번호(FK)",d1.deptno "전공전공번호(PK)", d1.dname "학생주전공이름"
from student s 
join professor p
on s.profno= p.profno
join department d1
on s.deptno1=d1.deptno;

--outer join
select s.studno "학생번호",s.name "학생이름",
       s.profno "학생교수번호(FK)",p.profno "교수교수번호(PK)", p.name "교수교수이름",
       s.deptno1 "학생주전공번호(FK)",d1.deptno "전공전공번호(PK)", d1.dname "학생주전공이름"
from student s 
left outer join professor p
on s.profno= p.profno
left outer join department d1
on s.deptno1=d1.deptno;

--self join
/*
사원과 매니져이름 출력
inner join(매니져가 존재하는사원)
*/ 

select  e.empno,e.ename,
        e.mgr  "사원의매니져번호(FK)",
        m.empno "매니져사원번호(PK)",
        m.ename "매니져이름"
from emp e 
inner join emp m
on e.mgr = m.empno;

/*
사원과 매니져이름 출력
left outer join(매니져가 존재하지않는사원도출력)
*/
select  e.empno,e.ename,
        e.mgr  "사원의매니져번호(FK)",
        m.empno "매니져사원번호(PK)",
        m.ename "매니져이름"
from emp e 
left outer join emp m
on e.mgr = m.empno;

/*
사원과 매니져이름 출력
right outer join(사원이 참조하지않는매니져도출력)
*/ 
select  e.empno,e.ename,
        e.mgr  "사원의매니져번호(FK)",
        m.empno "매니져사원번호(PK)",
        m.ename "매니져이름"
from emp e 
right outer join emp m
on e.mgr = m.empno;


select  e.empno,e.ename,
        e.mgr   "사원의매니져번호(FK)",
        m1.empno "매니져사원번호(PK)",
        m1.ename "매니져이름",
        m1.mgr "매니져의매니져번호(FK)",
        m2.empno "매니져의매니져사원번호(PK)",
        m2.ename "매니져의매니져이름"
from emp e 
left outer join emp m1
on e.mgr = m1.empno
left outer join emp m2
on m1.mgr=m2.empno;


--계층형질의
/*
START WITH : 트리 구조의 최상위 행을 지정합니다.
CONNECT BY : 부모, 자식의 관계를 지정합니다.
PRIOR : CONNECT BY 절에 사용되며 PRIOR에 지정된 컬럼이 맞은편 컬럼을 찾아갑니다.
CONNECT BY PRIOR 자식 컬럼 = 부모 컬럼 : 부모 → 자식 순방향 전개
CONNECT BY PRIOR 부모 컬럼 = 자식 컬럼 : 자식 → 부모 역방향 전개
ORDER SIBLINGS : 계층형 쿼리에서 정렬을 수행합니다.
*/


/*******************
on조인조건에서 filtering 하는경우와
where 구문에서 filtering 하는경우
outer join시에 차이가발생
********************/
--inner join
select * from emp e inner join dept d
on e.deptno=d.deptno and e.sal>1000;

select * from emp e inner join dept d
on e.deptno=d.deptno
where e.sal>1000;

--outer join
select * from emp e left outer join dept d
on e.deptno=d.deptno and e.sal>1000;

select * from emp e left outer join dept d
on e.deptno=d.deptno 
where e.sal>1000;






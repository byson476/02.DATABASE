--SELECT
/*
장문주석
*/
--계정이소유한 테이블목록
select * from tab;

--테이블컬럼구조
desc emp;
desc dept;

--모든컬럼 selection
select * from dept;
select * from emp;
--원하는칼럼만 selection
select empno,ename,job,sal,deptno from emp;

/*
오라클(SQL)리터럴
    1. 숫자: 90,1.234
    2. 문자: '문자','ABC','a'
*/
--컬럼연산(숫자,산술연산)

select 3.14159+78,9999*3.89,'강사','김경호'  from emp;
select 78+90*349.90/4.5 from dual;
select '오라클','SQL' from dual;

select empno,ename,sal,sal*1.1 from emp;
select empno,ename,sal,sal*12 from emp;
select empno,ename,sal,comm, sal+comm from emp;//?????


--컬럼별칭(alias)
select empno as "사원번호" ,ename as "사원이름",sal as "사원급여",sal*12  as "사원연봉" from emp;
-- as생략가능
select empno  "사원번호" ,ename "사원이름",sal "사원급여",sal*12 "사원연봉" from emp;
select deptno 부서번호,dname 부서이름,loc 부서위치 from dept;

--null값의 연산결과는 null(????)
select empno,ename,job,sal,comm,sal+comm "총급여" from emp;


--컬럼연산(문자열 연산  || )
select '김'||'경호' from dual;
select 123||'문자열' from dual;
/*
'SMITH' 님의 급여는 800 입니다
*/

select ''''||ename||'''님의 급여는 '||sal||' 입니다' from emp;

/*
사번 7900  님의 직급은 MANAGER   입니다.
*/

select '사번 '||empno||'  님의 직급은 '||job||'   입니다.' from emp;

--DISTINCT(중복행제거)
select job from emp;
select distinct job from emp;
select empno,job from emp;
select distinct empno,job from emp;---(X)
/*******************
데이타 제한과 정렬
*******************/
--where
select * from emp where 1=1;
select * from emp where 1=2;
select * from emp where deptno=10;
select * from emp where job='SALESMAN';
select * from emp where empno=7839;
select * from emp where hiredate='1981/12/03';
--비교연산자
--숫자비교
select * from emp where sal=3000;
select * from emp where sal>=3000;
select * from emp where sal<3000;
select * from emp where sal!=3000;
select * from emp where sal<>3000;
select * from emp where sal^=3000;
--문자비교
select * from emp where job='SALESMAN';
select * from emp where job!='SALESMAN';
select * from emp where ename>='JAMES';
select * from emp where ename < 'JAMES';

--null 비교
--select * from emp where comm = null;(X)
select * from emp where comm is null;
select * from emp where comm is not null;
--between
select * from emp where sal between 1000 and 3000; 
select * from emp where sal >= 1000 and sal<= 3000; 
--in
select * from emp where job in('MANAGER','CLERK');
select * from emp where job ='MANAGER' or job='CLERK';

--like 연산자[ %(0개이상) , _(1개) ]
select empno,ename,sal from emp where ename like 'SMITH';
select empno,ename,sal from emp where ename like '_____';
select empno,ename,sal from emp where ename like 'S____';
select empno,ename,sal from emp where ename like '_L___';
select empno,ename,sal from emp where ename like '_L%';

select empno,ename,sal from emp where ename like 'A%';
select empno,ename,sal from emp where ename like '%A%';
select empno,ename,sal from emp where ename like '%A';

select empno,ename,sal from emp where ename like 'T%';
select empno,ename,sal from emp where ename like '%T%';
select empno,ename,sal from emp where ename like '%T';

select empno,ename,sal from emp where ename like '__L%';
select empno,ename,sal from emp where ename like '_L_%';

/*
찾는문자열
MAR%TIN
_JAMES
*/
select empno,ename ,sal from emp where ename like '%\%%' escape '\';
select empno,ename ,sal from emp where ename like '\_%' escape '\';
--입사월이 12월인 사원
select empno,ename,sal,hiredate from emp where hiredate like '____/12/__';


--취미가 null이아닌사원(temp)
select * from temp where hobby is not null;

--논리연산자(and or not)

select * from emp where job='SALESMAN' and  sal>= 1500;
select * from emp where job='SALESMAN' or  sal>= 1500;
select * from emp where sal>=2001 and  sal<= 3000;
select * from emp where job ='SALESMAN' or job='MANAGER';


--취미가있는 과장
select * from temp where hobby is not null and lev='과장';
--1972년생인 사원중에서 과장이 아닌사원
select * from temp where birth_date like '1972/__/__' and lev <> '과장';

--정렬
--숫자정렬
select * from emp where 1=1 order by empno asc;  -- default asc
select * from emp where 1=1 order by empno desc;                         -- order by 컬럼이름
select * from emp where 1=1 order by sal   desc;                         -- order by 컬럼이름
select empno,ename,job ,sal,sal*12  from emp where 1=1 order by sal*12 desc;       -- order by 컬럼연산식
select empno,ename,job ,sal,sal*12 "연봉" from emp where 1=1 order by "연봉" desc; -- order by 컬럼별칭
select empno,ename,job ,sal,sal*12 "연봉" from emp where 1=1 order by 5 desc;      -- order by 컬럼순서번호(1,2,3,4,5)

--문자정렬
select * from emp order by ename asc;
select * from temp order by emp_name asc;
--날짜정렬(temp):현재와가까운시간이 더크다
select empno,ename,sal,hiredate from emp order by hiredate desc;
select emp_id,emp_name,birth_date from temp order by birth_date asc;

--2차정렬
select empno,ename,sal from emp order by sal desc,empno asc;























--단일행함수
--문자함수

select upper('kim'),lower('KIM'),initcap('tom') from dual;
select empno,lower(ename),initcap(job)  from emp;

--substr('data',index,size)
--index 1,2,3,4,5
select 'ABCDEFGHIJK',substr('ABCDEFGHIJK',1) from dual;    
select 'ABCDEFGHIJK',substr('ABCDEFGHIJK',1,1) from dual;        
select 'ABCDEFGHIJK',substr('ABCDEFGHIJK',1,2) from dual;     
select 'ABCDEFGHIJK',substr('ABCDEFGHIJK',1,3) from dual;     
select 'ABCDEFGHIJK',substr('ABCDEFGHIJK',20,30) from dual; -- null  
--index -1,-2,-3,-4,-5
select 'ABCDEFGHIJK',substr('ABCDEFGHIJK',-3) from dual;
select 'ABCDEFGHIJK',substr('ABCDEFGHIJK',-3,1) from dual;
select 'ABCDEFGHIJK',substr('ABCDEFGHIJK',-3,2) from dual;
select 'ABCDEFGHIJK',substr('ABCDEFGHIJK',-3,3) from dual;

select empno,ename,job,substr(job,6) from emp;
select empno,ename,job,substr(job,6,3) from emp;

select emp_id,emp_name,substr(emp_name,1,1) "성",substr(emp_name,2) "이름"  
from temp 
where substr(emp_name,1,1)='김';

--length
select empno,ename,length(ename)"이름글자수" from emp order by "이름글자수" asc,ename asc;

--instr(문자열의 index)
select 'ABCDAFG', 
       instr('ABCDAFG','A'),
       instr('ABCDAFG','A',1,1),
       instr('ABCDAFG','A',1,2),
       instr('ABCDAFG','A',1,3),
       instr('ABCDAFG','A',2,1),
        instr('ABCDAFG','A',2,2) 
from dual; 
 /*
<< 자동정렬 >>
ctrl + f7
<< 대소문자변경 >>
선택후 --> alt + '   대소문자변경
*/
select  'guard@naver.com', 
       substr('guard@naver.com',1,instr('guard@naver.com','@',1,1)-1) "아이디",
       substr('guard@naver.com',instr('guard@naver.com','@',1,1)+1) "도메인"
from dual; 
 
select  profno,name,email,
        substr(email,1,instr(email,'@',1,1)-1) "아이디",
        substr(email,instr(email,'@',1,1)+1) "도메인" 
from professor; 
 
--lpad,rpad
select 8000,lpad(8000,8,'*') from dual;
select empno,ename, lpad(ename,8,' ') ,sal,lpad(sal,8,'*'),rpad(sal,8,'-') from emp;


--trim
--ORA-30001: 트림 설정은 하나 문자만 가지고 있어야 합니다

--replace
select 'GUARD',replace('GUARD',substr('GUARD',2),'****') from dual;
select empno,replace(ename,substr(ename,2),'****') "이름", job,replace(job,'MAN','WOMAN') from emp;

/*
자동정렬
ctrl + f7
선택후 --> alt + '   대소문자변경
*/

--숫자함수
--round
select  45.6789,
        round(45.6789),
        round(45.6789,0),
        round(45.6789,1),
        round(45.6789,2),
        round(45.6789,3),
        round(45.6789,-1)
from dual;

--trunc
select  45.6789,
        trunc(45.6789),
        trunc(45.6789,0),
        trunc(45.6789,1),
        trunc(45.6789,2),
        trunc(45.6789,3),
        trunc(45.6789,-1)
from dual;
--ceil,floor(정수반환)
select ceil(15.0),ceil(15.1),ceil(15.9) from dual; 
select floor(15.0),floor(15.1),floor(15.9) from dual; 
--조편성3명
select 1,2,3,4,5,6,7,8,9,10 from dual;
select ceil(1/3),ceil(2/3),ceil(3/3),ceil(4/3),ceil(5/3),ceil(6/3),ceil(7/3),ceil(8/3),ceil(9/3),ceil(10/3) from dual;

--날짜함수
--현재시간반환함수
select sysdate,systimestamp from dual;
--날짜+숫자 -->날짜
select sysdate+7 "7일후" from dual;
select sysdate-7 "7일전" from dual;
--날짜-날짜 -->숫자(일수)
select trunc(sysdate - to_date('2000/01/01','YYYY/MM/DD')) "살아온날수" from dual;
select studno,name,birthday ,trunc(sysdate-birthday) "살아온날수" from student;

--현재날짜를 기준으로(month)
select sysdate,
       sysdate+3 "3일후날짜",
       add_months(sysdate,6) "6개월후날짜",
       trunc(months_between(sysdate,to_date('2000/01/01'))) "살아온달수",
       next_day(sysdate,'화') "다음화요일날짜",
       last_day(sysdate) "이번달 마지막날짜"
       
from dual;
--생일을기준으로(month)
select studno,name,birthday,add_months(birthday,6),next_day(birthday,'일'),last_day(birthday) from student;

--extract function(날짜로부터 -->년,월,일,시,분,초(숫자))
select sysdate,
       extract(year from sysdate) "년(숫자)" ,
       extract(month from sysdate) "월(숫자)",
       extract(day from sysdate) "일(숫자)"
from dual;

select empno,ename,hiredate, 
        extract(year from hiredate) "입사년",
        extract(month from hiredate) "입사월",
        extract(day from hiredate) "입사일"
from emp
where extract(month from hiredate) = 12;

--systimestamp(UTC)
select systimestamp,
        extract(year from systimestamp), 
        extract(month from systimestamp), 
        extract(day from systimestamp), 
        extract(hour from systimestamp), 
        extract(minute from systimestamp), 
        extract(second from systimestamp)
        from dual;

--localtimestamp(KST) 
select localtimestamp ,
        extract(year from localtimestamp), 
        extract(month from localtimestamp), 
        extract(day from localtimestamp), 
        extract(hour from localtimestamp), 
        extract(minute from localtimestamp), 
        extract(second from localtimestamp)
from dual;

select * from emp where extract(month from hiredate)>=6 and extract(month from hiredate)<=12;

--변환함수
--묵시적(자동)
select * from emp where hiredate > = '1981/11/17';
--select * from emp where hiredate > = to_date('1981/11/17','YYYY/MM/DD');
select * from emp where empno='7839';
--select * from emp where empno=to_number('7839');

--to_char() 날짜-->문자
select sysdate, 
        to_char(sysdate,'YYYY/MM/DD') "YYYY/MM/DD",
        to_char(sysdate,'YYYY-MM-DD') "YYYY-MM-DD",
        to_char(sysdate,'YYYY MM DD') "YYYY MM DD",
        to_char(sysdate,'YYYYMMDD') "YYYYMMDD",
        to_char(sysdate,'YYYY/MM/DD HH24:MI:SS SSSSS') "YYYY/MM/DD HH24:MI:SS SSSSS",
        to_char(sysdate,'YEAR MONTH MON DAY DY') 
from dual;


select sysdate, 
        to_char(sysdate,'YYYY') "YYYY",
        to_char(sysdate,'YY') "YY",
        to_char(sysdate,'MM') "MM",
        to_char(sysdate,'DD') "DD",
        to_char(sysdate,'HH24') "HH24",
        to_char(sysdate,'MI') "MI" ,
        to_char(sysdate,'SS') "SS",
        to_char(sysdate,'DAY') "DAY",
        to_char(sysdate,'DY') "DY"
from dual;

select * from student where to_char(birthday,'MM')='12';
select * from student where to_char(birthday,'DY')='금';
select * from student where to_char(birthday,'YYYY')='1976';

--to_char()  숫자-->문자
select 12345678.8888 ,
        to_char(12345678.8888,'9,999,999.9999'),
        to_char(12345678.8888,'99,999,999.9999'),
        to_char(12345678.8888,'99,999,999.999'),
        to_char(12345678.8888,'99,999,999.99'),
        to_char(12345678.8888,'999,999,999.9999'),
        to_char(12345678.8888,'099,999,999.9999'),
        to_char(12345678.8888,'L99,999,999.9999'),
        to_char(12345678.8888,'$99,999,999.9999')

from dual;

select empno,ename,sal,to_char(sal*12,'L999,999.9')"연봉",hiredate, to_char(hiredate,'YYYY-MM-DD') from emp;

--insert into emp values(9999,'김경호','MANAGER',7788,to_date('2025-08-29','YYYY-MM-DD'),9000,900,30);

--to_number() 문자 --> 숫자
select * from emp where sal > to_number('1000');


--to_date()  문자-->날짜
select * from student where birthday >= to_date('1977/01/01','YYYY/MM/DD');
select * from student where birthday >= to_date('1977/01/01','YYYY/MM/DD') 
                            and birthday <= to_date('19771231','YYYYMMDD');


--일반함수
--nvl,nvl2
select empno,ename,sal,comm,sal+comm  "총급여(X)" from emp;
select empno,ename,sal,comm,nvl(comm,0), sal + nvl(comm,0)  "총급여" from emp;
select profno,name,pay,bonus , pay+ nvl(bonus,0) "총급여" from professor;

select empno,ename,sal,comm,nvl2(comm,comm,0) ,sal+nvl2(comm,comm,0) "총급여1",nvl2(comm,comm+sal,sal) "총급여2" from emp;
--decode
select decode('LEE','KIM',1000,'LEE', 2000,'PARK',3000,500) from dual;
select decode('KIM','KIM',1000,'LEE', 2000,'PARK',3000,500) from dual;
select decode('PARK','KIM',1000,'LEE', 2000,'PARK',3000,500) from dual;
select decode('CHOI','KIM',1000,'LEE', 2000,'PARK',3000,500) from dual;
--직급별급여

select empno,ename,job,sal, decode(job,
                                    'CLERK',sal*1.1,
                                    'MANAGER',sal*1.2,
                                    'SALESMAN',sal*1.3,
                                    'ANALYST',sal*1.4,
                                    'PRESIDENT',sal*1.5,
                                    sal) "직급별계산급여" from emp;
select emp.* ,decode(sal,800,'E',3000,'C',5000,'A','F') "급여등급" from emp;

--case문 

select empno,ename,job,sal,( case 
                                    when(sal>=0 and sal<1000) then 'A'
                                    when(sal>=1000 and sal<2000) then 'B'
                                    when(sal>=2000 and sal<3000) then 'C'
                                    when(sal>=3000) then 'D'
                                    else 'X'
                            end) "급여등급" from emp;









--scalar subquery(where 절)

--SCOTT의 급여보다 많은급여를 받는사원

--SMITH의 급여보다 많고 SCOTT급여보다적은사원

                                where ename='SCOTT');
--scalar subquery(column)

--join


--단일행이반환되는 서브쿼리
--단일행연산자(=,!=,>,<)



--scalar subquery(having)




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




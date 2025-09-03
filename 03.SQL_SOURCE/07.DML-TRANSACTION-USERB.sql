--userb
--scott이 가지고있는 emp,dept select
select * from scott.emp;
select * from scott.dept;
------------read consistency[읽기일관성]-------------
/*
-- usera 가 Transaction중에변경한 sal값(6000)이아닌 
   이전값(5000)을 읽게(select)된다
*/
select sal from scott.emp where ename='KING';
--5000
/*
-- usera 가 Transaction을 종료하면 종료이후에
   반영된값을 읽게(select)된다
*/
select sal from scott.emp where ename='KING';
--6000
---------------------lock[행잠금]-----------------
/*
usera Transaction시 변경행에 lock이걸려있으므로 
변경(update,delete)불가
wait
*/
select * from scott.emp;
--Transactiont시작
update scott.emp set comm=comm*2 where ename='ALLEN';
select * from scott.emp;
--Transactiont종료
commit;
---------------------usera insert------------------
select * from scott.dept;
--다른작업
select * from scott.dept;



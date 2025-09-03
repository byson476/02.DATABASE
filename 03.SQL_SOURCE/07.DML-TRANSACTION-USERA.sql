--usera
--scott이 가지고있는 emp,dept select
select * from scott.emp;
select * from scott.dept;
/*
usera
<<transaction>>
*/
------------read consistency[읽기일관성]-------------
--Transaction시작(DML--> insert delete update)
update 
--Transaction종료


---------------------lock[행잠금]-----------------
--Transaction시작(DML--> insert delete update)
--모든행에 lock이걸림 다른사용자가 수정이불가능

--Transaction종료
--모든행에 lock이풀림 다른사용자가 수정이가능

---------------------usera insert------------------
--Transaction시작(DML--> insert delete update)


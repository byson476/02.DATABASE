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
update scott.emp set sal=6000 where ename='KING';
select sal from scott.emp where ename='KING';
--Transaction종료
commit;

---------------------lock[행잠금]-----------------
--Transaction시작(DML--> insert delete update)
--모든행에 lock이걸림 다른사용자가 수정이불가능
update scott.emp set sal=sal*1.1;
select * from scott.emp;
--Transaction종료
--모든행에 lock이풀림 다른사용자가 수정이가능
commit;
select * from scott.emp;
---------------------usera insert------------------
--Transaction시작(DML--> insert delete update)
insert into scott.dept values(60,'기획팀','제주');
insert into scott.dept values(70,'영업팀','청주');
select * from scott.dept;
commit;

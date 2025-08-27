--sys
/*
<<sys계정>>
*/
--XE 21c버젼에서 계정이름 기존방법대로생성
alter session set "_ORACLE_SCRIPT"=true;
--user 생성
create user usera identified by usera;
create user userb identified by userb;
--user권한부여
--grant dba to usera; 
grant connect,resource,unlimited tablespace to usera;
grant connect,resource,unlimited tablespace to userb;

/*
usera,userb 에 scott계정이 가지고있는 emp,dept
테이블접근권한부여(select,update,delete,insert)
*/
grant all on scott.emp  to usera;
grant all on scott.dept  to usera;

grant all on scott.emp  to userb;
grant all on scott.dept  to userb;




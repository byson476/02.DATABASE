

Run SQL Command Line 실행
--login없이  sqlplus start
C:\Users\itwill>sqlplus /nolog

SQL*Plus: Release 21.0.0.0.0 - Production on 화 6월 27 09:03:48 2023
Version 21.3.0.0.0

Copyright (c) 1982, 2021, Oracle.  All rights reserved.

SQL>

--DAB로 계정접속 
SQL> connect sys/sys as sysdba;
Connected.
--유저생성
SQL> create user scott identified by tiger;
create user scott identified by tiger
            *
1행에 오류:
ORA-65096: 공통 사용자 또는 롤 이름이 부적합합니다.


SQL> alter session set "_ORACLE_SCRIPT"=true;

세션이 변경되었습니다.

SQL> create user scott identified by tiger;

사용자가 생성되었습니다.

--현재유저보기
SQL> show user;
USER은 "SYS"입니다


--권한이불충분해서 접속안됨
SQL> connect scott/tiger;
ERROR:
ORA-01045: 사용자 SCOTT는 CREATE SESSION 권한을 가지고있지 않음; 로그온이 거절되었습니다

--dba계정으로 접속
SQL> connect sys/sys as sysdba;
연결되었습니다.

--권한부여
SQL> grant connect,resource,unlimited tablespace to scott;

권한이 부여되었습니다.

--scott계정으로 접속
SQL>  connect scott/tiger;
연결되었습니다.

SQL> show user;
USER은 "SCOTT"입니다

--USER 패쓰워드변경
SQL> alter user scott identified by lion;
alter user scott identified by lion
*
1행에 오류:
ORA-65048: 플러그인할 수 있는 데이터베이스 XEPDB1에서 현재 DDL 문을 처리하는 중
오류가 발생했습니다.
ORA-01435: 사용자가 존재하지 않습니다

SQL> connect sys/sys as sysdba
연결되었습니다.
SQL> alter user scott identified by lion;

사용자가 변경되었습니다.

SQL> connect scott/lion;
연결되었습니다.


--USER UNLOCK,LOCK
SQL>alter user scott account lock;
SQL>alter user scott account unlock;
ORA-01031: insufficient privileges
--권한이불충분해서 LOCK,UNLOCK안됨



SQL> connect sys/sys as sysdba;

--계정대소문자구분하지않기(21c)
SQL>alter system set sec_case_sensitive_logon = false;

--XE 21c 버젼에서 계정이름 간편하게 기존방법대로생성
/*
12c 부터 c##계정이름 으로 지정하도록 바뀜.. 그렇게 하지 않기 위해서
sys  접속후 ( sqlplus sys/sys_password as sysdba )
alter session set "_ORACLE_SCRIPT"=true; 
*/
SQL> alter session set "_ORACLE_SCRIPT"=true;
/*
SCOTT/TIGER계정의 유래

People ask about the origin of the SCOTT/TIGER sign on, 
a bit of Oracle trivia.
The "SCOTT" schema is named after Bruce Scott, 
one of the original software engineers for the early Oracle database engine.
The Oracle3 demo schema was written by Bruce Scott and consisted of the DEPT, EMP, SALGRADE and BONUS tables.
The password "TIGER" was the name of Scott's cat (now deceased)!
*/










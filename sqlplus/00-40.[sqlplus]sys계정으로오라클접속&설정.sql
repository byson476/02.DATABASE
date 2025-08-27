>> 윈도우검색버튼--> cmd입력 --> enter

Microsoft Windows [Version 10.0.19044.2251]
(c) Microsoft Corporation. All rights reserved.

--login없이  sqlplus start
C:\Users\TEA>sqlplus /nolog

SQL*Plus: Release 18.0.0.0.0 - Production on 수 12월 14 09:24:12 2022
Version 18.4.0.0.0

Copyright (c) 1982, 2018, Oracle.  All rights reserved.

SQL>

--DAB로 계정접속 
SQL> connect sys/sys as sysdba;
연결되었습니다.
connect sys/sys as sysdba;
--XE 21c 버젼에서 계정이름 간편하게 기존방법대로생성
SQL> alter session set "_ORACLE_SCRIPT"=true;

--XE 21c 버젼에서 대소문자 구분없이로그인설정
SQL> alter system set sec_case_sensitive_logon=false;

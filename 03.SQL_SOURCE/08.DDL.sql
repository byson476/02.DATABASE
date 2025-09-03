--DDL(Data Definition Language)

-- ORA-00955: 기존의 객체가 이름을 사용하고 있습니다.
-- 00955. 00000 -  "name is already used by an existing object"

--default값설정





--column data type



--소수점이하자리수는 반올림후 삽입
--소수점이상자리수는 삽입에러
/*
[number]SQL 오류: ORA-01438: 이 열에 대해 지정된 전체 자릿수보다 큰 값이 허용됩니다.
01438. 00000 -  "value larger than specified precision allowed for this column"
*/
/*
SQL 오류: ORA-12899: "SCOTT"."DATA_TYPE"."NAME" 열에 대한 값이 너무 큼(실제: 21, 최대값: 20)
12899. 00000 -  "value too large for column %s (actual: %s, maximum: %s)"
*/

--SQL 오류: ORA-12899: "SCOTT"."DATA_TYPE"."GENDER" 열에 대한 값이 너무 큼(실제: 4, 최대값: 1)
--12899. 00000 -  "value too large for column %s (actual: %s, maximum: %s)"


--date,timestamp



--서브쿼리를 이용한 테이블생성(CTAS :Create Table As Select)

--table만생성

-- ITAS(Insert Table as Select)














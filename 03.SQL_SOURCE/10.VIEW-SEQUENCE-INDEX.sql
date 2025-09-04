--VIEW
--단순VIEW(base table 1개)





--복합VIEW ( base 테이블 여러개)



--view 삭제


--sequence객체생성

           
--sequence값생성

--sequence값참조



/*
시퀀스객체생성이후에 nextval을 한번도 호출하지않은경우 currval을 사용하지못함
*/ 
/*
ORA-08002: 시퀀스 TEST_SEQ2.CURRVAL은 이 세션에서는 정의 되어 있지 않습니다
08002. 00000 -  "sequence %s.CURRVAL is not yet defined in this session"
*Cause:    sequence CURRVAL has been selected before sequence NEXTVAL
*Action:   select NEXTVAL from the sequence before selecting CURRVAL
*/


/*
- 시퀀스를 사용할 수 없는 곳
    WHERE 절
    HAVING 절
    GROUP BY 절
    ORDER BY 절
    DISTINCT 절
    SET 절 (UPDATE문에서)
- 시퀀스를 사용할 수 있는 곳
    SELECT 절
    VALUES 절 (INSERT문에서)
    SET 절 (INSERT INTO ... SELECT ... 사용 시)

*/
--ORA-02287: 시퀀스 번호는 이 위치에 사용할 수 없습니다
--select * from free_board where b_no = free_board_no_seq.currval;
--select * from free_board where b_no = (select free_board_no_seq.currval from dual);


--ORA-00903: 테이블명이 부적합합니다. user,order

--orders





--index


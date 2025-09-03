--userb
--scott이 가지고있는 emp,dept select

------------read consistency[읽기일관성]-------------
/*
-- usera 가 Transaction중에변경한 sal값(6000)이아닌 
   이전값(5000)을 읽게(select)된다
*/


/*
-- usera 가 Transaction을 종료하면 종료이후에
   반영된값을 읽게(select)된다
*/


---------------------lock[행잠금]-----------------
/*
usera Transaction시 변경행에 lock이걸려있으므로 
변경(update,delete)불가
wait
*/


--Transactiont시작 

--Transactiont종료

---------------------usera insert------------------

--다른작업




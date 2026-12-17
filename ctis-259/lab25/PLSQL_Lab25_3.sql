SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE product_buyers(p_pid IN NUMBER)
IS
    v_pname PRODUCT.PNAME%TYPE;
    COUNTER NUMBER := 1;
    NOFTOTAL NUMBER := 0;
    CURSOR p_cursor IS
    SELECT PNAME,QUANTITY,C.CID,C.CUSTNAME,C.CUSTSURNAME,sum(QUANTITY) as TOTAL
    FROM PRODUCT P,RECEIPT_DETAILS RD,RECEIPT R,CUST C
    WHERE C.CID=R.CID AND R.RID=RD.RID AND RD.PID=P.PID
    AND P.PID=p_pid
    GROUP BY(PNAME,QUANTITY,C.CID,C.CUSTNAME,C.CUSTSURNAME)
    ORDER BY QUANTITY ASC;
BEGIN
    SELECT PNAME
    INTO v_pname
    FROM PRODUCT
    WHERE PID = p_pid;
    
    FOR p IN p_cursor LOOP
        IF(COUNTER=1) THEN dbms_output.put_line('Buyers of '||p.PNAME||' '||p_pid); END IF;
        
        dbms_output.put_line(COUNTER||'. '||p.CUSTNAME||' '||p.CUSTSURNAME||'ID: '||p.CID||
        ' - '||p.TOTAL||' item(s)');
        COUNTER := COUNTER + 1;
        NOFTOTAL := NOFTOTAL + p.TOTAL;
    END LOOP;
    COUNTER := COUNTER - 1;
    dbms_output.put_line('Total: '||COUNTER||' customer(s), '||NOFTOTAL||' item(s)');
    IF(COUNTER=0) THEN 
        dbms_output.put_line('Buyers of '||p_pid);
        dbms_output.put_line('No customer has bought this product yet.');
    END IF;
    
    EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Product ' || p_pid || ' not found.');
END;
/
ACCEPT ProductID NUMBER PROMPT 'Enter Product ID'
DECLARE 
    product NUMBER := &ProductID;
BEGIN
  PRODUCT_BUYERS(product);
END;
/



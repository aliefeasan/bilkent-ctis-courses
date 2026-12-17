SET SERVEROUTPUT ON;

CREATE OR REPLACE FUNCTION calculate_coupon
RETURN NUMBER
IS
    nOfCoupon NUMBER:=0;
    coupon NUMBER;
    CURSOR CUST_C IS
    SELECT customerNo,firstName,lastName,sum(quantity)*amount as TOTAL
    FROM STORECUSTOMER JOIN PURCHASE USING(customerNo)
    GROUP BY(customerNo,firstName,lastName,amount)
    ORDER BY customerNo;
    
BEGIN
    FOR c IN CUST_C LOOP
        dbms_output.put_line(c.customerNo||' '||c.firstName||' '||c.lastName
        ||' total purchase = '||c.TOTAL ||' ');
        IF c.TOTAL>100000 THEN 
            coupon:=c.TOTAL*0.1;
            dbms_output.put_line('Coupon(%10): '||coupon||' TL');
            nOfCoupon := nOfCoupon+1;
        ELSIF c.TOTAL>=50000 AND c.TOTAL<=99999 THEN
            coupon:=c.TOTAL*0.05;
            dbms_output.put_line('Coupon(%5): '||coupon||' TL');
            nOfCoupon := nOfCoupon+1;
        ELSIF c.TOTAL>=20000 AND c.TOTAL<=49999 THEN
            coupon:=c.TOTAL*0.02;
            dbms_output.put_line('Coupon(%2): '||coupon||' TL');  
            nOfCoupon := nOfCoupon+1;
        ELSE
            dbms_output.put_line('NO COUPON'); 
        END IF;
        dbms_output.put_line('---------------------');
    END LOOP;
    RETURN nOfCoupon;
END;
/

DECLARE
    nOfCoupon NUMBER;
BEGIN
    nOfCoupon:=calculate_coupon();
    dbms_output.put_line('Total number of customers recieving coupons: '||nOfCoupon);
END;
/


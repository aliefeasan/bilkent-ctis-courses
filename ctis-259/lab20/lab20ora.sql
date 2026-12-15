SELECT * FROM EMPLOYEES;    
CREATE OR REPLACE PROCEDURE disp_employee(given_department_id IN NUMBER)
IS
    CURSOR cursor_emp IS 
    SELECT FIRST_NAME,LAST_NAME,SALARY
    FROM EMPLOYEES
    WHERE DEPARTMENT_ID=given_department_id;
BEGIN
    FOR emp IN cursor_emp
    LOOP
        dbms_output.put_line(emp.first_name|| ' '||emp.last_name||' '
        ||emp.salary);
    END LOOP;
END;
/

SET SERVEROUTPUT ON;

EXECUTE disp_employee(&enterDepartmentId);

CREATE OR REPLACE PROCEDURE emp_sal(given_department_id IN NUMBER,
                                    raise_amount IN NUMBER)
IS  
BEGIN   
    UPDATE EMPLOYEES
    SET SALARY=SALARY+raise_amount
    WHERE DEPARTMENT_ID=given_department_id;
    
    IF(sql%notfound) THEN dmbs_output.put_line('There is no record in the table');
    ELSIF(sql%found) THEN dmbs_output.put_line(sql%rowcount||' number of record have been changed');
    ENDIF;
END;
/

    
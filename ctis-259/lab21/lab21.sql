select * from borrowing;
select * from students;
select * from books;


CREATE OR REPLACE VIEW borrow_info
    AS
    SELECT STUID,STNAME,STSURNAME,count(STUID) AS "number of borrowings"
    FROM BORROWING,STUDENTS
    WHERE STUID=STID
    GROUP BY(STUID,STNAME,STSURNAME);
   
SELECT * FROM borrow_info;

SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE CALCULATEPUNISHMENT
IS
    daily_punishment NUMBER := 2.25;
BEGIN
    UPDATE BORROWING
    SET PUNISHMENT=daily_punishment*TO_NUMBER(returndate-duedate)WHERE RETURNDATE>DUEDATE;
    
    IF(sql%found) THEN dbms_output.put_line(sql%rowcount||' number of records have been changed');
    ELSIF(sql%notfound) THEN dbms_output.put_line('there is no late return');
    END IF;
END;
/

EXECUTE CALCULATEPUNISHMENT;

CREATE OR REPLACE PROCEDURE DISPLAYBOOKS
IS  
    b_isbn books.isbn%type;
    b_title books.title%type;
    b_status books.status%type;
    CURSOR cursor_books IS
    SELECT isbn,title,status
    FROM books;
BEGIN
    dbms_output.put_line('List of Available Books');
    OPEN cursor_books;
    LOOP
    FETCH cursor_books INTO b_isbn,b_title,b_status;
    dbms_output.put_line(b_isbn||' '||b_title||' '||b_status);
    EXIT WHEN cursor_books%NOTFOUND;
    END LOOP;
    CLOSE cursor_books;
END;
/

EXECUTE DISPLAYBOOKS;

CREATE OR REPLACE PROCEDURE DISPLAYBOOKS2
IS
    CURSOR cursor_books IS
    SELECT isbn,title,status
    FROM books;
BEGIN
    dbms_output.put_line('List of Available Books');
    FOR book IN cursor_books LOOP
    dbms_output.put_line(book.isbn||' '||book.title||' '||book.status);
    END LOOP;
END;
/

EXECUTE DISPLAYBOOKS2;


CREATE OR REPLACE PROCEDURE RESERVATION(input_isbn IN VARCHAR2,student_id IN NUMBER)
IS
    STATUS_B books.status%type;
BEGIN
    SELECT STATUS INTO STATUS_B
    FROM BOOKS
    WHERE isbn=input_isbn;

    IF(STATUS_B='A') THEN 
        INSERT INTO borrowing
        VALUES(student_id,input_isbn,SYSDATE,null,SYSDATE+15,0); 
        dbms_output.put_line('The book '||input_isbn||' borrowed.');
        UPDATE BOOKS
        SET STATUS='N' WHERE isbn=input_isbn;
    ELSE dbms_output.put_line('The book '||input_isbn||' can not be borrowed.');
    END IF;
    
END;
/


EXECUTE RESERVATION('&enterIsbn',&enterstudent_id);

SET SERVEROUTPUT ON;

CREATE OR REPLACE PROCEDURE PUNISHMENTLEVEL
IS
    CURSOR borrow_cursor IS
    SELECT STUID,STNAME,STSURNAME,sum(PUNISHMENT)
    FROM BORROWING,STUDENTS
    WHERE STUID=STID
    GROUP BY(STUID,STNAME,STSURNAME);
    studentFName students.stname%type;
    studentLName students.stname%type;
    studentId borrowing.stuid%type;
    totalPunishment borrowing.punishment%type;
    counter NUMBER := 0;
BEGIN
    OPEN borrow_cursor;
    
    LOOP    
    FETCH borrow_cursor INTO studentId,studentFName,studentLName,totalPunishment;
    EXIT WHEN borrow_cursor%notfound;
    dbms_output.put(studentId||' '||studentFName||studentLName||': ');
    IF(totalPunishment>10) 
    THEN dbms_output.put('Red Level user with the punishment payment ');
    counter := counter + 1;
    ELSIF(totalPunishment>1 AND totalPunishment<10) 
    THEN dbms_output.put('Yellow Level user with the punishment payment ');
    ELSE dbms_output.put('Green Level user with the punishment payment ');
    END IF;
    dbms_output.put_line(totalPunishment||' TL');
    END LOOP;
    dbms_output.put_line('Total number of Red Level Users: '|| counter);
    CLOSE borrow_cursor;
END;
/

EXECUTE PUNISHMENTLEVEL;

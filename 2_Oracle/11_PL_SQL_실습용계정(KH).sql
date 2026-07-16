/*
    * PL/SQL : PROCEDURE LANGUAGE EXTENSION TO SQL
    
    - 오라클 자체에 내장되어 있는 절차적 언어
    - SQL(PL/SQL) 문장 내에 변수 정의, 조건문, 반복문 등을 지원
    
    [구조]
    
        [선언부]   : DECLARE로 시작. 변수나 상수를 선언하고 초기화하는 부분. 생략가능
        실행부     : BEGIN ~ END. SQL문 또는 제어문(조건문, 반복문) 등의 로직을 작성하는 부분
        [예외처리부]: EXCEPTION ~~ . 실행 중 예외(오류) 발생 시 해결하기 위한 부분.
*/

-- * 화면에 출력하기 위한 설정(DBMS_OUTPUT)
-- 접속할 때마다, 새로운 워크시트 창을 열 때 실행해야 함
SET SERVEROUTPUT ON;

-- HELLO ORACLE 출력
BEGIN
    DBMS_OUTPUT.PUT_LINE('HELLO ORACLE');
END;
/
--> 자바의 PRINTLN

-------------------------------------------------------------
/*
    * 선언부 (DECLARE)
        : 변수 또는 상수를 선언하는 부분 (선언과 동시에 초기화도 가능)
*/

/*
    * 일반 타입 변수
    변수명 [CONSTANT] 데이터타입 [:=값];
    
    * 자바와의 차이점
        1) 자바에서는 데이터타입 변수명; 이지만 PL/SQL 에서는 변수명 데이터타입; 이다
        2) 자바에서는 대입 연산자가 =이지만, PL/SQL 에서는 :=
        3) 상수 선언 시 자바에서는 final, PL/SQL에서는 CONSTANT
*/

DECLARE
    NAME VARCHAR2(10);
    AGE NUMBER;
    CLASS CONSTANT CHAR(1) := 'C';
BEGIN
    NAME := '임수진';
    AGE := 20;
    
    DBMS_OUTPUT.PUT_LINE('이름 : '||NAME);
    DBMS_OUTPUT.PUT_LINE('나이 : '||AGE);
    DBMS_OUTPUT.PUT_LINE('강의장 : '||CLASS);
END;    
/

-- 값을 입력받아 변수에 대입
-- => &이름과 같이 작성 시 값을 입력받을 수 있음
DECLARE
    EID NUMBER;
    ENAME VARCHAR2(10);
BEGIN
    --ENAME := '임수진';
    ENAME := '&이름';
    --EID := &직원번호;
    EID:= 999;
    DBMS_OUTPUT.PUT_LINE('이름 : '||ENAME);
    DBMS_OUTPUT.PUT_LINE('직원번호 : '||EID);
END;    
/

------------------------------------------------------
/*
    참조(레퍼런스) 타입 변수
    [%TYPE]
    : 특정 테이블의 특정 컬럼 데이터 타입을 그대로 가져와서 변수로 선언
    
    변수명 테이블명.컬럼명%TYPE
*/

-- EMPLOYEE 테이블의 EMP_ID, EMP_NAME, SALALRY 컬럼 참조

DECLARE
    EID EMPLOYEE.EMP_ID%TYPE;
    ENAME EMPLOYEE.EMP_NAME%TYPE;
    SAL EMPLOYEE.SALARY%TYPE;
BEGIN
    SELECT EMP_ID, EMP_NAME, SALARY
    INTO EID, ENAME, SAL
    FROM EMPLOYEE
    WHERE EMP_ID = '&직원번호';
    
    DBMS_OUTPUT.PUT_LINE('직원 번호 : '||EID);
    DBMS_OUTPUT.PUT_LINE('직원 이름 : '||ENAME);
    DBMS_OUTPUT.PUT_LINE('급여 : '||SAL);
END;
/


-- [QUIZ] 직원 번호를 입력받아, 해당 직원의 직원 번호, 이름, 직급코드, 급여, 부서명을 출력해보기

DECLARE
    EID EMPLOYEE.EMP_ID%TYPE;
    ENAME EMPLOYEE.EMP_NAME%TYPE;
    EJCODE EMPLOYEE.JOB_CODE%TYPE;
    ESAL EMPLOYEE.SALARY%TYPE;
    EDTITLE DEPARTMENT.DEPT_TITLE%TYPE;
BEGIN
    SELECT EMP_ID, EMP_NAME, JOB_CODE, SALARY, DEPT_TITLE
    INTO EID, ENAME, EJCODE, ESAL, EDTITLE
    FROM EMPLOYEE
        JOIN DEPARTMENT ON DEPT_CODE = DEPT_ID
    WHERE EMP_ID = '&직원번호'
    ;
    DBMS_OUTPUT.PUT_LINE(EID||', '||ENAME||', '||EJCODE||', '||ESAL||', '||EDTITLE);
END;
/


/*
    ROW 타입 변수
    [ %ROWTYPE]
    : 테이블의 한 행 전체를 통째로 담을 수 있는 변수
*/

DECLARE
    E EMPLOYEE%ROWTYPE;
BEGIN
    SELECT * 
    INTO E
    FROM EMPLOYEE
    WHERE EMP_ID = '&직원번호'
    ;
    DBMS_OUTPUT.PUT_LINE('직원 번호 : '||E.EMP_ID);
    DBMS_OUTPUT.PUT_LINE('직원 이름 : '||E.EMP_NAME);
    DBMS_OUTPUT.PUT_LINE('급여 : '||E.SALARY);
    
    DBMS_OUTPUT.PUT_LINE('보너스 : '||NVL(E.BONUS,0));
END;
/

/*
    * 실행부 *
    * 조건문
        - 단일 IF문    :   IF 조건식 THEN 실행할 내용 END IF;
        - IF ELSE문   :   IF 조건식 THEN 실행할 내용 ELSE 만족하지 않을때 실행 END IF;
        - IF ELSIF문  :   IF 조건식1 THEN 실행1 ELSIF 조건식2 THEN 실행2 ELSE 실행3 END IF;
            => 자바에선 else if(조건식) 이었지만, 오라클에서는 elsif 이다.
*/
DECLARE
    SCORE NUMBER;
    GRADE CHAR(1);
BEGIN
    SCORE := &점수;
    IF SCORE >= 90 THEN GRADE := 'A';
    ELSIF SCORE >= 80 THEN GRADE := 'B';
    ELSIF SCORE >= 70 THEN GRADE := 'C';
    ELSIF SCORE >= 60 THEN GRADE := 'D';
    ELSE GRADE := 'F';
    END IF;
    DBMS_OUTPUT.PUT_LINE('점수는'||SCORE||'이고, 등급은 '||GRADE||'입니다.');
    
    IF GRADE = 'F'
        THEN DBMS_OUTPUT.PUT_LINE('F등급은 재평가 대상입니다.');
    END IF;
END;
/

--직원번호, 이름 , 급여, 보너스 출력
-- 보너스를 받지 않는 경우 보너스를 받지않는 직원입니다.

DECLARE
E EMPLOYEE%ROWTYPE;
BEGIN
SELECT * 
INTO E
FROM EMPLOYEE
WHERE EMP_ID = '&직원번호';

DBMS_OUTPUT.PUT_LINE('직원 번호 : '||E.EMP_ID);
DBMS_OUTPUT.PUT_LINE('직원 이름 : '||E.EMP_NAME);
DBMS_OUTPUT.PUT_LINE('급여 : '||E.SALARY);
DBMS_OUTPUT.PUT_LINE('보너스 : '||NVL(E.BONUS,0));

IF E.BONUS IS NULL 
    THEN DBMS_OUTPUT.PUT_LINE('보너스를 받지 않는 직원입니다.');
END IF;
END;
/


---------------------------------------------------------------------------

/*
    반복문
    
    - FOR LOOP문
        
        FOR 변수명 IN [REVERSE] 초기값..끝값
        LOOP
            반복할 내용
        END LOOP;
*/

--TEST 테이블, SEQ_TNO 시퀀스
-- TEST 테이블 : TNO(PK,숫자), TDATE(날짜)
-- SEQ_TNO 시퀀스 : 1부터 시작, 1000까지만 증가, 2씩 증가, 순환X, 캐시X
DROP SEQUENCE SEQ_TNO;
CREATE SEQUENCE SEQ_TNO
START WITH 1
INCREMENT BY 2
NOCYCLE
MAXVALUE 1000
NOCACHE;

DROP TABLE TEST;
CREATE TABLE TEST(
TNO NUMBER PRIMARY KEY,
TDATE DATE
);


-- TSET테이블에 100개의 데이터를 추가

BEGIN
    FOR I IN 1..100
    LOOP
        INSERT INTO TEST VALUES (SEQ_TNO.NEXTVAL, SYSDATE);
    END LOOP;
    COMMIT;
END;
/

SELECT COUNT(*) FROM TEST;

/*
    예외처리부 EXCEPTION
    : 자바의 TRY CATCH 블록과 유사한 처리
    
    EXCEPTION
        WHEN 예외명1 THEN 처리구분1;
        WHEN 예외명2 THEN 처리구분2;
        WHEN OTHERS THEN 그외의 모든 예외에 대한 처리 구문;
    
    * 자주 만나는 예외들
        - NO_DATA_FOUND : SELECT INTO 결과가 단 한 행도 없을 때
        - TOO_MANY_ROWS : SELECT INTO 결과가 여러행일때
        - ZORE_DIVIDE   : 0으로 숫자를 나누려고 할 때 발생
        - DUP_VAL_ON_INDEX : 기본키(PK), UNIQUE 등 중복된 값을 저장하려고 할 때 발생
*/

-- 직원번호를 입력받아, 노옹철 직원의 번호를 변경
BEGIN
    UPDATE EMPLOYEE
    SET EMP_ID = '&변경할직원번호'
    WHERE EMP_NAME = '노옹철'
    ;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN DBMS_OUTPUT.PUT_LINE('ERROR! 이미 존재하는 번호입니다. 다른 번호를 입력하세요.');
END;
/

SELECT EMP_ID FROM EMPLOYEE WHERE EMP_NAME = '노옹철';

ROLLBACK;
------------------------------------------------------------------

/*
    * PL/SQL 프로시저
    : 특정 비즈니스 로직을 처리하는 PL/SQL 코드를 DB에 저장해둘 수 있는 객체
    
    - 매개변수 종류
        * IN : 자바 메소드의 매개변수처럼, 외부에서 프로시저 내부로 값을가지고 올 때 사용
        * OUT : 반환값처럼 프로시저가 처리한 결과를 외부로 줄 때 사용
*/

CREATE OR REPLACE PROCEDURE INSERT_TEST_DATA
(
    DCOUNT IN NUMBER
)
IS
BEGIN
    FOR I IN 1..DCOUNT
    LOOP
        INSERT INTO TEST VALUES (SEQ_TNO.NEXTVAL, SYSDATE);
    END LOOP;
    COMMIT;
    DBMS_OUTPUT.PUT_LINE(DCOUNT||'개의 데이터가 추가되었습니다.');
END;
/

-- * 생성된 프로시저를 사용(실행)
CALL INSERT_TEST_DATA(50);

BEGIN
    INSERT_TEST_DATA(20);
END;
/

SELECT COUNT(*) FROM TEST;

/*
    * TRIGGER
    : 특정 테이블에 DML문에 의해 변경 사항(이벤트)이 발생했을 때
      자동으로 매번실행할 내용을 미리 정의해두는 객체
      
      - 종류 -
      [1] 실행 시기에 따른 분류
        * BEFORE TRIGGER    : 테이블의 데이터가 바뀌기 "전"에 트리거 실행
        * AFTER TRIGGER     : 테이블의 데이터가 바뀐 "후"에 트리거 실행
        
      [2] 영향을 받는 행에 따른 분류
        * 문장 트리거 : SQL문이 실행될 때 딱 "한 번"만 트리거 실행
        * 행 트리거  : SQL문에 의해 영향받는 행의 개수만큼 "매번" 트리거 실행
                    => 반드시 FOR EACH ROW 옵션을 작성해야함
                    
        - 가상 변수(의사 레코드) -
            * :OLD => 변경 전 데이터 UPDATE, DELETE 전 데이터
            * :NEW => 변경 후 데이터 UPDATE, INSERT 후 데이터
            
        * 트리거 생성 *
    
        CREATE [OR REPLACE] TRIGGER 트리거명
        BEFORE|AFTER 
        INSERT|UPDATE|DELETE [OF 컬럼명] ON 테이블명
        [FOR EACH ROW]
        
        DECLARE
        
        BEGIN
        
        EXCEPTION
        
        END;
        /
*/

-- EMPLOYEE 테이블에 데이터가 추가된 후 작동하는 행 트리거 생성
--- XXX님 환영합니다

CREATE OR REPLACE TRIGGER TRG_WELCOME
AFTER INSERT ON EMPLOYEE
FOR EACH ROW

BEGIN
    DBMS_OUTPUT.PUT_LINE(:NEW.EMP_NAME||'님 환영합니다 ^^');
END;
/

INSERT INTO EMPLOYEE (EMP_ID, EMP_NAME, EMP_NO, JOB_CODE, HIRE_DATE) 
            VALUES (SEQ_ENO.NEXTVAL, '가나다', '880808-1234567', 'J3', SYSDATE);

ROLLBACK;

SELECT * FROM EMPLOYEE;

SELECT * FROM USER_SEQUENCES;
SELECT SEQ_ENO.CURRVAL FROM DUAL;
ROLLBACK;

------------------------------------------------------------------
-- * 상품 입고, 출고 관련 재고 관리 시스템

-- 상품 테이블
CREATE TABLE TB_PRODUCT(
    PNO NUMBER PRIMARY KEY,
    PNAME VARCHAR2(30) NOT NULL,
    BRAND VARCHAR2(30) NOT NULL,
    PRICE NUMBER DEFAULT 0,
    STOCK NUMBER DEFAULT 0
);

CREATE SEQUENCE SEQ_PNO
START WITH 200
INCREMENT BY 5
NOCACHE;

INSERT INTO TB_PRODUCT (PNO, PNAME, BRAND) VALUES (SEQ_PNO.NEXTVAL, '뽕따', '해태');
INSERT INTO TB_PRODUCT VALUES (SEQ_PNO.NEXTVAL, '빠삐코', '롯데', 1200 , 20);
INSERT INTO TB_PRODUCT VALUES (SEQ_PNO.NEXTVAL, '토마토마', '크라운', 1200 , 10);

SELECT * FROM TB_PRODUCT;
COMMIT;

-- 입출고 내역 테이블
CREATE TABLE TB_PDETAIL(
    DNO NUMBER PRIMARY KEY,
    PNO NUMBER REFERENCES TB_PRODUCT,--(PNO)
    DDATA DATE DEFAULT SYSDATE,
    AMOUNT NUMBER NOT NULL,
    DTYPE CHAR(6) CHECK(DTYPE IN ('입고', '출고'))
);

CREATE SEQUENCE SEQ_DNO
NOCACHE;

-- 트리거를 사용하지 않은 경우
-- 205번 상품이 5개 출고
-- 1) 입출고내역 테이블에 데이터 추가
INSERT INTO TB_PDETAIL VALUES(SEQ_DNO.NEXTVAL, 205, DEFAULT, 5, '출고');
-- 2) 상품 테이블의 재고수량 업데이트(수정)
UPDATE TB_PRODUCT
    SET STOCK = STOCK -5
    WHERE PNO = 205;

-- 200번 상품이 10개 입고
INSERT INTO TB_PDETAIL VALUES(SEQ_DNO.NEXTVAL, 200, DEFAULT, 10, '입고');

UPDATE TB_PRODUCT
    SET STOCK = STOCK +5
    WHERE PNO = 200;

ROLLBACK;


/*
    트리거 설계
    TB_PDETAIL 테이블에 데이터가 1건 추가될 때마다
    추가된 데이터의 상태에 따라 상품의 재고 수량을 수정
*/

CREATE OR REPLACE TRIGGER TRG_PRODUCT
AFTER INSERT ON TB_PDETAIL
FOR EACH ROW

BEGIN
    IF :NEW.DTYPE = '입고'
    THEN 
        UPDATE TB_PRODUCT
        SET STOCK = STOCK + :NEW.AMOUNT
        WHERE PNO = :NEW.PNO;

    ELSE
        UPDATE TB_PRODUCT
        SET STOCK = STOCK - :NEW.AMOUNT
        WHERE PNO = :NEW.PNO;
    END IF;
END;
/

SELECT * FROM TB_PRODUCT;

INSERT INTO TB_PDETAIL VALUES(SEQ_DNO.NEXTVAL, 205, DEFAULT, 7, '출고');
INSERT INTO TB_PDETAIL VALUES(SEQ_DNO.NEXTVAL, 210, DEFAULT, 20, '입고');

SELECT * FROM TB_PDETAIL;
COMMIT;




















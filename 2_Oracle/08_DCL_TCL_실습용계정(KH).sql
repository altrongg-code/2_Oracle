/*
    * DCL (DATA CONTROL LANGUAGE, 데이터 제어어)
    : 사용자 계정에 시스템 권한/ 객체 권한을 부여(GRANT)하거나, 회수(REVOKE)하는 구문
    
    
    -시스템 권한 : DB에 접근하는 권한, 객체를 생성하는 권한
    -객체 권한 : 특정 객체들을 조작할 수 있는 권한
    
*/
--------------------------------------------------------
/*
    * 사용자 계정 생성
        CREATE USER 사용자명 IDENTIFIED BY 비밀번호;
        
        - 사용자명 : C##으로 시작
        - 비밀번호 : 대소문자 구별
        
    * 권한 부여
        GRANT 권한_또는_역할 TO 사용자명;
        
        - 권한 종류 -
        CREATE SESSION  : 접속 권한
        CREATE TABLE    : 테이블 생성 권한
        CREATE VIEW     : 뷰 생성 권한
        CREATE SEQUENCE : 시퀀스 생성 권한
*/

CREATE USER C##SAMPLE IDENTIFIED BY SAMPLE;
--> 현재 계정은 사용자 새엉 권한이 없으므로, 관리자 계정으로 생성해야함

--> 이상태로 접속 시도시 권한이 부여되어있지 않아 CREATE SESSION 권한이 없다는 오류 발생

GRANT CREATE SESSION TO C##SAMPLE;

GRANT CREATE TABLE TO C##SAMPLE;


-- 테이블 생성 후 데이터 추가하려 했으나, 테이블 스페이스 관련 권한 없다고 오류발생
-- SAMPLE 계정에 테이블 스페이스 할당
ALTER USER C##SAMPLE QUOTA 2M ON USERS;   --> 2M 정도 테이블 스페이스 공간 할당


/*
    * 객체 권한
    종류              | 접근 객체
    =======================================
    SELECT           | TABLE, VIEW, SEQUENCE    조회
    INSERT           | TABLE, VIEW              추가
    UPDATE           | TABLE, VIEW              수정
    DELETE           | TABLE, VIEW              삭제
    
    * 권한 부여
    GRANT 권한종류 ON 특정객체 TO 사용자명
    
    예) TEST 계정에 KH계정의 EMPLOYEE 테이블을 조회할 수 있도록 권한 부여
    KH계정에서
    GRANT SELECT ON KH.EMPLOYEE TO TEST;
    
    GRANT SELECT ON C##KH.EMPLOYEE TO C##TEST;
*/

/*
    * 권한 회수
    REVOKE 회수할권한 FROM 사용자명;             -- 시스템 권한
    REVOKE 종류 ON 객체 정보 FROM 사용자명;      -- 객체 접근 권한
    
    예) TEST계정에 부여했던 KH계정의 EMPLOYEE 테이블 조회 권한 회수
    REVODE SELECT ON C##KH.EMPLOYEE FROM C##TEST;
    
*/
--------------------------------------------------------------------------
/*
    * 역할(ROLE) : 특정 권한들을 하나의 집합으로 모아놓은 것
    
    - CONNECT    : 접속 권한(CREATE SESSION)
    - RESOURCE   : 자원(객체)관리, 특정 객체 생성 권한
                   (CREATE TABLE, CREATE SEQUENCE, ...)
*/
-- 역할(ROLE) 조회
SELECT * FROM ROLE_SYS_PRIVS
WHERE ROLE IN ('CONNECT', 'RESOURCE');
-----------------------------------------------------------------------------

/*
    * TCL (TRANSCATION CONTROL LANGUAGE, 트랜잭션 제어어)
    
    - 트랜잭션 : 데이터베이스의 논리적 연산 단위
                데이터의 변경사항(DML 사용 시)을 하나의 묶음처럼 트랜잭션에 모아둠
                COMMIT 사용하기 전까지의 변경사항들을 하나의 트랜잭션으로 담게 됨
                 -> 트랜잭션에 추가되는 SQL(DML) : INSERT / UPDATE / DELETE
                 
    - 종류
        * COMMIT (적용)
        * ROLLBACK (취소)
        * SAVEPOINT 포인트명
        * ROLLBACK TO SAVEPOINT명
                 
*/

-- KH계정으로 접속

-- 테이블 복제 : EMPLOYEE, DEPARTMENT 테이블에서 
-- EMP_ID, EMP_NAME, DEPT_TITLE 조회한 결과를 EMP01 테이블에 목제

DROP TABLE EMP01;

CREATE TABLE EMP01 AS
(SELECT EMP_ID, EMP_NAME, DEPT_TITLE FROM EMPLOYEE JOIN DEPARTMENT ON DEPT_CODE = DEPT_ID);

SELECT * FROM EMP01;

-- 직원 번호가 217, 214 인 직원 정보 삭제 (DML)
DELETE FROM EMP01 WHERE EMP_ID IN ('217','214');   -- 트랜잭션 시작

ROLLBACK;
-------------------------------------------------
DELETE FROM EMP01 WHERE EMP_ID = 217;           -- 트랜잭션 시작
DELETE FROM EMP01 WHERE EMP_ID = 214;

COMMIT;             --> 변경사항 적용. 디스크의 반영됨. 트랜잭션 종료.
-------------------------------------------------
ROLLBACK;           --> 변경사항 취소 => 마지막 커밋 시점으로 돌아감.
-------------------------------------------------
DELETE FROM EMP01 WHERE EMP_ID IN ('208','209','210'); -- 트랜잭션 시작
SELECT * FROM EMP01 ORDER BY EMP_ID;

SAVEPOINT SP;

INSERT INTO EMP01 VALUES ( '500', '무지개', '인사관리부');

DELETE FROM EMP01 WHERE EMP_ID = '215';

ROLLBACK TO SP;
COMMIT;
-----------------------------------------------------------
-- 212번 직원 삭제
DELETE FROM EMP01 WHERE EMP_ID = 212;

CREATE TABLE TEST(
    TID NUMBER
);                  --> DDL (테이블 생성)

ROLLBACK;
SELECT * FROM EMP01;
-- DDL ( CREATE, ALTER, DROP 사용시 기존 트랜잭션 사항들은 COMMIT됨


SELECT EMP_NAME
FROM EMPLOYEE
WHERE (DEPT_CODE,SALARY) IN (SELECT DEPT_CODE, AVG(SALARY)
                            FROM EMPLOYEE
                            GROUP BY DEPT_CODE)
;                            

SELECT EMP_NAME, SALARY , DEPT_CODE
FROM EMPLOYEE E
WHERE SALARY > (SELECT AVG(SALARY)
                FROM EMPLOYEE S
                WHERE S.DEPT_CODE = E.DEPT_CODE)
ORDER BY 3;                

SELECT DEPT_CODE, ROUND(AVG(SALARY))
FROM EMPLOYEE
GROUP BY DEPT_CODE
ORDER BY 1;

SELECT EMP_NAME, SALARY, DEPT_CODE 
FROM EMPLOYEE
ORDER BY 3;


DELETE FROM EMPLOYEE
WHERE EMP_ID IN ('900','901');


COMMIT;













/*
    INSERT 테이블에 새로운 행을 추가하는 구문
*/


/*
    [1] INSERT INTO 테이블명 VALUES (값, 값, 값, 값 ...)
    
*/

SELECT * FROM EMPLOYEE;

INSERT INTO EMPLOYEE VALUES(900, '장현우', '880709-1000000', 
    'hw000@kh.or.kr', NULL, 'D4', 'J4', 4000000,0.3,NULL, SYSDATE, NULL, 'N');

/*
    [2] INSERT INTO 테이블명 (컬럼명1, 컬럼명2, 컬럼명3 ... )
        VALUES (값1, 값2, 값3 ...)
*/

INSERT INTO EMPLOYEE (EMP_ID, EMP_NAME, EMP_NO, EMAIL, JOB_CODE)
                VALUES(901, '공윤정', '040709-4000000', 'yj04@kh.or.kr', 'J6');
                
SELECT * FROM EMPLOYEE;                

/*
    [3] INSERT INTO 테이블명 (서브쿼리)
*/

CREATE TABLE EMP01(
    EMP_ID VARCHAR(3),
    EMP_NAME VARCHAR2(20),
    DEPT_TITLE VARCHAR2(35)
);
SELECT * FROM EMPLOYEE;
SELECT * FROM EMP01;



SELECT EMP_ID, EMP_NAME, DEPT_TITLE
FROM EMPLOYEE, DEPARTMENT
WHERE DEPT_CODE = DEPT_ID (+);

SELECT EMP_ID, EMP_NAME, DEPT_TITLE
FROM EMPLOYEE
    LEFT JOIN DEPARTMENT ON DEPT_CODE = DEPT_ID;

INSERT INTO EMP01(
SELECT EMP_ID, EMP_NAME, DEPT_TITLE
FROM EMPLOYEE
    LEFT JOIN DEPARTMENT ON DEPT_CODE = DEPT_ID
);


SELECT * FROM EMP01;

/*
    [4] INSERT ALL : 두 개 이상의 테이블에 각각 데이터를 추가할 때 사용
                    사용되는 서브커리가 동일한 경우 적용하는 방법
                    
            INSERT ALL
                INTO 테이블명1 VALUES (컬럼명, 컬럼명, ...)
                INTO 테이블명2 VALUES (컬럼명, 컬럼명, ...)
                (서브쿼리)

*/
CREATE TABLE EMP_DEPT
AS (SELECT EMP_ID, EMP_NAME, DEPT_CODE, HIRE_DATE FROM EMPLOYEE WHERE 1=0);

CREATE TABLE EMP_MANAGER
AS (SELECT EMP_ID, EMP_NAME, MANAGER_ID FROM EMPLOYEE WHERE 1=0);

SELECT EMP_ID, EMP_NAME, DEPT_CODE, MANAGER_ID, HIRE_DATE
FROM EMPLOYEE
WHERE DEPT_CODE = 'D1';

INSERT ALL
    INTO EMP_DEPT VALUES (EMP_ID, EMP_NAME, DEPT_CODE, HIRE_DATE)
    INTO EMP_MANAGER VALUES (EMP_ID, EMP_NAME, MANAGER_ID)
    (   SELECT EMP_ID, EMP_NAME, DEPT_CODE, MANAGER_ID, HIRE_DATE
        FROM EMPLOYEE
        WHERE DEPT_CODE = 'D1');

SELECT * FROM EMP_DEPT;
SELECT * FROM EMP_MANAGER;

-------------------------------------------------------------------
/*
    * UPDATE : 테이블에 저장되어 있는 기존의 데이터를 변경하는 구문
    
    UPDATE 테이블명
        SET 컬럼명 = 변경할 값,
            컬럼명 = 변경할 값, ...
            (WHERE 조건식)
    => SET 절에는 여러 개의 컬럼을 동시에 변경 가능 (콤마(,)로 나열해야 함)
    => WHERE절을 생략했을 경우 테이블의 모든 행이 변경됨 (* 주의 필요 *)
*/
-- DEPT_TABLE 테이블에 DEPARTMENT 테이블에 복제 (+ 데이터 포함)
CREATE TABLE DEPT_TABLE
AS (SELECT * FROM DEPARTMENT);

SELECT * FROM DEPT_TABLE;

-- 부서코드가 D1인 부서명을 '인사팀'으로 변경
UPDATE DEPT_TABLE 
    SET DEPT_TITLE = '인사팀'
    WHERE DEPT_ID = 'D1';


UPDATE DEPT_TABLE
    SET DEPT_TITLE = '전략기획팀'
    WHERE DEPT_ID = 'D9';

SELECT * FROM DEPT_TABLE;

CREATE TABLE EMP_TABLE
AS (SELECT EMP_ID, EMP_NAME, DEPT_CODE, SALARY, BONUS FROM EMPLOYEE);

SELECT * FROM EMP_TABLE;

-- 직원번호가 900번인 직원의 급여를 500만원으로 변경(인상)

UPDATE EMP_TABLE 
    SET SALARY = 5000000
    WHERE EMP_ID = '900';

SELECT * FROM EMP_TABLE;

-- 대북혼 직원의 급여를 450만원 , 보너스를 0.2 변경

UPDATE EMP_TABLE
    SET SALARY = 4500000,
        BONUS = 0.2
    WHERE EMP_NAME = '대북혼';

SELECT * FROM EMP_TABLE;

UPDATE EMP_TABLE
    SET SALARY = SALARY*1.1
    ;

/*
    UPDATE 문에 서브쿼리 사용하기
    
    UPDATE 테이블명
        SET 컬럼명 = ( 서브쿼리 )
    [WHERE 조건]
*/

UPDATE EMP_TABLE
    SET SALARY = (SELECT SALARY FROM EMPLOYEE WHERE EMP_NAME = '유재식'),
        BONUS = (SELECT BONUS FROM EMPLOYEE WHERE EMP_NAME = '유재식')
    WHERE EMP_NAME = '방명수'
    ;


SELECT * FROM EMP_TABLE;

-- 다중열 서브쿼리 적용

UPDATE EMP_TABLE
    SET (SALARY, BONUS) = ( SELECT SALARY, BONUS FROM EMP_TABLE WHERE EMP_NAME = '유재식')
    WHERE EMP_NAME = '윤은해';
    
SELECT * FROM EMP_TABLE;

SELECT EMP_ID
FROM EMP_TABLE
    JOIN DEPARTMENT ON DEPT_CODE = DEPT_ID
    JOIN LOCATION ON LOCATION_ID = LOCAL_CODE
WHERE LOCAL_NAME LIKE 'ASIA%';
---> 다중행 서브쿼리! IN 사용

UPDATE EMP_TABLE
    SET BONUS = 0.3
    WHERE EMP_ID IN (SELECT EMP_ID
                    FROM EMP_TABLE
                    JOIN DEPARTMENT ON DEPT_CODE = DEPT_ID
                    JOIN LOCATION ON LOCATION_ID = LOCAL_CODE   
                    WHERE LOCAL_NAME LIKE 'ASIA%')
;

SELECT * FROM EMP_TABLE;

/*
    DELETE 테이블에 저장되어 있는 데이터 삭제
    
    DELETE FROM 테이블명
    WHERE 조건
    조건 안달시 전체삭제
*/

DELETE FROM EMPLOYEE;

SELECT * FROM EMPLOYEE;
ROLLBACK;

DELETE FROM EMP_TABLE WHERE EMP_ID = 901;
SELECT * FROM EMP_TABLE WHERE EMP_ID = 901;

DELETE FROM EMP_TABLE WHERE EMP_NAME = '장현우';
SELECT * FROM EMP_TABLE WHERE EMP_NAME = '장현우';

TRUNCATE TABLE EMP_TABLE;

















/*
    * VIEW
    : SELECT문을 저장해둘 수 있는 객체
    => 자주 사용되는 길고 복잡한 쿼리문을 저장해두면 매번 다시 작성할 필요가 없음
        일종의 임시 테이블 역할 (실제 데이터를 복사해서 저장하는게 아니라 SQL(SELECT)문만 저장함
*/

-- * EMPLOYEE DEPARTMENT JOB LOCATION NATIONAL SAL_GRADE

-- 한국에서 근무하는 직원 정보 조회 
-- 직원번호, 이름, 부서명, 급여, 근무국가명
SELECT EMP_ID, EMP_NAME, DEPT_TITLE, SALARY, NATIONAL_NAME
FROM EMPLOYEE E, DEPARTMENT D, LOCATION L, NATIONAL N
WHERE DEPT_ID = DEPT_CODE 
    AND LOCAL_CODE = LOCATION_ID
    AND L.NATIONAL_CODE = N.NATIONAL_CODE
    AND NATIONAL_NAME = '한국';

-- 러시아에서 근무하는 직원 정보 조회 
-- 직원번호, 이름, 부서명, 급여, 근무국가명
SELECT EMP_ID, EMP_NAME, DEPT_TITLE, SALARY, NATIONAL_NAME
FROM EMPLOYEE E, DEPARTMENT D, LOCATION L, NATIONAL N
WHERE DEPT_ID = DEPT_CODE 
    AND LOCAL_CODE = LOCATION_ID
    AND L.NATIONAL_CODE = N.NATIONAL_CODE
    AND NATIONAL_NAME = '러시아';
---------------------------------------------------------

/*
    VIEW 생성하기
    
    CREATE [OR REPLACE] VIEW 뷰명
    AS 서브쿼리
    => VIEW 객체를 생성할 때는 서브쿼리에 괄호()를 붙이지 않음
    
    [참고] 이름 표기 규칙
        - 테이블 : TB_XXX
        - 뷰    : VW_XXX
*/
-- VW_EMPLOYEE 뷰 객체 생성
CREATE OR REPLACE VIEW VW_EMP
AS 
SELECT EMP_ID, EMP_NAME, DEPT_TITLE, SALARY, NATIONAL_NAME
FROM EMPLOYEE E, DEPARTMENT D, LOCATION L, NATIONAL N
WHERE DEPT_ID = DEPT_CODE 
    AND LOCAL_CODE = LOCATION_ID
    AND L.NATIONAL_CODE = N.NATIONAL_CODE
;
--> 처음 뷰 생성 시 권한부족 오류 발생할 수 있음
-- 관리자 계정으로 현재 계정의 사용자에게 CREATE VIEW 권한 부여

--GRANT CREATE VIEW TO C##KH;

-- 현재 사용자에 생성된 뷰 확인
SELECT * FROM USER_VIEWS;

-- 생성된 뷰 직접 조회
SELECT * FROM VW_EMP;

-- 한국에서 근무하는 직원
SELECT * FROM VW_EMP WHERE NATIONAL_NAME = '한국';

SELECT * FROM VW_EMP WHERE NATIONAL_NAME = '러시아';

----------------------------------------------------------

SELECT EMP_ID, EMP_NAME, JOB_NAME, 
    DECODE(SUBSTR(EMP_NO,8,1),1,'남','여') GENDER, 
    EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM HIRE_DATE) 근무년수
FROM EMPLOYEE
    NATURAL JOIN JOB
;

CREATE OR REPLACE VIEW VW_EMPJOB
AS 
    SELECT EMP_ID, EMP_NAME, JOB_NAME, 
        DECODE(SUBSTR(EMP_NO,8,1),1,'남','여') GENDER, 
        EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM HIRE_DATE) 근무년수
    FROM EMPLOYEE
        NATURAL JOIN JOB
;

-- 별칭 부여 1) 서브쿼리에 직접 별칭 부여하기
CREATE OR REPLACE VIEW VW_EMPJOB
AS 
    SELECT EMP_ID, EMP_NAME, JOB_NAME, 
        DECODE(SUBSTR(EMP_NO,8,1),1,'남','여') 성별, 
        EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM HIRE_DATE) 근무년수
    FROM EMPLOYEE
        NATURAL JOIN JOB
        ;

-- 별칭 부여 2) 뷰 이름 선언 시 컬럼명 정의하기
CREATE OR REPLACE VIEW VW_EMPJOB (직원번호, 이름, 직급명, 성별, 근무년수)
AS 
    SELECT EMP_ID, EMP_NAME, JOB_NAME, 
        DECODE(SUBSTR(EMP_NO,8,1),1,'남','여'), 
        EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM HIRE_DATE)
    FROM EMPLOYEE
        NATURAL JOIN JOB
;


SELECT * FROM VW_EMPJOB;

SELECT * FROM VW_EMPJOB
WHERE 성별 = '여';
-- 근무 연수가 20년 이상인 직원 조회

SELECT * FROM VW_EMPJOB
WHERE 근무년수 >= 20;
----------------------------------------------------------------------------
/*
    * 생성된 뷰를 통해서 DML(INSERT, UPDATE, DELETE) 실행
    
    뷰는 가상 테이블이므로, 뷰를 통해 DML을 수행하면 '원본 테이블'의 데이터가 변경된다
*/

-- JOB 테이블을 뷰로 생성

CREATE OR REPLACE VIEW VW_JOB AS
SELECT JOB_CODE, JOB_NAME FROM JOB;

-- 뷰를 통해서 데이터 삽입
INSERT INTO VW_JOB VALUES ('J8', '인턴');

-- 뷰를 통해서 데이터 수정
UPDATE VW_JOB 
SET JOB_NAME = '알바'
WHERE JOB_CODE = 'J8';

-- 뷰를 통해서 데이터 삭제
DELETE FROM VW_JOB
WHERE JOB_CODE = 'J8';

SELECT * FROM VW_JOB;
SELECT * FROM JOB;

ROLLBACK;

/*
    * 뷰를 통한 DML 변경이 불가능한 경우
    
    1) 뷰에 포함되지 않은 원본 테이블의 컬럼이 NOT NULL 제약조건을 가질 때 (INSERT 불가)
    2) 산술연산식이나 함수식으로 만들어진 컬럼을 수정하려 할 때
    3) 중복제거(DISTINCT) 구문이 포함된 경우
    4) GROUP BY / HAVING 등 집계함수가 사용된 경우
    5) 2개 이상의 테이블을 JOIN 하여 만든 복합 SELECT문인 경우
*/

/*
    뷰 생성 옵션
    - FORCE : 테이블이 없어도 뷰를 강제로 생성
    - WITH CHECK OPTION : 뷰(서브쿼리)의 조건절에 위배되는 데이터 조작(DML)을 차단
    - WITH READ ONLY : DML 조작을 원천 차단하고 SELECT만 허용
*/

CREATE OR REPLACE FORCE VIEW VW_TEST
AS SELECT TEST_ID, TEST_NAME FROM TB_TEST; --존재하지 않는 테이블
-- 경고와 함께 뷰 자체는 생성

SELECT * FROM VW_TEST;

SELECT * FROM USER_VIEWS;

-- * WTIH CHECK OPTION
CREATE OR REPLACE VIEW VW_EMP_SAL AS
    SELECT EMP_ID, EMP_NAME, SALARY
    FROM EMPLOYEE
    WHERE SALARY >= 3000000
WITH CHECK OPTION;

SELECT * FROM VW_EMP_SAL;

UPDATE VW_EMP_SAL
SET SALARY = 2000000
WHERE EMP_ID = '204';
-- 서브쿼리에 작성한 WHERE절에 위배됨

-- *WITH READ ONLY
CREATE OR REPLACE VIEW VW_EMP_SAL AS
    SELECT EMP_ID, EMP_NAME, SALARY
    FROM EMPLOYEE
    WHERE SALARY >= 3000000
WITH READ ONLY;

DELETE FROM VW_EMP_SAL
WHERE EMP_ID = '200';























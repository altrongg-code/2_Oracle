/*
    서브 쿼리
*/
-- 노옹철 직원과 같은부서에 속한 직원 정보를 조회


SELECT DEPT_CODE 
FROM EMPLOYEE
WHERE EMP_NAME = '노옹철';

SELECT *
FROM EMPLOYEE
WHERE DEPT_CODE = (SELECT DEPT_CODE 
                    FROM EMPLOYEE
                    WHERE EMP_NAME = '노옹철')
    AND EMP_NAME != '노옹철';
    
    
    
-- 전체 직원의 평균 급여보다 더 많은 급여를 받는 직원 정보를 조회
SELECT AVG(SALARY)
FROM EMPLOYEE;

SELECT *
FROM EMPLOYEE
WHERE SALARY > (SELECT AVG(SALARY)
                FROM EMPLOYEE)
                ;

/*
    서브 쿼리의 종류
        : 서브쿼리를 수행한 결과의 "행"과 "열"의 수에 따라 분류
        
    - 단일행 서브쿼리 : 수행 결과가 1개일 때
    - 다중행 서브쿼리 : 수행 결과가 여러 행일 때
    - 다중열 서브쿼리 : 수행 결과가 한 행이고 여러개의 컬럼일 때
    - 다중행 다중열 서브쿼리 : 수행 결과가 여러 행이고, 여러 컬럼일 때
        
*/
SELECT MIN(SALARY) 
FROM EMPLOYEE;


SELECT EMP_NAME, SALARY, HIRE_DATE
FROM EMPLOYEE
WHERE SALARY = (SELECT MIN(SALARY) FROM EMPLOYEE);

-- 노옹철 직원보다 급여를 더 많이 받는 직원 이름, 부서코드, 급여
SELECT EMP_NAME, DEPT_CODE, SALARY
FROM EMPLOYEE
WHERE SALARY > (SELECT SALARY FROM EMPLOYEE WHERE EMP_NAME = '노옹철');

-- 부서코드가 아닌 부서명
SELECT EMP_NAME, DEPT_TITLE, SALARY
FROM EMPLOYEE, DEPARTMENT
WHERE SALARY > (SELECT SALARY FROM EMPLOYEE WHERE EMP_NAME = '노옹철')
    AND DEPT_CODE = DEPT_ID;

/*
SELECT  EMP_NAME, SALARY, RANK () OVER (ORDER BY SALARY DESC) RANK_SAL
FROM EMPLOYEE;

SELECT ROWNUM, EMP_NAME, SALARY
FROM (SELECT * FROM EMPLOYEE ORDER BY SALARY DESC)
WHERE ROWNUM <= 5;
*/

-- 부서 별 총 급여 기준으로 가장 큰 부서의 부서코드, 총 급여 조회

SELECT SUM(SALARY), DEPT_CODE
FROM EMPLOYEE
GROUP BY DEPT_CODE
HAVING SUM(SALARY) = (SELECT MAX(SUM(SALARY))
                    FROM employee
                    GROUP BY DEPT_CODE);

SELECT SUM(SALARY), DEPT_CODE
FROM EMPLOYEE
GROUP BY DEPT_CODE
HAVING SUM(SALARY) >= ALL(SELECT (SUM(SALARY))
                    FROM employee
                    GROUP BY DEPT_CODE);

-- 전지연 직원과 같은 부서인 직원들의 직원 번호, 직원이름, 연락처, 입사일, 부서명 조회
-- 조회 결과에서 전지연 사원 제외

SELECT EMP_ID, EMP_NAME, PHONE, HIRE_DATE, DEPT_TITLE
FROM EMPLOYEE E
    JOIN DEPARTMENT D ON DEPT_CODE = DEPT_ID
WHERE DEPT_CODE = (SELECT DEPT_CODE FROM EMPLOYEE WHERE EMP_NAME = '전지연')
    AND EMP_NAME != '전지연';


---------------------------------------------------------------------------

/*
    다중행 서브쿼리 : 서브쿼리의 결과가 여러 행인 경우
*/
-- 윤은해 또는 유재식과 같은 직급코드인 직원의 사번, 이름, 직급코드, 월급 조회
SELECT EMP_ID, EMP_NAME, JOB_CODE, SALARY
FROM EMPLOYEE
WHERE JOB_CODE IN (
    SELECT JOB_CODE 
    FROM EMPLOYEE 
    WHERE EMP_NAME IN ('유재식','윤은해')
    )
    AND EMP_NAME NOT IN ('유재식','윤은해');

-- 대리 직급인 직원들 중 과장 직급인 직원의 최소 급여보다 많이 받는 직원 조회
SELECT EMP_ID, EMP_NAME, SALARY, JOB_NAME
FROM EMPLOYEE
    JOIN JOB USING (JOB_CODE)
WHERE JOB_NAME = '대리'
    AND SALARY > (SELECT MIN(SALARY)
                    FROM EMPLOYEE
                        JOIN JOB USING (JOB_CODE)
                    WHERE JOB_NAME = '과장')
;

SELECT EMP_ID, EMP_NAME, SALARY, JOB_NAME
FROM EMPLOYEE
    JOIN JOB USING (JOB_CODE)
WHERE JOB_NAME = '대리'
    AND SALARY > ANY(SELECT SALARY
                    FROM EMPLOYEE
                        JOIN JOB USING (JOB_CODE)
                    WHERE JOB_NAME = '과장')
;

/*
    다중열 서브쿼리 : 서브쿼리의 결과가 한 행이고, 여러 개의 컬럼인 경우
    
    (컬럼1, 컬럼2, ...)
*/

-- 하이유 직원과 같은 부서, 같은 직급에 해당하는 직원 정보 조회
-- 이름 부서코드, 직급코드, 급여

SELECT EMP_NAME, DEPT_CODE, JOB_CODE, SALARY
FROM employee
WHERE (DEPT_CODE, JOB_CODE) = (SELECT DEPT_CODE, JOB_CODE
                                FROM EMPLOYEE
                                WHERE EMP_NAME = '하이유')
    AND EMP_NAME != '하이유'
;                                

-- 박나라 직원과 같은 직급이고, 같은 사수를 가지고 있는 직원의 정보조회( 이름, 직급코드, 사수번호)
SELECT EMP_NAME, JOB_CODE, MANAGER_ID
FROM EMPLOYEE
WHERE (JOB_CODE, MANAGER_ID) = (SELECT JOB_CODE, MANAGER_ID 
                                FROM EMPLOYEE 
                                WHERE EMP_NAME = '박나라')
    AND EMP_NAME != '박나라'
;                                

/*
    다중행 다중열 서브쿼리
*/

-- 각 직급별 최소 급여를 받는 직원 정보 조회
SELECT JOB_CODE, MIN(SALARY)
FROM EMPLOYEE
GROUP BY JOB_CODE;

SELECT EMP_NAME, JOB_CODE, SALARY
FROM EMPLOYEE
WHERE (JOB_CODE,SALARY) IN (SELECT JOB_CODE, MIN(SALARY)
                            FROM EMPLOYEE
                            GROUP BY JOB_CODE)
;

-- 직급별 최고급여를 받는 직원 정보 조회
SELECT EMP_NAME, JOB_CODE, SALARY
FROM EMPLOYEE
WHERE (JOB_CODE,SALARY) IN (SELECT JOB_CODE, MAX(SALARY)
                            FROM EMPLOYEE
                            GROUP BY JOB_CODE)
;


/*
    인라인 뷰 : 서브쿼리 결과물을 새로운 테이블 처럼 활용
                FROM절에 넣음
*/

-- 직원들의 직원번호, 이름, 보너스포함 연봉, 부서코드 조회
-- 보너스 포함 연봉이 3000만원 이상인 직원들만 조회
-- 보너스 포함 연봉 내림차순 정렬

SELECT EMP_ID, EMP_NAME, (SALARY+SALARY*NVL(BONUS,0))*12 연봉, DEPT_CODE
FROM EMPLOYEE
WHERE (SALARY+SALARY*NVL(BONUS,0))*12 >= 30000000
ORDER BY 3 DESC;


SELECT *
FROM (SELECT EMP_ID, EMP_NAME, (SALARY+SALARY*NVL(BONUS,0))*12 연봉, DEPT_CODE
        FROM EMPLOYEE ORDER BY 3 DESC)
WHERE 연봉 >= 30000000;



-- * TOP-N 분석 :
-- 상위 N개 조회
-- ROWNUM : 조회된 행에 대해 순서대로 1부터 순번을 부여해주는 가상의 컬럼

SELECT ROWNUM, EMP_ID, EMP_NAME, 연봉, DEPT_CODE
FROM (SELECT EMP_ID, EMP_NAME, (SALARY+SALARY*NVL(BONUS,0))*12 연봉, DEPT_CODE
        FROM EMPLOYEE
        WHERE (SALARY+SALARY*NVL(BONUS,0))*12 >= 30000000
        ORDER BY 3 DESC)
WHERE ROWNUM <= 5;



-- 가장 최근 입사한 5명 직원번호 이름 입사일
SELECT EMP_ID, EMP_NAME, HIRE_DATE
FROM (SELECT * 
        FROM EMPLOYEE
        ORDER BY HIRE_DATE DESC)
WHERE ROWNUM<=5;

/*
    순서를 매기는 함수
    - RANK () OVER (ORDER BY)       :
    - DENSE_RANK () OVER (ORDER BY) :
    SELECT 절에서 사용 가능
*/
-- 급여 높은 순서대로 순위를 매겨서 조회
SELECT EMP_NAME, SALARY, RANK () OVER (ORDER BY SALARY DESC) "RANK"
FROM EMPLOYEE;

SELECT EMP_NAME, SALARY, DENSE_RANK () OVER (ORDER BY SALARY DESC) "RANK"
FROM EMPLOYEE;


SELECT *
FROM(   SELECT EMP_NAME, SALARY, RANK () OVER (ORDER BY SALARY DESC) "RANK"
        FROM EMPLOYEE)
WHERE "RANK" <= 5;



-- [1] ROWNUM 활용 급여가 가장 높은 5명을 조회, 제대로 조회가 되지 않았다.
SELECT ROWNUM, EMP_NAME, SALARY
FROM EMPLOYEE
WHERE ROWNUM <= 5
ORDER BY SALARY DESC;

SELECT ROWNUM,EMP_NAME, SALARY 
FROM (  SELECT *
        FROM EMPLOYEE
        ORDER BY SALARY DESC)
WHERE ROWNUM <= 5;

--ORDER BY 가 가장 늦게 실행되어서 급여가 가장 높은 5명이 조회된게 아니라 그냥 위에서 5명만 짤림

-- [2] 부서별 평균급여가 270 만원을 초과하는 부서에 해당하는 부서코드, 
--        부서별 총 급여합, 부서별 평균급여, 부서별 직원수를 조회하려 했는데 안됨

SELECT DEPT_CODE, SUM(SALARY), FLOOR(AVG(SALARY)), COUNT(*)
FROM EMPLOYEE
WHERE SALARY > 2700000
GROUP BY DEPT_CODE
ORDER BY DEPT_CODE;


SELECT DEPT_CODE, SUM(SALARY), FLOOR(AVG(SALARY)), COUNT(*)
FROM EMPLOYEE
GROUP BY DEPT_CODE
HAVING FLOOR(AVG(SALARY)) > 2700000
ORDER BY DEPT_CODE;






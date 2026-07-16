/*
 SELECT : 데이터를 조회(추출)
 
 SELECT 조회하고자 하는 정보(컬럼)
 FROM 테이블명 ;
*/

-- EMPLOYEE : 직원 테이블

SELECT *
FROM EMPLOYEE;

SELECT * FROM job;

select * from department;
select * from tab;
select * from location;
select * from national;
desc employee;

select emp_name 이름, emp_no 주민번호, phone 전화번호
from employee;

desc employee;
-- 이름 이메일 연락처 입사일 급여정보
select emp_name 이름, email 이메일, phone 연락처, hire_date 입사일, salary 급여
from employee;
desc employee;

select * from tab;

desc employee;
select emp_name 이름, salary from employee;


select emp_name 이름, salary*12 연봉 from employee;

-- 이름 급여 보너스 연봉, 보너스포함 연봉
desc employee;
select emp_name, salary, bonus, salary*12 연봉, 
to_char((salary*(1+nvl(bonus,0))*12),'999,999,999') 보너스_포함_연봉
from employee;

select sysdate from dual;

desc employee;

SELECT EMP_NAME, HIRE_DATE, TRUNC(SYSDATE - HIRE_DATE+1) 근무일수
FROM EMPLOYEE;

SELECT EMP_NAME, SALARY||'원' 급여 FROM EMPLOYEE;

SELECT EMP_ID||'번 '||EMP_NAME||'님의 급여 정보는'||SALARY||'원 입니다' 설명
FROM EMPLOYEE;

SELECT EMP_NAME||'님의 급여 정보는 '||TO_CHAR(SALARY,'999,999,999')||'원 입니다' 급여
FROM EMPLOYEE;

DESC EMPLOYEE;

SELECT DISTINCT JOB_CODE , DEPT_CODE FROM EMPLOYEE;

SELECT DEPT_CODE, JOB_CODE FROM EMPLOYEE;

DESC EMPLOYEE;

SELECT EMP_NAME, SALARY, DEPT_CODE FROM EMPLOYEE
WHERE DEPT_CODE != 'D1';

SELECT EMP_NAME, SALARY, BONUS FROM EMPLOYEE
WHERE BONUS IS NOT NULL
ORDER BY SALARY DESC; 

SELECT EMP_NAME, DEPT_CODE, SALARY
FROM EMPLOYEE
WHERE SALARY >= 4000000;

--1
SELECT EMP_NAME, DEPT_CODE, SALARY, SALARY*12 연봉
FROM EMPLOYEE
WHERE SALARY*12>= 30000000;

--1
SELECT EMP_NAME 이름, SALARY 급여, HIRE_DATE 입사일, SALARY*12 연봉
FROM EMPLOYEE
WHERE SALARY >= 3000000;

--2
SELECT EMP_NAME 이름, SALARY 급여, SALARY*12 연봉, DEPT_CODE 부서코드
FROM EMPLOYEE
WHERE SALARY*12 >= 50000000;

--3
SELECT EMP_ID 직원번호, EMP_NAME 직원명, JOB_CODE 직급코드, ENT_YN 퇴사여부
FROM EMPLOYEE
WHERE JOB_CODE != 'J3';

--4
SELECT EMP_ID 직원번호, EMP_NAME 이름, SALARY 급여
FROM EMPLOYEE
WHERE (SALARY BETWEEN 3500000 AND 6000000);

DESC EMPLOYEE;

SELECT EMP_ID 직원번호, EMP_NAME 이름, SALARY 급여
FROM EMPLOYEE
WHERE NOT(SALARY BETWEEN 3500000 AND 6000000)
ORDER BY SALARY DESC;

-- 부서코드가 D6 이거나 D8이거나 D5인 직원 정보 조회
SELECT EMP_NAME 직원명, DEPT_CODE 부서코드, SALARY 급여
FROM EMPLOYEE
WHERE DEPT_CODE IN ('D6', 'D8', 'D5');

SELECT EMP_NAME 직원명, DEPT_CODE 부서코드, SALARY 급여
FROM EMPLOYEE
WHERE EMP_NAME LIKE '전%';

SELECT EMP_NAME 직원명, PHONE 연락처, SALARY 급여
FROM EMPLOYEE
WHERE EMP_NAME LIKE '%하%';

--이메일에서 4번째 자리가 _인 사람
SELECT * FROM EMPLOYEE
WHERE EMAIL LIKE '___#_%' ESCAPE '#';

DESC EMPLOYEE;

SELECT EMP_ID, EMP_NAME, MANAGER_ID
FROM EMPLOYEE
WHERE MANAGER_ID IS NULL;

SELECT EMP_ID, EMP_NAME, DEPT_CODE, BONUS
FROM EMPLOYEE
WHERE DEPT_CODE IS NULL AND BONUS IS NOT NULL;

SELECT * FROM EMPLOYEE
WHERE JOB_CODE IN ('J7', 'J2') AND SALARY >= 2000000;

SELECT EMP_NAME, SALARY*12 FROM EMPLOYEE
ORDER BY 2 DESC;

SELECT * FROM EMPLOYEE
ORDER BY BONUS DESC NULLS LAST;

SELECT EMP_NAME, SALARY, BONUS FROM EMPLOYEE
ORDER BY BONUS DESC , SALARY DESC;
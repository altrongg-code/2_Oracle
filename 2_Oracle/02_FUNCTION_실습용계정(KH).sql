/*
    * 함수 : 전달된 값을 실행한 결과를 반환
    
    - 단일 행 함수 : N개의 값을 읽어서 N개의 결과값으로 반환
        => 행마다 함수의 실행한 결과를 반환
    - 그룹 함수 : N개의 값을 읽어서 1개의 결과값으로 반환
        => 그룹을 지어 그룹 별로 함수의 결과를 반환
        
        =============== 단일 행 함수 ==================
        *문자 타입의 데이터 처리 함수 *
        - 문자 타입 : CHAR, VARCHAR2
        
        * LENGTH(값) : 값의 길이를 반환(글자수)
        * LENGTHB(값) : 값의 바이트수를 반환
        => 영문자, 숫자, 특수문자 글자당 1BYTE, 한글은 3BYTE
*/

SELECT LENGTH('ORACLE'), LENGTHB('ORACLE'), 
LENGTH('오라클'), LENGTHB('오라클') FROM DUAL;

--직원명, 직원명(글자수), 직원명(바이트수)
-- 이메일 이하동문

SELECT EMP_NAME, LENGTH(EMP_NAME) 직원명_글자수, LENGTHB(EMP_NAME) 직원명_바이트수, 
        EMAIL, LENGTH(EMAIL) 이메일_글자수, LENGTHB(EMAIL) 이메일_바이트수
FROM EMPLOYEE;

/*
    * instr : 문자열로부터 특정 문자의 시작 위치를 반환
    
    instr(문자열, '특정문자', 찾을 위치의 시작값, 순번)
*/

SELECT instr('AABAACAABBAA', 'B') from dual; 
SELECT instr('AABAACAABBAA', 'B', 1) from dual; 
SELECT instr('AABAACAABBAA', 'B', -1) from dual; 
SELECT instr('AABAACAABBAA', 'B', 1, 2) from dual; 
-- 직원 정보 중 이메일의 _의 첫번째 위치, @의 첫번째 위치

select email, instr(email, '_'), instr(email, '@')
from employee;

/*
    * SUBSTR : 문자열에서 특정 문자열을 추출해서 반환=> 결과는 문자타입
    SUBSTR(문자열, 시작위치, 길이)
*/

SELECT substr('ORACLE SQL DEVELOPER', 8, 3) FROM DUAL;

SELECT substr('ORACLE SQL DEVELOPER', -3) FROM DUAL;

SELECT EMP_NAME, EMP_NO
FROM EMPLOYEE;

SELECT EMP_NAME, EMP_NO
FROM EMPLOYEE
WHERE SUBSTR(EMP_NO, 8, 1) IN ('1', '3')
ORDER BY EMP_NAME;

SELECT EMP_NAME, EMP_NO
FROM EMPLOYEE
WHERE SUBSTR(EMP_NO, 8, 1) IN ('2','4');

SELECT EMAIL, SUBSTR(EMAIL,1,INSTR(EMAIL,'@')-1) 아이디
FROM EMPLOYEE;

/*
    LPAD / RPAD : 문자열을 조회할때 통일감 있게 조회하고자 할때 사용
                  문자열에 덧붙이고자 하는 문자를 왼쪽 또는 오른쪽에 붙여서 최종길이만큼 문자열을 반환
                  결과는 문자타입
                  
        LPAD(문자열, 최종길이[, 덧붙일문자]) => 왼쪽에 덧붙일 문자를 채움
        RPAD(문자열, 최종길이[, 덧붙일문자]) => 오른쪽에 덧붙일 문자를 채움
*/

SELECT EMP_NAME, LPAD(EMP_NAME,20) 이름
FROM EMPLOYEE;

-- 주민번호 뒷자리를 숨겨서 조회
SELECT RPAD('050706-3', 14, '*')
FROM DUAL;

SELECT EMP_NAME, RPAD(SUBSTR(EMP_NO,1,8),14,'*' ) 주민번호
FROM EMPLOYEE;

/*
    * LTRIM / RTRIM : 문자열에서 특정 문자를 제거한 후 나머지를 반환
                        결과는 문자타입
    
    LTRIM(문자열 [, 제거 하고자 하는 문자들]) => 왼쪽에서 제거
    RTRIM(문자열 [, 제거 하고자 하는 문자들]) => 오른쪽에서 제거
*/

SELECT LTRIM('         H  I')
FROM DUAL;

SELECT RTRIM('         H  I    ')
FROM DUAL;

SELECT LTRIM('123123H123','123')
FROM DUAL;

SELECT LTRIM('123123H123','321')
FROM DUAL;

SELECT RTRIM('123123H123','321')
FROM DUAL;

/*
    *TRIM : 문자열 앞/뒤/양쪽에 있는 지정한 문자들을 제거한 후 반환
    TRIM ( [LEADING 또는 TRAILING 또는 BOTH] [제거할 문자 FROM] 문자열 )
    
*/

SELECT TRIM('         H  I    ')
FROM DUAL;

SELECT TRIM('L' FROM'LLLLLHLLLLL') FROM DUAL;

SELECT TRIM(LEADING 'L' FROM'LLLLLHLLLLL') FROM DUAL;

SELECT TRIM(TRAILING 'L' FROM'LLLLLHLLLLL') FROM DUAL;


/*
    * LOWER/ UPPER/ INICAP
    
    INICAP : 공백을 기준으로 첫 글자마다 대문자로 변경해서 반환
*/

-- No pain no Gain

SELECT LOWER('No pain no Gain') FROM DUAL;
SELECT UPPER('No pain no Gain') FROM DUAL;
SELECT INITCAP('NO paIn no Gain') FROM DUAL;

/*
    * CONCAT : 문자열 두개를 하나의 문자열로 합쳐서 반환
    CONCAT(문자열1, 문자열2)
*/

SELECT 'KH'||' D 강의장'
FROM DUAL;

SELECT CONCAT('KH',' D 강의장') FROM DUAL;

SELECT CONCAT(CONCAT(EMP_ID,EMP_NAME),'님') FROM EMPLOYEE;

/*
    * REPLACE : 문자열에서 특정 부분을 다른 값으로 교체
    
    REPLACE(문자열, 특정 부분, 교체할 값)
*/
SELECT REPLACE('서울시 강남구 역삼동' ,'역삼동' ,'삼성동' ) FROM DUAL;

SELECT REPLACE(email ,'@kh.or.kr' ,'@gamil.com' ) FROM employee;


/*
    ABS 절대값 반환

*/

SELECT ABS(-10.13) FROM DUAL;

/*
    MOD (숫자1, 숫자2) 1 나머지 2
*/

SELECT MOD(10.9,3) FROM DUAL;

/*
    ROUND 반올림
    ROUND(숫자[,위치])
*/

SELECT ROUND(123.456,2) FROM DUAL;
SELECT ROUND(123.456,-2) FROM DUAL;

/*
    CEIL : 올림처리
    FLOOR : 내림처리
    
*/
SELECT TRUNC(123.456) FROM DUAL;

SELECT TRUNC(123.456,1) FROM DUAL;
SELECT TRUNC(123.456,-1) FROM DUAL;

/*
    날짜 함수
*/

SELECT SYSDATE FROM DUAL;

/*
    *MONTHS_BETWEEN 두 날짜의 개월차이 반환 1- 2
*/
SELECT EMP_NAME, HIRE_DATE,TRUNC(MONTHS_BETWEEN(SYSDATE, HIRE_DATE))+1 "근속 개월 수"
FROM EMPLOYEE;

select trunc(months_between(sysdate,'26/06/11'))+1
from dual;

select trunc(months_between('26/12/16',sysdate))
from dual;


/*
    add_months : 특정 날짜에 n개월 수를 더해서 반환
*/

select add_months(sysdate,3)
from dual;

-- 직원들의 수습 종료일

select emp_name, add_months(hire_date,3) 수습종료일
from employee;

/*
    next_day : 특정 날짜 이후로 지정한 요일의 가장 가까운 날짜
*/

select next_day(sysdate,1) from dual; -- 다음 일요일 정보
select next_day(sysdate,6) from dual; -- 다음 금요일 정보
select next_day(sysdate,'금') from dual; -- 다음 금요일 정보
select next_day(sysdate,'금요일') from dual; -- 다음 금요일 정보

alter session set nls_language = american;
select next_day(sysdate,'friday') from dual; -- 다음 금요일 정보

alter session set nls_language = korean;

/*
    * last_day : 해당 월의 마지막 날짜
*/

select last_day(sysdate) from dual;

-- 이름, 입사일, 입사한 달의 마지막 날짜, 입사한 달의 근무일수

select emp_name, hire_date, last_day(hire_date), last_day(hire_date) - hire_date+1
from employee;

/*
    * extract : 특정 날짜로 부터 연도 월 일 값을 추출해서 반환
    extract(year from 날짜)
    extract(month from 날짜)
    extract(day from 날짜)
*/

select extract(year from sysdate) from dual;
select extract(month from sysdate) from dual;
select extract(day from sysdate) from dual;

select emp_name, extract(year from hire_date) 입사년도, extract(month from hire_date) 입사월
, extract(day from hire_date) 입사일
from employee
order by 2,3,4;

/*
    =======================================================================
    형변환함수
*/

/*
    * to_char()
*/ 

select 1234 숫자타입, to_char(1234)
from dual;

select to_char(1234), to_char(1234,'L999999') from dual;
-- L 붙일시 화폐단위 표시

select emp_name, salary, to_char(salary*12, 'L99,999,999') 연봉 from employee;

/*
    *날짜 -> 문자
*/

select sysdate, to_char(sysdate) from dual;

/*
    * YYYY : 연도 4글자
    YY 연도 두글자
    * MM 월
    * DD 일
    * HH 시 ,HH24
    * mi 분 
    * SS 초
*/

select to_char(sysdate, 'yyyy-mm-dd hh24:mi:ss') from dual;

/*
    day : 요일 정보 (x요일)
    dy : 요일 정보 (x)
*/

select to_char(sysdate, 'yyyy-mm-dd day dy') from dual;

/*
    month, mon : 월 정보
*/
select to_char(sysdate, 'month mon') from dual;



select emp_name, to_char(hire_date, 'yyyy"년" mm"월" dd"일"') 입사일 from employee;

/*
    *to_number : 문자 타입의 데이터를 숫자 타입으로 변환
    
    to_number(데이터[,포맷])
    포맷을 지정하는 경우는 기호가 포함되거나, 화폐단위가 포함된 경우
*/

select to_number('0123456789') from dual;

select '10000'+'500' from dual;

select to_number('10,000','99,999')+'500' from dual;

/*
    to_date()
    
    to_date(데이터[,포맷])
*/

select to_date(20260706) from dual;

select to_date(260706) from dual;

select to_date(960706) from dual;

select to_date('060706') from dual;

select to_date('260706 143940', 'yymmdd hh24miss') from dual;

select to_date(960706,'yymmdd') from dual; -- 2096
select to_date(960706,'rrmmdd') from dual; -- 1996


-- ----------------------------------------------------------------------
/*
    NULL 처리 함수
*/

select emp_name, nvl(bonus,0) from employee;

select emp_name, salary, (salary+(salary*nvl(bonus,0)))*12 보너스포함연봉 from employee;

/*
    NVL2 : 해당 컬럼이 NULL일 경우 표시할 값을 지정하고,
            해당 컬럼이 NULL아 아닐경우 표시할 값도 지정할 수 있는 함수
    NVL2(컬럼명, NULL이 아닐경우 대체값, NULL일 경우 대체값)
*/

-- 직원 정보 조회(이름, 보너스, 보너스 유무)
SELECT EMP_NAME, BONUS, NVL2(BONUS,'O', 'X') FROM EMPLOYEE;


/*
    CASE
        WHEN 조건식1 TEHN 결과값
        ~
        ~
        ~
        ELSE ~~
    END    
*/

SELECT EMP_NAME, SALARY, 
    CASE
        WHEN SALARY >= 5000000 THEN '고급'
        WHEN SALARY >= 3500000 THEN '중급'
        ELSE '초급'
    END 월급등급
FROM EMPLOYEE;

SELECT * FROM TAB;
DESC SAL_GRADE
SELECT * FROM SAL_GRADE;

SELECT EMP_NAME, TO_CHAR(SALARY,'99,999,999'), SAL_LEVEL
FROM EMPLOYEE E, SAL_GRADE G
WHERE SALARY BETWEEN MIN_SAL AND MAX_SAL
ORDER BY SALARY DESC;


SELECT SUM(SALARY)
FROM EMPLOYEE
WHERE SUBSTR(EMP_NO ,8,1) IN '1';

SELECT SUM(SALARY)
FROM EMPLOYEE
WHERE SUBSTR(EMP_NO ,8,1) IN '2';

/*
    COUNT : 행의 개수를 반환 (단, 조건이 있을경우 해당 조건에 맞는 행의 개수를 반환)
    
    COUNT(*) : 모든 행 개수
    COUNT(컬럼) : NULL이 아닌 것만 세서 개수 반환
    COUNT(DISTINCT 컬럼) : 해당 컬럼 값의 중복을 제거 후 개수 반환

*/

SELECT COUNT(*) FROM EMPLOYEE;

SELECT COUNT(*)
FROM EMPLOYEE
WHERE SUBSTR(EMP_NO,8,1) = '1';

SELECT COUNT(BONUS)
FROM EMPLOYEE;

DESC EMPLOYEE

SELECT DEPT_CODE, ROUND(AVG(SALARY)) FROM EMPLOYEE
WHERE DEPT_CODE IS NOT NULL
GROUP BY DEPT_CODE;

SELECT EMP_NAME, SALARY FROM EMPLOYEE;

SELECT EMP_ID, EMP_NAME, DEPT_CODE, SALARY FROM EMPLOYEE WHERE DEPT_CODE = 'D5'
UNION
SELECT EMP_ID, EMP_NAME, DEPT_CODE, SALARY FROM EMPLOYEE WHERE SALARY > 3000000;


SELECT EMP_ID, EMP_NAME, DEPT_CODE, SALARY FROM EMPLOYEE WHERE DEPT_CODE = 'D5'
UNION ALL
SELECT EMP_ID, EMP_NAME, DEPT_CODE, SALARY FROM EMPLOYEE WHERE SALARY > 3000000;


SELECT DEPT_CODE, JOB_CODE, SUM(SALARY)
FROM EMPLOYEE
GROUP BY CUBE(DEPT_CODE, JOB_CODE)
ORDER BY 1;

SELECT 6440000+1380000 FROM DUAL;























































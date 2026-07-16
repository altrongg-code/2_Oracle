-- ** KH_연습문제 **
-- 1. EMPLOYEE테이블에서 사원 명과 직원의 주민번호를 이용하여 생년, 생월, 생일 조회
select emp_name, substr(emp_no,1,2)||'년' 생년, substr(emp_no,3,2)||'월' 생월, substr(emp_no,5,2)||'일' 생일 
from employee;

-- 2. EMPLOYEE테이블에서 사원명, 주민번호 조회 (단, 주민번호는 생년월일만 보이게 하고, '-'다음 값은 '*'로 바꾸기)
select emp_name, rpad(substr(emp_no,1,7), 14, '*')
from employee;


-- 3. EMPLOYEE테이블에서 사원명, 입사일-오늘, 오늘-입사일 조회
--     (단, 각 별칭은 근무일수1, 근무일수2가 되도록 하고 모두 정수(내림), 양수가 되도록 처리)
select emp_name, abs(trunc(hire_date - sysdate)), abs(trunc((sysdate) - hire_date))
from employee;

-- 4. EMPLOYEE테이블에서 사번이 홀수인 직원들의 정보 모두 조회
select * from employee
where mod(emp_id,2) = 1;

-- 5. EMPLOYEE테이블에서 근무 년수가 20년 이상인 직원 정보 조회
select * from employee
where months_between(sysdate, hire_date)/12 >= 20;


-- 6. EMPLOYEE 테이블에서 사원명, 급여 조회 (단, 급여는 '\9,000,000' 형식으로 표시)
select emp_name, to_char(salary,'L9,999,999')
from employee;


-- 7. EMPLOYEE테이블에서 직원 명, 부서코드, 생년월일, 나이(만) 조회
--     (단, 생년월일은 주민번호에서 추출해서 00년 00월 00일로 출력되게 하며 
--          나이는 주민번호에서 출력해서 날짜데이터로 변환한 다음 계산)
select emp_name, dept_code, substr(emp_no,1,2)||'년'||substr(emp_no,3,2)||'월'||substr(emp_no,5,2)||'일' 생년월일
        ,trunc(months_between(sysdate ,to_date(substr(emp_no,1,2),'RR'))/12) 나이
from employee;

SELECT EMP_NAME, DEPT_CODE, substr(emp_no,1,2)||'년'||substr(emp_no,3,2)||'월'||substr(emp_no,5,2)||'일' 생년월일,
        EXTRACT(YEAR FROM SYSDATE) - EXTRACT(YEAR FROM TO_DATE(substr(emp_no,1,2),'RR')) 나이
FROM EMPLOYEE;

-- 8. EMPLOYEE테이블에서 부서코드가 D5, D6, D9인 사원만 조회하되 D5면 총무부, D6면 기획부, D9면 영업부로 처리
--    (단, 부서코드 오름차순으로 정렬)
select emp_name,dept_code,decode(dept_code, 'D5', '총무부', 'D6', '기획부', 'D9', '영업부')
from employee
where dept_code in('D5','D6','D9')
ORDER BY DEPT_CODE;

-- 9. EMPLOYEE테이블에서 사번이 201번인 사원명, 주민번호 앞자리, 주민번호 뒷자리, 
--     주민번호 앞자리와 뒷자리의 합 조회
select emp_name, emp_id, substr(emp_no,1,6), substr(emp_no,8,7), 
        to_number(substr(emp_no,1,6))+ to_number(substr(emp_no,8,7)) 앞뒤합
from employee
where emp_id = '201';

select emp_name, emp_id, substr(emp_no,1,6), substr(emp_no,8,7), 
        substr(emp_no,1,6)+ substr(emp_no,8,7) 앞뒤합
from employee
where emp_id = '201';


-- 10. EMPLOYEE테이블에서 부서코드가 D5인 직원의 보너스 포함 연봉 합 조회
select sum( salary*(1+nvl(bonus,0)) *12 ) 보너스_포함_연봉합
from employee
where dept_code = 'D5';


-- 11. EMPLOYEE테이블에서 직원들의 입사일로부터 년도만 가지고 각 년도별 입사 인원수 조회
--      |  전체 직원 수 | 2001년 | 2002년 | 2003년 | 2004년  |

select count(*) 전체, 
        count(case when substr(hire_date,1,2)='01' then 1 end) "01년",
        count(case when substr(hire_date,1,2)='02' then 1 end) "02년",
        count(case when substr(hire_date,1,2)='03' then 1 end) "03년",
        count(case when substr(hire_date,1,2)='04' then 1 end) "04년"
from employee;
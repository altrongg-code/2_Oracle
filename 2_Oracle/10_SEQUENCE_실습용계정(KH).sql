/*
    * SEQUENCE 
    : 자동으로 번호를 발생시켜주는 객체
      정수를 순차적으로 일정한 값마다 증가시키면서 생성
*/

-------------------------------------------------------
/*
    시퀀스 생성
    
    CREATE SEQUENCE 시퀀스명
    [START WITH 시작번호]       기본값 : 1
    [INCREMENT BY 숫자]        기본값 : 1
    [MAXVALUE 숫자]            기본값 : NOMAXVALUE
    [MINVALUE 숫자]            기본값 : 1
    [CYCLE / NOCYCLE]         기본값 : NOCYCLE, 최대값 도달하면 최소값부터
    [NOCACHE / CACHE 숫자]     기본값 : CACHE 20
    
    [참고] 이름 규칙
        - 테이블   : TB_
        - 뷰      : VW_
        - 시퀀스   : SEQ_
        - 트리거   : TRG_
*/

CREATE SEQUENCE SEQ_TEST;

SELECT * FROM USER_SEQUENCES;

-- SEQ_EMPNO 시퀀스 생성
-- 시작번호 : 300, 증가값 : 5, 최대값 : 310, 순환 : x, NO CACHE

CREATE SEQUENCE SEQ_EMPNO
START WITH 300
INCREMENT BY 5
MAXVALUE 310
NOCACHE;

SELECT SEQ_EMPNO.CURRVAL FROM DUAL;

SELECT SEQ_EMPNO.NEXTVAL FROM DUAL;

SELECT SEQ_EMPNO.NEXTVAL FROM DUAL; -- 300
SELECT SEQ_EMPNO.CURRVAL FROM DUAL; -- 300
SELECT SEQ_EMPNO.NEXTVAL FROM DUAL; -- 305
SELECT SEQ_EMPNO.NEXTVAL FROM DUAL; --310

SELECT SEQ_EMPNO.NEXTVAL FROM DUAL; -- 오류 (최대값 이미 찍음)

----------------------------------------------
-- 시퀀스 수정
ALTER SEQUENCE SEQ_EMPNO
INCREMENT BY 10
MAXVALUE 400;

SELECT SEQ_EMPNO.CURRVAL FROM DUAL;
SELECT SEQ_EMPNO.NEXTVAL FROM DUAL;

DROP SEQUENCE SEQ_EMPNO;

CREATE SEQUENCE SEQ_ENO
START WITH 300
INCREMENT BY 1
NOCACHE;


INSERT INTO EMPLOYEE (EMP_ID, EMP_NAME, EMP_NO, JOB_CODE, HIRE_DATE)
    VALUES ( SEQ_ENO.NEXTVAL, '임수진', '060713-4000000', 'J6',SYSDATE);

INSERT INTO EMPLOYEE (EMP_ID, EMP_NAME, EMP_NO, JOB_CODE, HIRE_DATE)
    VALUES ( SEQ_ENO.NEXTVAL, '박수진', '050713-4000000', 'J6',SYSDATE);
    
SELECT * FROM EMPLOYEE;
ROLLBACK;

INSERT INTO EMPLOYEE (EMP_ID, EMP_NAME, EMP_NO, JOB_CODE, HIRE_DATE)
    VALUES ( SEQ_ENO.NEXTVAL, '조수진', '040713-4000000', 'J6',SYSDATE);

ROLLBACK;

























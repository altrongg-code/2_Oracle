/*
    DDL : DETA DEFINITION LANGUAGE : 데이터 정의어
    데이터베이스의 객체의 구조를 정의하거나 변경, 삭제하는 명령어
    데이터 값이 아닌 구조를 정의한다.
*/

/*
    테이블 생성 : 
    CREATE TABLE 테이블명 (
        컬럼명 데이타 타입 
        컬럼명 DEFAULT 기본값
        컬럼명 데이터타입 제약조건,
        컬럼명 데이터타입 기본값 제한조건
        ... 
        ...
        )
*/
-- 회원(MEMBER) : 회원번호(MEM_NO), 회원아이디(MEM_ID), 회원비밀번호(MEM_PWD), 회원이름(MEM_NAME)
--                 ,성별(GENDER), 연락처(PHONE), 이메일(EMAIL), 가입일시 ENROLLDATE)
                 
CREATE TABLE MEMBER(
    MEM_NO NUMBER,
    MEM_ID VARCHAR2(20),
    MEM_PWD VARCHAR2(20),
    MEM_NAME VARCHAR2(20),
    GENDER CHAR(3),
    PHONE CHAR(13),
    EMAIL VARCHAR2(40),
    ENROLLDATE DATE);
    
-- 컬럼에 주석 추가
-- : 테이블 구조와 각 컬럼이 무엇을 의미하는 지 설명 추가
-- COMMENT ON COLUMN 테이블명.컬럼명 IS '설명문구';


COMMENT ON COLUMN MEMBER.MEM_NO IS '회원 번호';
COMMENT ON COLUMN MEMBER.MEM_ID IS '회원 아이디';
COMMENT ON COLUMN MEMBER.MEM_PWD IS '회원 비밀번호';
COMMENT ON COLUMN MEMBER.MEM_NAME IS '회원 이름';

COMMENT ON COLUMN MEMBER.GENDER IS '성별';
COMMENT ON COLUMN MEMBER.PHONE IS '연락처';
COMMENT ON COLUMN MEMBER.EMAIL IS '이메일';
COMMENT ON COLUMN MEMBER.ENROLLDATE IS '가입 일시';

INSERT INTO MEMBER VALUES(1, 'sjlim', '1234', '임수진', '여', '010-1234-1234', 
                                'sjlim.iei.26@gmail.com',sysdate);
INSERT INTO MEMBER VALUES(2, 'iu123', '1234', '하이유', '여', NULL, 
                                NULL,sysdate);

SELECT * FROM MEMBER;

/*
    제약조건 : 테이블의 특정 컬럼에 부적절한 데이터가 들어오지 못하도록 설정하는 규칙
              데이터 무결성(정확성, 일관성, 신뢰성)을 보장하는 것이 목적
              
        설정 방식 종류
            [1] 컬럼 레벨 방식 : 컬럼 정의 바로 옆에 제약 조건을 기술하는 방식 (모든 제약조건 설정 가능)
            [2] 테이블 레벨 방식 : 모든 컬럼 정의를 마친 후, 하단에 별도로 기술하는 방식 (NOT NULL 제외)
*/

/*
    NOT NULL 제약조건
     : 해당 컬럼에 NULL 값이 저장될 수 없도록 제한
     : 필수적으로 입력되어야 하는 데이터(아이디, 비밀번호, 연락처 등)에 지정
     
     컬럼 레벨 방식으로만 지정 가능
*/

-- 회원(MEMBER_NOTNULL) : 회원번호, 회원아이디, 비밀번호, 이름

CREATE TABLE MEMBER_NOTNULL(
    MEM_NO NUMBER NOT NULL,
    MEM_ID VARCHAR2(20) NOT NULL,
    MEM_PWD VARCHAR2(20) NOT NULL,
    MEM_NAME VARCHAR2(20) NOT NULL,
    GENDER CHAR(3),
    PHONE CHAR(13),
    EMAIL VARCHAR2(40),
    ENROLLDATE DATE);


INSERT INTO MEMBER_NOTNULL VALUES(1, 'sjlim', '1234', '임수진', '여', '010-1234-1234', 
                                'sjlim.iei.26@gmail.com',sysdate);
INSERT INTO MEMBER_NOTNULL VALUES(NULL, 'iu123', '1234', '하이유', '여', NULL, 
                                NULL,sysdate);

SELECT * FROM MEMBER_NOTNULL;

/*
    UNIQUE 제약 조건 : 해당 컬럼에 중복된 데이터 값이 들어오는 것을 제한하는 제약 조건
                     고유해야 하는 데이터에 적용
                     
    보통 제약 조건명을 지정하여 설정 : 에러 발생 시 어떤 제약 조건을 위배했는지 명확하게 파악하기 위해
*/
-- 아이디에 유니크 제약 지정
DROP TABLE MEMBER_UNIQUE;


CREATE TABLE MEMBER_UNIQUE(
    MEM_NO NUMBER NOT NULL,
    MEM_ID VARCHAR2(20) NOT NULL,
    MEM_PWD VARCHAR2(20) NOT NULL,
    MEM_NAME VARCHAR2(20) NOT NULL,
    GENDER CHAR(3),
    PHONE CHAR(13),
    EMAIL VARCHAR2(40),
    ENROLLDATE DATE,
    
    CONSTRAINT UK_MEM_ID UNIQUE(MEM_ID)
);


INSERT INTO MEMBER_UNIQUE VALUES(1, 'sjlim', '1234', '임수진', '여', '010-1234-1234', 
                                'sjlim.iei.26@gmail.com',sysdate);
INSERT INTO MEMBER_UNIQUE VALUES(2, 'sjlim', '3333', '정수진', '여', '010-1234-1234', 
                                'sjlim.iei.26@gmail.com',sysdate);

SELECT * FROM MEMBER_UNIQUE;

-------------------------------------------------------------------------
/*
    CHECK 제약 조건 : 해당 컬럼에 저장될 수 있는 값의 범위나 특정 조건 식을 지정해주는 규칙
*/

-- 성별에 '남' 또는 '여' 값만 저장되도록 조건 지정

CREATE TABLE MEMBER_CHECK(
    MEM_NO NUMBER NOT NULL,
    MEM_ID VARCHAR2(20) NOT NULL,
    MEM_PWD VARCHAR2(20) NOT NULL,
    MEM_NAME VARCHAR2(20) NOT NULL,
    GENDER CHAR(3) CONSTRAINT CK_GENDER CHECK(GENDER IN ('남', '여')),
    PHONE CHAR(13),
    EMAIL VARCHAR2(40),
    ENROLLDATE DATE,
    
    CONSTRAINT UK2_MEM_ID UNIQUE(MEM_ID)
);
INSERT INTO MEMBER_CHECK VALUES(1, 'sjlim', '1234', '임수진', '여', '010-1234-1234', 
                                'sjlim.iei.26@gmail.com',sysdate);
                                
INSERT INTO MEMBER_CHECK VALUES(1, 'sjlim23', '1234', '임수진', NULL, '010-1234-1234', 
                                'sjlim.iei.26@gmail.com',sysdate);
                                
INSERT INTO MEMBER_CHECK VALUES(1, 'sjlim323', '1234', '임수진', '논', '010-1234-1234', 
                                'sjlim.iei.26@gmail.com',sysdate);                                 
                                
SELECT * FROM MEMBER_CHECK;

--------------------------------------------------------------
/*
    PRIMARY KEY 제약조건
    : 테이블내에서 각 행을 고유하게 식별하기 위해 사용하는 대표 컬럼
    NOT NULL + UNIQUE
    테이블당 오직 1개만 지정 가능
*/
-- MEMBER_PRI
CREATE TABLE MEMBER_PRI(
    MEM_NO NUMBER CONSTRAINT PK_MEM_NO PRIMARY KEY,
    MEM_ID VARCHAR2(20) NOT NULL,
    MEM_PWD VARCHAR2(20) NOT NULL,
    MEM_NAME VARCHAR2(20) NOT NULL,
    GENDER CHAR(3) CONSTRAINT CK2_GENDER CHECK(GENDER IN ('남', '여')),
    PHONE CHAR(13),
    EMAIL VARCHAR2(40),
    ENROLLDATE DATE,
    
    CONSTRAINT UK3_MEM_ID UNIQUE(MEM_ID)
);

INSERT INTO MEMBER_PRI VALUES(1, 'sjlim', '1234', '임수진', '여', '010-1234-1234', 
                                'sjlim.iei.26@gmail.com',sysdate);
                                
INSERT INTO MEMBER_PRI VALUES(1, 'sjlim231', '1234', '임수진', '여', '010-1234-1234', 
                                'sjlim.iei.26@gmail.com',sysdate);
INSERT INTO MEMBER_PRI VALUES(NULL, 'sjlim231', '1234', '임수진', '여', '010-1234-1234', 
                                'sjlim.iei.26@gmail.com',sysdate);                                

/*
    복합키 : 단일 컬럼 만으로는 기본 키 역할을 부여하기 애매할 때,
            두개 이상의 컬럼을 병합하여 하나의 기본키로 지정
        => 테이블 레벨 방식으로만 설정 가능
*/

CREATE TABLE MEMBER_PRI2(
    MEM_NO NUMBER NOT NULL,
    MEM_ID VARCHAR2(20) NOT NULL,
    MEM_PWD VARCHAR2(20) NOT NULL,
    MEM_NAME VARCHAR2(20) NOT NULL,
    GENDER CHAR(3) CHECK(GENDER IN ('남', '여')),
    PHONE CHAR(13),
    EMAIL VARCHAR2(40),
    ENROLLDATE DATE,
    
    UNIQUE(MEM_ID),
    CONSTRAINT PRI2_PK_IDPHONE PRIMARY KEY (MEM_ID, PHONE)
);

INSERT INTO MEMBER_PRI2 VALUES(1, 'sjlim231', '1234', '임수진', '여', '010-1234-1234', 
                                'sjlim.iei.26@gmail.com',sysdate);
                                
INSERT INTO MEMBER_PRI2 VALUES(1, 'sjlim2311331', '1234', '임수진', '여', '010-1234-1235', 
                                'sjlim.iei.26@gmail.com',sysdate);                           


/*
    FOREIGN KEY 제약 조건
    : 다른 테이블에 존재하는 데이터 범위에서만 값을 저장하고자 할 때 설정
    
    -부모 테이블 : 테이블 내 PK 또는 UNIQUE 컬럼만 자식에게 제공 가능
    -자식 테이블 : 외래키 제약조건을 가지고 부모 컬럼을 가리키는 역할
*/

-- 부모 테이블 : 회원등급 MEMBER_GRADE - 등급번호(GRADE_NO) 등급명(GRADE_NAME)

CREATE TABLE MEMBER_GRADE(
    GRADE_NO NUMBER CONSTRAINT PK_GRADE_NO PRIMARY KEY,
    GRADE_NAME VARCHAR2(40) NOT NULL

);

INSERT INTO MEMBER_GRADE VALUES (100, '일반회원');
INSERT INTO MEMBER_GRADE VALUES (200, 'VIP회원');
INSERT INTO MEMBER_GRADE VALUES (300, 'VVIP회원');

SELECT * FROM MEMBER_GRADE;

-- 자식 테이블 : 회원

CREATE TABLE MEMBER_FK (
    MEM_NO NUMBER PRIMARY KEY,
    MEM_ID VARCHAR2(40) NOT NULL UNIQUE,
    MEM_PWD VARCHAR2(20) NOT NULL,
    MEM_NAME VARCHAR2(20) NOT NULL,
    GENDER CHAR(3) CHECK (GENDER IN ('남','여')),
    ENROLLDATE DATE,
    GRADE_ID NUMBER REFERENCES MEMBER_GRADE(GRADE_NO) 
);

INSERT INTO MEMBER_FK VALUES (1,'ALTRONG','1234', '최재욱','남',SYSDATE,100);
INSERT INTO MEMBER_FK VALUES (2,'ALTRONG123','1234', '이재욱','남',SYSDATE,300);
INSERT INTO MEMBER_FK VALUES (3,'ALTRON4G','1234', '박재욱','남',SYSDATE,NULL);

INSERT INTO MEMBER_FK VALUES (4,'ALTR12ON4G','1234', '김재욱','남',SYSDATE,400);

SELECT * FROM MEMBER_FK;

-- 등급번호가 100번인 데이터 삭제
DELETE FROM MEMBER_GRADE WHERE GRADE_NO = 100;

-- > 자식 테이블 MEMBER_FK에서 100번이 입력되었으므로, 부모테이블에 삭제 불가 RESTRICTED 설정

DELETE FROM MEMBER_GRADE WHERE GRADE_NO = 200;
--> 자식 테이블에서 참조하고 있지 않은 데이터는 자유롭게 삭제가 가능
ROLLBACK; -- 변경 사항 취소

SELECT * FROM MEMBER_GRADE;
----------------------------------------------------------
/*
    * 삭제 옵션 : ON DELETE SET NULL
        - 부모 테이블에서 참조되고 있는 행이 삭제될 때, 
        자식 테이블의 외래키 값을 자동으로 NULL로 변경(데이터 삭제)
        - 자식 테이블의 데이터는 유지하고, 관계만 정리할 때 사용
*/
DROP TABLE MEMBER_FK;
CREATE TABLE MEMBER_FK (
    MEM_NO NUMBER PRIMARY KEY,
    MEM_ID VARCHAR2(40) NOT NULL UNIQUE,
    MEM_PWD VARCHAR2(20) NOT NULL,
    MEM_NAME VARCHAR2(20) NOT NULL,
    GENDER CHAR(3) CHECK (GENDER IN ('남','여')),
    ENROLLDATE DATE,
    GRADE_ID NUMBER REFERENCES MEMBER_GRADE(GRADE_NO) ON DELETE SET NULL
);

-- 데이터 추가
INSERT INTO MEMBER_FK VALUES (1, 'altrong', '1234', '최재욱', '남', sysdate, 100);
INSERT INTO MEMBER_FK VALUES (2, 'altrong123', '1234', '이재욱', '남', sysdate, 300);

SELECT * FROM MEMBER_FK;
SELECT * FROM MEMBER_GRADE;

-- 부모 테이블(MEMBER_GRADE)에서 참조되고 있는 값을 삭제(100)
DELETE FROM MEMBER_GRADE WHERE GRADE_NO = 100;
--> 삭제 성공. 자식테이블에서 참조중이던 값은 NULL로 변경
ROLLBACK;

/*
    * 삭제 옵션 : ON DELETE CASCADE
    - 부모 테이블에서 특정 행이 삭제될 때, 이를 참조하고 있는 자식 테이블의 행도 같이 삭제됨
*/

CREATE TABLE MEMBER_FK (
    MEM_NO NUMBER PRIMARY KEY,
    MEM_ID VARCHAR2(40) NOT NULL UNIQUE,
    MEM_PWD VARCHAR2(20) NOT NULL,
    MEM_NAME VARCHAR2(20) NOT NULL,
    GENDER CHAR(3) CHECK (GENDER IN ('남','여')),
    ENROLLDATE DATE,
    GRADE_ID NUMBER REFERENCES MEMBER_GRADE(GRADE_NO) ON DELETE CASCADE
);

INSERT INTO MEMBER_FK VALUES (1, 'altrong', '1234', '최재욱', '남', sysdate, 100);
INSERT INTO MEMBER_FK VALUES (2, 'altrong123', '1234', '이재욱', '남', sysdate, 300);

SELECT * FROM MEMBER_FK;
SELECT * FROM MEMBER_GRADE;

DELETE FROM MEMBER_GRADE WHERE GRADE_NO = 100;
ROLLBACK;

/*
    기본값 설정 : DEFAULT
        : 데이터가 추가될 때 입력하지 않은 컬럼에 값에 채워주기 위해 사용하는 옵션
*/
-- 회원(MEMBER_DEFAULT)
CREATE TABLE MEMBER_DEFAULT (
    MEM_NO NUMBER PRIMARY KEY,
    MEM_NAME VARCHAR2(40) NOT NULL,
    AGE NUMBER,
    HOBBY VARCHAR2(30) DEFAULT '없음', -- 기본값 '없음'
    ENROLLDATE DATE DEFAULT SYSDATE -- 기본값 SYSDATE
);

SELECT * FROM MEMBER_DEFAULT;

-- 데이터 추가
INSERT INTO MEMBER_DEFAULT VALUES (1, '최재욱', 20, '코딩', SYSDATE);
INSERT INTO MEMBER_DEFAULT (MEM_NO, MEM_NAME, AGE) VALUES (2, '이재욱', 21);
INSERT INTO MEMBER_DEFAULT VALUES (3, '김재욱', 20, NULL, NULL);

/*
    테이블 복제
    
    : 기존에 구현되어 있는 다른 테이블의 구성과 데이터를 빠르게 가져와서 새로운 복제본 테이블을 만드는 문법
    : 컬럼 크기, 자료형, 데이터 자체는 복제가 되지만, NOT NULL 외의 제약조건은 복제되지 않음 !
    
    CREATE TABEL 테이블명
    AS ( 서브쿼리 )
*/
CREATE TABLE EMPLOYEE_COPY
AS(SELECT * FROM EMPLOYEE);

CREATE TABLE EMP_INFO
AS ( SELECT EMP_ID, EMP_NAME, SALARY FROM EMPLOYEE);

SELECT * FROM EMP_INFO;

-- 구조만 복제 => 조건 자체를 FALSE가 되도록 지정함
DROP TABLE EMP_INFO;
CREATE TABLE EMP_INFO
AS ( SELECT EMP_ID, EMP_NAME, SALARY FROM EMPLOYEE WHERE 1=0);

-----------------------------------------------------

/*
    ALTER TALBE
*/

CREATE TABLE DEPT_TABLE(
    DEPT_ID CHAR(5),
    DEPT_TITLE VARCHAR(35)
);

/*
    컬럼 추가
    ALTER TABLE 테이블명 ADD 추가할컬럼명 데이터타입 [DEFAULT] [제약조건] 
*/

ALTER TABLE DEPT_TABLE ADD CNAME VARCHAR2(20);

ALTER TABLE DEPT_TABLE ADD LNAME VARCHAR2(20) DEFAULT '한국';

/*
    컬럼 변경
    ALTER TABLE 테이블명 MODIFY 변경할컬럼명 [변경할데이터타입] [DEFAULT 기본값]
    
*/
ALTER TABLE DEPT_TABLE MODIFY DEPT_ID CHAR(10);

-- 여러개의 컬럼을 한번에 변경 가능

ALTER TABLE DEPT_TABLE 
    MODIFY DEPT_TITLE VARCHAR2(55)
    MODIFY LNAME DEFAULT '코리아';
    

/*
    컬럼 삭제
    
    ALTER TABLE 테이블명 DROP COLUMN 컬럼명
    => 삭제 후 복구가 불가능하므로 유의해야 함
*/

ALTER TABLE DEPT_TABLE DROP COLUMN LNAME;

SELECT * FROM DEPT_TABLE;

-------------------------------------------------
/*
    * 제약조건 추가
    
    ALTER TABLE 테이블명 ADD CONSTRAINT 제약조건명 제약조건(컬럼명)
*/
-- DEPT_TABLE 의 DEPT_ID 컬럼을 기본키로 설정
ALTER TABLE DEPT_TABLE ADD CONSTRAINT PK_DEPT_ID PRIMARY KEY(DEPT_ID);

-- DEPT_TABLE 의 DEPT_TITLE 컬럼을 유니크 키로 설정
ALTER TABLE DEPT_TABLE ADD CONSTRAINT UK_DEPT_TITLE UNIQUE(DEPT_TITLE);

-- *NOT NULL => 기본값 : NULL 허용/ 변경 (MODIFY)으로 처리

ALTER TABLE DEPT_TABLE MODIFY CNAME NOT NULL;

/*
    제약조건 삭제
    ALTER TABLE 테이블명 DROP CONSTRAINT 제약조건명
*/

ALTER TABLE DEPT_TABLE DROP CONSTRAINT PK_DEPT_ID;

ALTER TABLE DEPT_TABLE DROP CONSTRAINT UK_DEPT_TITLE;

-- NOT NULL 삭제 -> MODIFY 컬럼명 NULL
ALTER TABLE DEPT_TABLE MODIFY CNAME NULL;
----------------------------------------------------------------
/*
    * 이름 변경하기 ( 컬럼, 제약조건, 테이블)
    
    ALTER TABLE 테이블명 RENAME COLUMN 기존컬럼명 TO 변경할컬럼명
    
    ALTER TABLE 테이블명 RENAME CONSTRAINT 기존제약조건명 TO 변경할제약조건명
    
    ALTER TABLE 기존테이블명 RENAME TO 변경할테이블명
*/

-- 컬럼명 변경
ALTER TABLE DEPT_TABLE RENAME TO DEPT_NAME;

SELECT * FROM DEPT_NAME;

ALTER TABLE DEPT_NAME ADD PRIMARY KEY(DEPT_ID);

ALTER TABLE DEPT_NAME RENAME CONSTRAINT SYS_C008417 TO PK_DT;

ALTER TABLE DEPT_NAME RENAME TO DEPT_TEST;
SELECT * FROM DEPT_TEST;

/*
    DROP : 구조를 삭제
    
    DROP TABLE 테이블명 : 해당 테이블을 완전히 삭제
*/

CREATE TABLE DEPT_COPY
AS (SELECT * FROM DEPT_TEST);

DROP TABLE DEPT_COPY;

DROP TABLE MEMBER_GRADE;
--> 관계 설정 상관없이 삭제하고자 할 때 CASCADE 옵션 추가
DROP TABLE MEMBER_GRADE CASCADE CONSTRAINTS;

















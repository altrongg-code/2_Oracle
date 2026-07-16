-- 한줄 주석
/* 
여러 줄 주석
*/

-- 현재 모든 계정 정보 조회
select * from dba_users;
-- * 명령문 실행 : 상단의 재생 버튼 또는 Ctrl + Enter !

-- 사용자 계정 추가(생성)
-- *C##KH / KH 계정 생성
create user C##KH identified by KH;

-- 사용자 계정 생성 후 권한 부여 (최소한의 권한 : 접속, 데이터 관리)
grant connect, resource to C##KH;
-- * CONNECT : 연결 권한
-- * RESOURCE : DB에서 객체(테이블, 시퀀스, 프로시저, ...) 생성 권한

-- 테이블 스페이스 설정
ALTER USER C##KH DEFAULT TABLESPACE USERS QUOTA UNLIMITED ON USERS;


create user C##TEST identified by TEST;
grant connect, resource to C##TEST;
ALTER USER C##TEST DEFAULT TABLESPACE USERS QUOTA UNLIMITED ON USERS;
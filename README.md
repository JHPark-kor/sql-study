# SQL

## 01. Introduction

관계형 DB와 SQL (MySQL, PostreSQL, Oracle) 쿼리 작성 학습 기록


**학습 목표**
- **기본 키, 외래 키**를 활용한 테이블 설계
- 데이터 결합 및 집계
- **윈도우 함수**를 활용한 시계열 추세 분석


## 02. Goals

### 1. 기초 Query 작성

### 2. 데이터베이스 설계

### 3. 시계열 데이터 분석



## 03. Study Topics

### MySQL

| 주제 | 내용 | 실습 |
| --- | --- | --- |
| 01. **그룹별 집계** | SELECT, GROUP BY, HAVING | `03장.sql` |
| 02. **테이블 조인** | CAST, INNER JOIN, LEFT JOIN | `04장.sql` |
| 03. **테이블 설계** | Primary Key, Foreign Key, View | `05장.sql` |
| 04. **인덱스** | Index, CREATE INDEX | `06장.sql` |
| 05. **저장 프로그램** | Stored Procedure, Cursor, Trigger | `07장.sql` |
| 06. **Python 연동** | PyMySQL, Cursor, Fetch | `Code8-2.py`, `Code8-9.py` |

[MySQL 학습 노트](MySQL/혼공SQL/학습노트.txt)

MySQL 표의 파일명은 교재 예제 기준입니다. 교재 배포 파일은 제외하고 학습 노트와 직접 작성한 PostgreSQL 쿼리를 공개합니다.

### PostgreSQL

| 주제 | 내용 | 실습 |
| --- | --- | --- |
| 07. **데이터 추출** | LIMIT, MOD, RIGHT | [`01_mode_right_sampling.sql`](PostgreSQL/SQL%EB%8D%B0%EC%9D%B4%ED%84%B0%EB%B6%84%EC%84%9D/02%EC%9E%A5_%EB%8D%B0%EC%9D%B4%ED%84%B0_%EC%A4%80%EB%B9%84/query/01_mode_right_sampling.sql) |
| 08. **날짜 형식 변환** | DATE_TRUNC, EXTRACT, TO_CHAR | [`03_01_transformation_timedata.sql`](PostgreSQL/SQL%EB%8D%B0%EC%9D%B4%ED%84%B0%EB%B6%84%EC%84%9D/03%EC%9E%A5_%EC%8B%9C%EA%B3%84%EC%97%B4_%EB%B6%84%EC%84%9D/query/03_01_transformation_timedata.sql) |
| 09. **기간 계산** | AGE, INTERVAL, DATE_PART | [`03_02_calculating_timedata.sql`](PostgreSQL/SQL%EB%8D%B0%EC%9D%B4%ED%84%B0%EB%B6%84%EC%84%9D/03%EC%9E%A5_%EC%8B%9C%EA%B3%84%EC%97%B4_%EB%B6%84%EC%84%9D/query/03_02_calculating_timedata.sql) |
| 10. **시계열 추세 분석** | CASE, PARTITION BY, FIRST_VALUE | [`03_03_trend_analysis.sql`](PostgreSQL/SQL%EB%8D%B0%EC%9D%B4%ED%84%B0%EB%B6%84%EC%84%9D/03%EC%9E%A5_%EC%8B%9C%EA%B3%84%EC%97%B4_%EB%B6%84%EC%84%9D/query/03_03_trend_analysis.sql) |

[데이터 준비 쿼리](PostgreSQL/SQL데이터분석/02장_데이터_준비/query/) · [시계열 분석 쿼리](PostgreSQL/SQL데이터분석/03장_시계열_분석/query/)


## 04. References

### Books

- 우재남, [『혼자 공부하는 SQL』](https://www.hanbit.co.kr/books/B6846155853?code=B6846155853), 한빛미디어
- 캐시 타니무라, [『SQL로 시작하는 데이터 분석』](https://www.hanbit.co.kr/books/B7769611319?code=B7769611319), 한빛미디어

### Documentation

- [MySQL Reference Manual](https://dev.mysql.com/doc/refman/8.0/en/) — MySQL 쿼리 작성법
- [PostgreSQL Date/Time Functions and Operators](https://www.postgresql.org/docs/current/functions-datetime.html) — 시계열 분석에 쓰는 날짜 함수

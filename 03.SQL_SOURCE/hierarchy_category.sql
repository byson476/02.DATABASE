drop table PRODUCT;
drop table CATEGORY;
drop table PRODUCT_CATEGORY;
-- 카테고리 테이블
CREATE TABLE CATEGORY (
    CATEGORY_ID   NUMBER PRIMARY KEY,         -- 카테고리 PK
    CATEGORY_NAME VARCHAR2(100) NOT NULL,     -- 카테고리명
    PARENT_ID     NUMBER NULL,                -- 상위 카테고리 (루트는 NULL)
    CONSTRAINT FK_CATEGORY_PARENT
        FOREIGN KEY (PARENT_ID)
        REFERENCES CATEGORY (CATEGORY_ID)
);

-- 제품 테이블
CREATE TABLE PRODUCT (
    PRODUCT_ID    NUMBER PRIMARY KEY,
    PRODUCT_NAME  VARCHAR2(200) NOT NULL,
    PRICE         NUMBER(10,2) NOT NULL
);
-- 제품-카테고리 매핑 테이블
CREATE TABLE PRODUCT_CATEGORY (
    PRODUCT_ID  NUMBER NOT NULL,
    CATEGORY_ID NUMBER NOT NULL,
    CONSTRAINT PK_PRODUCT_CATEGORY PRIMARY KEY (PRODUCT_ID, CATEGORY_ID),
    CONSTRAINT FK_PC_PRODUCT FOREIGN KEY (PRODUCT_ID) REFERENCES PRODUCT(PRODUCT_ID),
    CONSTRAINT FK_PC_CATEGORY FOREIGN KEY (CATEGORY_ID) REFERENCES CATEGORY(CATEGORY_ID)
);

/**********************************************
👉 하나의 제품이 여러 카테고리에 속할 수 있음.
👉 하나의 카테고리에 여러 제품이 속할 수도 있음.
👉 완전한 N:M (다대다) 관계.
**********************************************/


-- 카테고리
-- 루트 카테고리
INSERT INTO CATEGORY VALUES (1, '전자제품', NULL);
INSERT INTO CATEGORY VALUES (2, '베스트상품', NULL);
-- 전자제품 하위
INSERT INTO CATEGORY VALUES (3, '컴퓨터', 1);
INSERT INTO CATEGORY VALUES (4, '스마트폰', 1);
-- 컴퓨터 하위
INSERT INTO CATEGORY VALUES (5, '노트북', 3);
INSERT INTO CATEGORY VALUES (6, '데스크탑', 3);


-- 노트북 제품
INSERT INTO PRODUCT VALUES (101, '맥북 프로', 4500000);
INSERT INTO PRODUCT VALUES (102, '맥북 에어', 2500000);
INSERT INTO PRODUCT VALUES (103, '갤럭시 프로', 3400000);
INSERT INTO PRODUCT VALUES (104, '갤럭시 라이트', 2100000);
-- 데스크탑 제품
INSERT INTO PRODUCT VALUES (105, '삼송 데스크탑1', 4500000);
INSERT INTO PRODUCT VALUES (106, '삼송 데스크탑1', 3500000);
INSERT INTO PRODUCT VALUES (107, '맥 데스크탑1', 5600000);
INSERT INTO PRODUCT VALUES (108, '맥 데스크탑2', 8900000);
--스마트폰 제품
INSERT INTO PRODUCT VALUES (109, '아이폰15', 560000);
INSERT INTO PRODUCT VALUES (110, '갤럭시20', 670000);
INSERT INTO PRODUCT VALUES (111, '갤럭시10', 340000);


-- 제품 카테고리 매핑  → 노트북 + 베스트상품
INSERT INTO PRODUCT_CATEGORY VALUES (101, 5);
INSERT INTO PRODUCT_CATEGORY VALUES (101, 2);
-- 제품 카테고리 매핑  → 노트북 
INSERT INTO PRODUCT_CATEGORY VALUES (102, 5);
INSERT INTO PRODUCT_CATEGORY VALUES (103, 5);
INSERT INTO PRODUCT_CATEGORY VALUES (104, 5);

-- 제품 카테고리 매핑  → 데스크탑 + 베스트상품
INSERT INTO PRODUCT_CATEGORY VALUES (105, 6);

INSERT INTO PRODUCT_CATEGORY VALUES (106, 6);
INSERT INTO PRODUCT_CATEGORY VALUES (107, 6);
INSERT INTO PRODUCT_CATEGORY VALUES (108, 6);


-- 매핑 (아이폰15 → 스마트폰 + 베스트상품)
INSERT INTO PRODUCT_CATEGORY VALUES (102, 4);
INSERT INTO PRODUCT_CATEGORY VALUES (102, 2);


INSERT INTO PRODUCT_CATEGORY VALUES (103, 2);
INSERT INTO PRODUCT_CATEGORY VALUES (104, 2);
INSERT INTO PRODUCT_CATEGORY VALUES (105, 2);
INSERT INTO PRODUCT_CATEGORY VALUES (106, 2);
INSERT INTO PRODUCT_CATEGORY VALUES (107, 2);
INSERT INTO PRODUCT_CATEGORY VALUES (108, 2);
INSERT INTO PRODUCT_CATEGORY VALUES (109, 2);
INSERT INTO PRODUCT_CATEGORY VALUES (110, 2);
INSERT INTO PRODUCT_CATEGORY VALUES (111, 2);

/*
📌 계층형 쿼리 (Oracle 전용 CONNECT BY)
*/


SELECT CATEGORY_ID,
       CATEGORY_NAME,
       LPAD(' ', LEVEL * 2, ' ') || CATEGORY_NAME AS TREE_NAME,
       PARENT_ID
FROM CATEGORY
START WITH PARENT_ID IS NULL
CONNECT BY PRIOR CATEGORY_ID = PARENT_ID;


/*
1. 카테고리 전체 트리 출력
  전체 카테고리를 트리 형태로 출력할 때는 START WITH parent_id IS NULL 을 사용합니다.
*/

SELECT CATEGORY_ID,
       CATEGORY_NAME,
       LPAD(' ', LEVEL * 2, ' ') || CATEGORY_NAME AS TREE_NAME,
       PARENT_ID,
       LEVEL
FROM CATEGORY
START WITH PARENT_ID IS NULL       -- 루트 카테고리부터 시작
CONNECT BY PRIOR CATEGORY_ID = PARENT_ID
ORDER SIBLINGS BY CATEGORY_NAME;   -- 같은 LEVEL 내 정렬




/*
2. 특정 카테고리의 하위 트리만 출력
예를 들어 CATEGORY_ID = 1 (전자제품) 의 하위 카테고리만 보고 싶다면 START WITH CATEGORY_ID = 1 을 사용합니다.
*/
SELECT CATEGORY_ID,
       CATEGORY_NAME,
       LPAD(' ', LEVEL * 2, ' ') || CATEGORY_NAME AS TREE_NAME,
       PARENT_ID,
       LEVEL
FROM CATEGORY
START WITH CATEGORY_ID = 1         -- 전자제품부터 시작
CONNECT BY PRIOR CATEGORY_ID = PARENT_ID;



/*
3. 특정 카테고리의 조상(상위) 트리만 가져오기 (추가 팁)

반대로 "노트북(ID=5)" 의 상위 계층(조상 노드)만 보고 싶을 때는 CONNECT BY PRIOR parent_id = category_id 로 뒤집으면 됩니다.
*/
SELECT CATEGORY_ID,
       CATEGORY_NAME,
       LEVEL
FROM CATEGORY
START WITH CATEGORY_ID = 5         -- 노트북
CONNECT BY PRIOR PARENT_ID = CATEGORY_ID;
/*
1. DB에서 계층형 쿼리 → API에서 그대로 JSON 트리 변환
(1) 오라클에서 계층형 쿼리 실행
    이렇게 하면 계층 순서대로 평면(Flat) 결과가 나옵니다.
    이걸 API 서버(Spring Boot, Node.js 등)에서 트리 구조 JSON 으로 가공합니다.
*/
SELECT CATEGORY_ID,
       CATEGORY_NAME,
       PARENT_ID,
       LEVEL
FROM CATEGORY
START WITH PARENT_ID IS NULL
CONNECT BY PRIOR CATEGORY_ID = PARENT_ID
ORDER SIBLINGS BY CATEGORY_NAME;

/*
(2) API 응답(JSON 변환)

예시 (전자제품 카테고리 트리):

[
  {
    "id": 1,
    "name": "전자제품",
    "children": [
      {
        "id": 2,
        "name": "컴퓨터",
        "children": [
          { "id": 5, "name": "노트북", "children": [] },
          { "id": 6, "name": "데스크탑", "children": [] }
        ]
      },
      {
        "id": 3,
        "name": "스마트폰",
        "children": []
      }
    ]
  },
  {
    "id": 4,
    "name": "의류",
    "children": [
      { "id": 7, "name": "남성 의류", "children": [] },
      { "id": 8, "name": "여성 의류", "children": [] }
    ]
  }
]
*/
/*
✅ 2. 오라클 JSON 함수를 활용해 DB에서 바로 JSON 트리 반환
    오라클 12c 이상에서는 JSON_OBJECT / JSON_ARRAYAGG 를 쓸 수 있습니다.
    하지만 계층형 CONNECT BY 쿼리와 JSON 함수를 섞기는 번거롭기 때문에, 
    실무에서는 Flat 쿼리 → 서버에서 트리 변환 방식을 많이 씁니다.
*/
/*
3. 스프링(Spring Boot)에서 트리 JSON 변환 예시
public List<CategoryDto> getCategoryTree() {
    List<CategoryEntity> flatList = categoryRepository.findAll(); // 계층쿼리 결과

    Map<Long, CategoryDto> map = new HashMap<>();
    List<CategoryDto> roots = new ArrayList<>();

    // 1차 변환
    for (CategoryEntity e : flatList) {
        CategoryDto dto = new CategoryDto(e.getId(), e.getName());
        map.put(e.getId(), dto);
    }

    // 부모-자식 관계 맵핑
    for (CategoryEntity e : flatList) {
        if (e.getParentId() == null) {
            roots.add(map.get(e.getId()));
        } else {
            CategoryDto parent = map.get(e.getParentId());
            parent.getChildren().add(map.get(e.getId()));
        }
    }

    return roots; // JSON 변환 → API 응답
}
*/





/* 1) 카테고리별 제품 조회 */
SELECT LPAD(' ', 2*(LEVEL-1)) || c.CATEGORY_NAME AS CATEGORY_TREE,
       p.PRODUCT_NAME,
       p.PRICE
FROM CATEGORY c
LEFT JOIN PRODUCT_CATEGORY pc ON c.CATEGORY_ID = pc.CATEGORY_ID
LEFT JOIN PRODUCT p ON pc.PRODUCT_ID = p.PRODUCT_ID
START WITH c.PARENT_ID IS NULL
CONNECT BY PRIOR c.CATEGORY_ID = c.PARENT_ID
ORDER SIBLINGS BY c.CATEGORY_NAME;
/*
2) 특정 카테고리(예: 전자제품)의 하위 카테고리 + 제품
*/

SELECT c.CATEGORY_NAME,
       p.PRODUCT_NAME,
       p.PRICE,
       LEVEL
FROM CATEGORY c
LEFT JOIN PRODUCT_CATEGORY pc ON c.CATEGORY_ID = pc.CATEGORY_ID
LEFT JOIN PRODUCT p ON pc.PRODUCT_ID = p.PRODUCT_ID
START WITH c.CATEGORY_ID = 1 -- 전자제품
CONNECT BY PRIOR c.CATEGORY_ID = c.PARENT_ID
ORDER SIBLINGS BY c.CATEGORY_NAME;


?--? 전자제품(CATEGORY_ID = 1)만 기준으로 트리 출력.

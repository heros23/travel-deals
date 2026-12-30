# 여행저장소 특가 허브 (`travel-deals`)

`@awesome11285` 스레드 프로필에 거는 무료 공개 웹페이지입니다.
공개 주소(배포 후): https://heros23.github.io/travel-deals/

## 구성
- `index.html` — 페이지 본체(디자인·카테고리/정렬 스크립트). 데이터는 `data/deals.json`을 읽어 옵니다.
- `data/deals.json` — 특가 목록. **새 상품은 배열 맨 위에 추가**합니다.
- `images/` — 카드 썸네일(640×640 JPEG). 파일명은 `<인포크번호>-<슬러그>.jpg`.

## deals.json 항목 형식
```json
{
  "id": 30,
  "no": "30번",
  "cat": "domestic",          // domestic | overseas | ticket
  "rank": 1,                  // 추천순
  "latest": 30,               // 최신순 (인포크 번호와 같이 올라감)
  "img": "images/30-xxx.jpg",
  "badge": "조식 포함",        // 검증된 뱃지만 (허위 할인율·정가 금지)
  "title": "…",
  "price": 47700,             // 정렬용 숫자
  "priceLabel": "1박 47,700원~",
  "discount": 0,              // 실제 확인된 할인율(%)만. 확인 안 되면 0
  "origin": null,             // 실제 취소선 정가가 확인된 경우에만 숫자
  "meta": "쿠팡트래블 실측가 · …",
  "metaClass": "",            // "" | "gray"
  "source": "쿠팡트래블",      // 쿠팡트래블 | 트립닷컴
  "href": "https://link.coupang.com/a/…",
  "checkedAt": "2026-12-30"
}
```

## 원칙
- 실제 측정한 가격·조건만 적고, 할인율/취소선 정가는 페이지에 표시가 확인된 경우에만 씁니다.
- 쿠팡 링크는 `https://link.coupang.com/a/...` 제휴 단축 링크, 트립닷컴은 `https://www.trip.com/t/...` 제휴 단축 링크만 씁니다.
- 카드의 번호 뱃지는 인포크링크(`link.inpock.co.kr/awesome_travel`)의 번호와 같아야 합니다.

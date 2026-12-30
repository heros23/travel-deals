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
  "no": "30번",               // 구번호는 "②"~"⑩" (문자열)
  "cat": "domestic",          // domestic | overseas | tour | flight
  "rank": 1,                  // 추천순
  "latest": 30,               // 최신순 (인포크 번호와 같이 올라감)
  "img": "images/30-xxx.jpg",
  "badge": "조식 포함",        // 검증된 뱃지만 (허위 할인율·정가 금지)
  "title": "…",
  "price": 47700,             // 정렬용 숫자 (가격 미표기 항목은 null → 낮은 가격순 맨 뒤)
  "priceLabel": "1박 47,700원~",
  "discount": 0,              // 실제 확인된 할인율(%)만. 확인 안 되면 0
  "origin": null,             // 실제 취소선 정가가 확인된 경우에만 숫자
  "meta": "쿠팡트래블 실측가 · …",
  "metaClass": "",            // "" | "gray"
  "source": "쿠팡트래블",      // 쿠팡트래블 | 트립닷컴 | 기타 제휴
  "href": "https://link.coupang.com/a/…",
  "checkedAt": "2026-12-30"
}
```

## 원칙
- 실제 측정한 가격·조건만 적고, 할인율/취소선 정가는 페이지에 표시가 확인된 경우에만 씁니다.
- 인포크에서 옮겨 온 항목(11~28·구번호 ②~⑩)은 인포크에 적혀 있던 등록가를 그대로 옮기고 `meta`에 `인포크 등록가 그대로`라고 표시합니다(실측가로 쓰지 않음).
- 쿠팡 링크는 `https://link.coupang.com/a/...` 제휴 단축 링크, 트립닷컴은 `https://www.trip.com/t/...` 제휴 단축 링크만 씁니다.
- 카드의 번호 뱃지는 스레드·인포크에서 쓰던 번호 그대로입니다(구번호 ②~⑩ 포함).
- 인포크(`link.inpock.co.kr/awesome_travel`)는 2026-12-30 이관 완료 후 스레드 프로필에서 제거되어, 이 페이지가 단일 허브입니다.

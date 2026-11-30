# 다은님의 생활 현황판 + 가계부

모바일 웹 페이지 두 장입니다. 빌드 없이 HTML 파일만으로 동작하고, GitHub Pages로 열립니다.

- 주소: https://daeunabigailkim.github.io/  (저장소 이름이 `daeunabigailkim.github.io`라서 사이트가 주소 맨 앞에 열립니다)
- ✨ 생활 현황판: https://daeunabigailkim.github.io/index.html
- 💸 가계부: https://daeunabigailkim.github.io/budget.html
- 원본: 이 워크스페이스의 `dashboard/index.html`, `dashboard/budget.html`
- 화면: 모바일 390~430px 최적화, PC에서는 가운데 정렬 (최대 480px)
- 두 페이지는 서로 바로가기 버튼으로 오갈 수 있습니다.

## 업데이트 방법

원본 `dashboard/index.html` 또는 `dashboard/budget.html`을 고친 뒤 이 폴더에서 실행합니다.

```bash
./sync.sh
```

`sync.sh`가 원본 두 개를 `index.html`, `budget.html`로 복사하고, 바뀐 내용이 있으면 커밋해서 푸시합니다.
푸시 후 1~2분 안에 https://daeunabigailkim.github.io/ 에 반영됩니다.

## 참고

- D-day는 `data-date="YYYY-MM-DD"` 값을 읽어 열어 본 날짜 기준으로 자동 계산됩니다.
- 체크 상태는 `localStorage`에만 저장되어 그 브라우저에서만 유지됩니다.
- 검색엔진에는 노출되지 않도록 `noindex`를 넣어 두었습니다.

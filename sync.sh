#!/usr/bin/env bash
# dashboard/ 의 페이지들을 이 저장소로 동기화하고 커밋·푸시합니다.
# 사용법: repos/life-dashboard 에서 ./sync.sh
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_DIR="$(cd "$REPO_DIR/../.." && pwd)"
SRC_DIR="$WORKSPACE_DIR/dashboard"
FILES=(index.html budget.html vocab.html diet.html dogs.html)

for f in "${FILES[@]}"; do
  if [ ! -f "$SRC_DIR/$f" ]; then
    echo "원본을 찾지 못했습니다: $SRC_DIR/$f" >&2
    exit 1
  fi
  cp "$SRC_DIR/$f" "$REPO_DIR/$f"
done

cd "$REPO_DIR"

if [ -z "$(git status --porcelain -- "${FILES[@]}")" ]; then
  echo "변경 없음 — 푸시하지 않았습니다."
  exit 0
fi

git add "${FILES[@]}"
git commit -m "생활 현황판·가계부·영국영어 단어장·식단 기록장·반려견 케어 노트 업데이트 $(TZ=Asia/Seoul date '+%Y-%m-%d %H:%M')"
git push origin main
echo "푸시 완료 — 1~2분 뒤 https://daeunabigailkim.github.io/ 에 반영됩니다."
echo "  ✨ 현황판 : https://daeunabigailkim.github.io/index.html"
echo "  💸 가계부 : https://daeunabigailkim.github.io/budget.html"
echo "  🇬🇧 단어장 : https://daeunabigailkim.github.io/vocab.html"
echo "  🥗 식단   : https://daeunabigailkim.github.io/diet.html"
echo "  🐾 애옹심 : https://daeunabigailkim.github.io/dogs.html"

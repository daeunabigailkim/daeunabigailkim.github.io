#!/usr/bin/env bash
# dashboard/index.html 을 이 저장소의 index.html 로 동기화하고 커밋·푸시합니다.
# 사용법: repos/life-dashboard 에서 ./sync.sh
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_DIR="$(cd "$REPO_DIR/../.." && pwd)"
SRC="$WORKSPACE_DIR/dashboard/index.html"

if [ ! -f "$SRC" ]; then
  echo "원본을 찾지 못했습니다: $SRC" >&2
  exit 1
fi

cp "$SRC" "$REPO_DIR/index.html"
cd "$REPO_DIR"

if git diff --quiet -- index.html; then
  echo "변경 없음 — 푸시하지 않았습니다."
  exit 0
fi

git add index.html
git commit -m "현황판 업데이트 $(TZ=Asia/Seoul date '+%Y-%m-%d %H:%M')"
git push origin main
echo "푸시 완료 — 1~2분 뒤 https://daeunabigailkim.github.io/ 에 반영됩니다."

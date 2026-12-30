#!/usr/bin/env bash
# 여행저장소 특가 허브 — GitHub Pages 배포 스크립트
# 사용 전: heros23/travel-deals (public 빈 저장소)가 만들어져 있어야 합니다.
set -euo pipefail
cd "$(dirname "$0")"

REPO="heros23/travel-deals"

if ! gh repo view "$REPO" >/dev/null 2>&1; then
  echo "❌ $REPO 저장소가 아직 없습니다. github.com/new 에서 public 빈 저장소를 먼저 만들어 주세요." >&2
  exit 1
fi

if [ ! -d .git ]; then
  git init -b main
fi
git add -A
if ! git diff --cached --quiet; then
  git -c user.name="heros23" -c user.email="heros23@users.noreply.github.com" commit -m "여행저장소 특가 허브 배포 (실측 특가 8건)"
fi
if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "https://github.com/$REPO.git"
fi
git push -u origin main

echo "--- Pages 상태 확인"
if gh api "repos/$REPO/pages" >/dev/null 2>&1; then
  echo "✅ Pages 이미 활성화됨"
else
  echo "--- Pages 활성화 시도 (POST repos/$REPO/pages)"
  if printf '{"source":{"branch":"main","path":"/"}}' | gh api -X POST "repos/$REPO/pages" --input - >/dev/null 2>&1; then
    echo "✅ Pages 활성화 요청 성공"
  else
    echo "⚠️ Pages API 실패 — 저장소 Settings → Pages → Deploy from a branch → main / (root) 를 직접 켜야 합니다."
  fi
fi

echo "--- 공개 확인"
for i in 1 2 3 4 5 6; do
  code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 20 "https://heros23.github.io/travel-deals/")
  echo "HTTP $code (시도 $i)"
  [ "$code" = "200" ] && break
  sleep 15
done

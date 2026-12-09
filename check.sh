#!/bin/sh
# 公開の前に、埋めていない欄（【…】と仮の購入リンク）が残っていないかを確かめる
cd "$(dirname "$0")"
if grep -n '【\|#buy-link-todo' index.html; then
  echo "埋めていない欄があります" >&2
  exit 1
fi
python3 -c 'import json,sys; d=json.load(open("version.json")); assert set(d["latest"])>={"windows","mac"}' || exit 1
echo ok

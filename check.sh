#!/bin/sh
# 公開の前に、埋めていない欄（【…】と仮の購入リンク）が残っていないかを確かめる
cd "$(dirname "$0")"
if grep -n '【\|#buy-link-todo' index.html; then
  echo "埋めていない欄があります" >&2
  exit 1
fi
# 入れ方の txt が「商品のページに書いてある問い合わせ先」を指すので、この言葉とアドレスを確かめる
grep -q '問い合わせ先' index.html || { echo "「問い合わせ先」がありません" >&2; exit 1; }
[ "$(grep -c 'mailto:' index.html)" = 1 ] || { echo "アドレスを書く所は 1 か所にします" >&2; exit 1; }
python3 -c 'import json,sys; d=json.load(open("version.json")); assert set(d["latest"])>={"windows","mac"}' || exit 1
echo ok

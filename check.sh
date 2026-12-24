#!/bin/sh
# 公開の前に、日本語と英語のページを確かめる。
# 埋めていない欄（【…】と仮の購入リンク）が残っていたら止める。
cd "$(dirname "$0")"
PAGES="index.html en/index.html"
# 公開するファイルには、作った道具の記録（C2PA）と作業のコメントを入れない
if grep -rlaE 'caBX|c2pa|contentauth|Claude provided|xmlns:xmpMM|<metadata' . --exclude-dir=.git --exclude=check.sh; then
  echo "来歴の記録が残っているファイルがあります" >&2
  exit 1
fi
if grep -nE '<!--|/\*' $PAGES style.css; then
  echo "コメントが残っています" >&2
  exit 1
fi
if grep -n '【\|#buy-link-todo' $PAGES; then
  echo "埋めていない欄があります" >&2
  exit 1
fi
# 公開の前に測り直す値（動作確認済みの環境、ダウンロードの大きさ）。入れ替えたら class="recheck" の囲みを外す
if grep -no 'class="recheck">[^<]*' $PAGES; then
  echo "測り直して入れ替える値があります" >&2
  exit 1
fi
# 入れ方の txt が「商品のページに書いてある問い合わせ先」を指すので、この言葉を確かめる
grep -q '問い合わせ先' index.html || { echo "「問い合わせ先」がありません" >&2; exit 1; }
# アドレスは各ページで 1 か所だけに書き、2 つのページで同じにする
for p in $PAGES; do
  [ "$(grep -c 'mailto:' "$p")" = 1 ] || { echo "$p: アドレスを書く所は 1 か所にします" >&2; exit 1; }
done
[ "$(grep -ho 'mailto:[^"]*' $PAGES | sort -u | wc -l)" = 1 ] || { echo "日本語と英語のページでアドレスが違います" >&2; exit 1; }
python3 -c 'import json,sys; d=json.load(open("version.json")); assert set(d["latest"])>={"windows","mac"}' || exit 1
echo ok

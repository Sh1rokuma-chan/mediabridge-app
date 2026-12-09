# MediaBridge の商品ページ

GitHub Pages で公開する静的なページです（ビルドなし）。

| ファイル | 中身 |
| --- | --- |
| `index.html` / `style.css` | 商品ページ |
| `version.json` | アプリの「新しい版のお知らせ」が読む版番号。形は `{"latest": {"windows": "x.y.z", "mac": "x.y.z"}}`。版番号のほかは書かない |
| `check.sh` | 公開の前に、埋めていない欄が残っていないかを確かめる |

新しい版を配ったら、`version.json` の番号を上げます。

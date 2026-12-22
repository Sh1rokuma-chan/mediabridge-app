# MediaBridge の商品ページ

GitHub Pages で公開する静的なページです（ビルドなし）。

| ファイル | 中身 |
| --- | --- |
| `index.html` / `style.css` | 商品ページ |
| `version.json` | アプリの「新しいバージョンのお知らせ」が読むバージョン番号。形は `{"latest": {"windows": "x.y.z", "mac": "x.y.z"}}`。バージョン番号のほかは書かない |
| `check.sh` | 公開の前に、埋めていない欄が残っていないかを確かめる |

新しいバージョンを公開したら、`version.json` の番号を上げます。

## 画面の絵

`assets/screen-library.webp` と `assets/screen-develop.webp`（日本語の画面）、同じ名前に `-en` を付けた 2 枚（英語の画面）は、アプリを実際に動かして撮った画面です。写っている写真は、StockSnap で CC0（権利を放棄した写真）として配られている見本で、人物は入れていません。

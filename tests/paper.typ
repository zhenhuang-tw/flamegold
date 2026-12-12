// CI 編譯測試。以 repo 根目錄為 --root，並以 --input 選擇 preset 與書目檔：
//   typst compile --root . tests/paper.typ --input preset=TULR --input bib=refs.json
// 引註格式使用範本附的 CSL，因此也一併測試該 CSL。
// 輸出的文字由 tests/check.sh 檢查，修改內文時請一併調整。

#import "@preview/flamegold:0.1.0": *

#let preset = sys.inputs.at("preset", default: "none")

#show: paper.with(
  preset: if preset == "none" { none } else { preset },
  bib: path(sys.inputs.at("bib", default: "refs.bib")),
  csl: read("/template/flamegold-minimal.csl"),
  title: "測試論文",
  subtitle: "副標題",
  title-en: "Test Paper",
  authors: "張三",
  authors-en: "San Chang",
  even-header: "課程名稱",
  abstract-zh: [中文摘要。],
  keywords-zh: "關鍵字一、關鍵字二",
  abstract-en: [English abstract.],
  keywords-en: "keyword one, keyword two",
)

= 緒論#hfn[標題註腳。]

首次引用。#ncitef("zh-article", "5")

不含引註的註腳。#footnote[純文字註腳。]

再次引用。#ncitef("zh-article", "12")

其他文獻。#footnote[#ncite("ja-book")；
#ncite("en-book", "33", prefix: "見")；#ncite("zh-case")。]

== 爭點 <issue>

#keyword[重點]與#inquote[引文]，見@issue。

#quote(block: true)[區塊引用。]

=== 細節

內文。

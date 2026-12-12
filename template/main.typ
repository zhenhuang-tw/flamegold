// SPDX-License-Identifier: MIT-0
// 本檔由 flamegold 範本產生，可自由修改、使用與散布，無須保留本授權聲明。
// 編譯：typst compile main.typ

#import "@preview/flamegold:0.1.0": *

#show: paper.with(
  preset: "NTULJ", // "NTULJ"（臺大法學論叢）、"TULR"（臺北大學法學論叢）或 none（泛用格式）
  bib: path("refs.bib"),
  // 最小可行的引註格式，只支援中、英文文獻，詳見該檔開頭的說明。
  // 可換成其他 note 式、不輸出結尾句號的 CSL。
  csl: read("flamegold-minimal.csl"),
  title: "論文標題",
  subtitle: "副標題",
  title-en: "Title of the Paper",
  authors: (name: "張三", thanks: "某某大學法律學系碩士班學生。"),
  authors-en: (name: "San Chang", thanks: "LL.M. student, Department of Law, Example University."),
  even-header: "課程名稱",
  abstract-zh: [在此撰寫中文摘要。],
  keywords-zh: "關鍵字一、關鍵字二、關鍵字三",
  abstract-en: [Write the English abstract here.],
  keywords-en: "keyword one, keyword two, keyword three",
)

= 緒論

單一引註以 `ncitef` 輸出註腳，並自動加上句號#ncitef("zhangsan2022", "45")。引註前後需要加上文字，或一則註腳引用多筆文獻時，則在註腳內使用 `ncite`。#footnote[
  參#ncite("lisi2020", "12-15")；
  #ncite(prefix: "不同見解，見", "zhangsan2022", "50")。
]

= 本論

== 問題之提出 <issue>

#keyword[重點]以粗體標示，#inquote[行內引用]以楷體標示。外文文獻的句號可改為半形。#ncitef("wong2018", "33", period: ".")

同一文獻再次引用時改為前註格式。#ncitef("wong2018", "40", period: ".")

#quote(block: true)[
  較長的引文可使用區塊引用。
]

== 分析

標題加上標籤後即可交互參照，例如見@issue。

+ 第一點
+ 第二點

= 結論

在此撰寫結論。

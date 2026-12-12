#!/usr/bin/env bash
# 檢查 tests/paper.typ 輸出的 PDF 文字。用法：tests/check.sh <PDF> <preset>
set -euo pipefail

pdf=$1
preset=$2
# 去除空白與換行，避免比對受排版斷行影響
text=$(pdftotext "$pdf" - | tr -d '[:space:]')
status=0

fail() {
  echo "::error::$pdf: $1"
  status=1
}
has() {
  grep -qF -- "$1" <<<"$text" || fail "missing: $1"
}
has_not() {
  if grep -qF -- "$1" <<<"$text"; then fail "unexpected: $1"; fi
}

# citrus 的錯誤訊息
has_not 'CSLSTYLEERROR'
has_not '[??'

# 首次引用在註2（註1為標題的 hfn），再次引用應指回註2（凡例 2.14）；頁碼與句號亦應輸出
has '張三，中文期刊論文，範例法學評論，頁5，2022年。'
has '張三，註2，頁12。'
# 英文文獻依凡例 3.3；註腳內的多筆引用以「；」分隔
has '李四，日本語の本，2020年；見WooWong,EnglishBook33(2018)；'
has '見壹、一'

# 參考文獻分組的順序：TULR 中文在前，其餘外文在前
if [ "$preset" = TULR ]; then
  groups=('一、中文文獻' '二、日文文獻' '三、英文文獻')
else
  groups=('一、英文文獻' '二、日文文獻' '三、中文文獻')
fi
for group in "${groups[@]}"; do has "$group"; done

# 裁判預設不列入參考文獻，只在註腳出現一次
count=$({ grep -oF '測試裁判' <<<"$text" || true; } | wc -l)
[ "$count" -eq 1 ] || fail "測試裁判 appears $count times, expected 1"

if [ "$status" -ne 0 ]; then
  echo "--- text of $pdf (whitespace removed)"
  echo "$text"
fi
exit "$status"

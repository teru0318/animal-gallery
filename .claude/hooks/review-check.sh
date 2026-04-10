#!/usr/bin/env bash
# ============================================================
# review-check.sh
# Animal Gallery — コードレビュー自動チェック
# Write / Edit ツール実行前に index.html / style.css を検証する
#
# 終了コード:
#   0 = 全チェック通過（ツール実行を許可）
#   2 = チェック失敗（ブロック＋メッセージ表示）
# ============================================================

# 対象ファイル以外はスキップ
TOOL_INPUT=$(cat)
FILE=$(echo "$TOOL_INPUT" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('file_path',''))" 2>/dev/null)

case "$FILE" in
  */index.html|*/style.css) ;;
  *) exit 0 ;;
esac

PROJECT_DIR="$(cd "$(dirname "$0")/../.." && pwd)"
HTML="$PROJECT_DIR/index.html"
CSS="$PROJECT_DIR/style.css"

# Determine which file is being edited so we can skip irrelevant checks
case "$FILE" in
  */index.html) CHECK_HTML=true; CHECK_CSS=false ;;
  */style.css)  CHECK_HTML=false; CHECK_CSS=true ;;
  *)            CHECK_HTML=true; CHECK_CSS=true ;;
esac

ERRORS=()

# fgrep wrapper: -F = 固定文字列マッチ（--で始まるパターンをオプション誤認しない）
fcheck() { grep -qF -- "$1" "$2"; }
# regex wrapper
rcheck() { grep -qE -- "$1" "$2"; }

# --------------------------------------------------
# HTML チェック
# --------------------------------------------------
if $CHECK_HTML && [ -f "$HTML" ]; then
  fcheck "Noto+Serif+JP"             "$HTML" || ERRORS+=("✗ [HTML] Noto+Serif+JP読み込み")
  fcheck 'aria-live="polite"'        "$HTML" || ERRORS+=("✗ [HTML] aria-live=polite（グリッド）")
  fcheck 'role="dialog"'             "$HTML" || ERRORS+=("✗ [HTML] モーダル role=dialog")
  fcheck 'aria-modal="true"'         "$HTML" || ERRORS+=("✗ [HTML] モーダル aria-modal=true")
  fcheck 'id="modal-close"'          "$HTML" || ERRORS+=("✗ [HTML] modal-close ボタン")
  fcheck 'hidden'                    "$HTML" || ERRORS+=("✗ [HTML] モーダル hidden 属性")
  fcheck "e.key === 'Escape'"        "$HTML" || ERRORS+=("✗ [HTML] Escape キーハンドラ")
  fcheck "lastFocused.focus"         "$HTML" || ERRORS+=("✗ [HTML] フォーカス復元")
  fcheck 'loading="lazy"'            "$HTML" || ERRORS+=("✗ [HTML] lazy loading")
  fcheck 'images/portfolio/'         "$HTML" || ERRORS+=("✗ [HTML] 相対画像パス")
  fcheck "setAttribute('tabindex'"   "$HTML" || ERRORS+=("✗ [HTML] tabindex設定（JS内）")
  fcheck "document.body.style.overflow" "$HTML" || ERRORS+=("✗ [HTML] body.overflow制御")
  fcheck 'data-filter="all"'         "$HTML" || ERRORS+=("✗ [HTML] data-filter=all")
  fcheck 'data-filter="land"'        "$HTML" || ERRORS+=("✗ [HTML] data-filter=land")
  fcheck 'data-filter="water"'       "$HTML" || ERRORS+=("✗ [HTML] data-filter=water")
  fcheck 'data-filter="sky"'         "$HTML" || ERRORS+=("✗ [HTML] data-filter=sky")
fi

# --------------------------------------------------
# CSS チェック
# --------------------------------------------------
if $CHECK_CSS && [ -f "$CSS" ]; then
  fcheck "--color-primary: #e8a4b8"           "$CSS" || ERRORS+=("✗ [CSS] --color-primary: #e8a4b8")
  fcheck "'Noto Serif JP'"                    "$CSS" || ERRORS+=("✗ [CSS] Noto Serif JP フォント")
  fcheck "translateY(-4px)"                   "$CSS" || ERRORS+=("✗ [CSS] カードhover translateY(-4px)")
  fcheck "border-radius-pill: 50px"           "$CSS" || ERRORS+=("✗ [CSS] pill border-radius 50px")
  fcheck "repeat(3, 1fr)"                     "$CSS" || ERRORS+=("✗ [CSS] 3列グリッド")
  fcheck "repeat(2, 1fr)"                     "$CSS" || ERRORS+=("✗ [CSS] 2列グリッド（tablet）")
  fcheck "grid-template-columns: 1fr"         "$CSS" || ERRORS+=("✗ [CSS] 1列グリッド（mobile）")
  fcheck ".filter-bar"                        "$CSS" || ERRORS+=("✗ [CSS] .filter-bar スタイル")
  fcheck ".filter-btn--active"                "$CSS" || ERRORS+=("✗ [CSS] .filter-btn--active スタイル")
  fcheck "rgba(0, 0, 0, 0.4)"                 "$CSS" || ERRORS+=("✗ [CSS] モーダル overlay rgba(0,0,0,0.4)")
  fcheck "modalScaleIn"                       "$CSS" || ERRORS+=("✗ [CSS] modalScaleIn アニメーション")
  fcheck "cardFadeIn"                         "$CSS" || ERRORS+=("✗ [CSS] cardFadeIn アニメーション")
  fcheck "rgba(0, 0, 0, 0.08) 0 2px 8px"     "$CSS" || ERRORS+=("✗ [CSS] カードhover shadow YAML sm仕様")
  fcheck "rgba(232, 164, 184"                 "$CSS" || ERRORS+=("✗ [CSS] アクセントshadow pink")
  rcheck "0\.(3|25)s"                         "$CSS" || ERRORS+=("✗ [CSS] transition 0.3s または 0.25s")
fi

# --------------------------------------------------
# 結果出力
# --------------------------------------------------
if [ ${#ERRORS[@]} -eq 0 ]; then
  echo '{"continue": true}'
  exit 0
fi

# エラー時: ブロックしてメッセージを返す
REASON="コードレビューチェック失敗 — 以下の項目を確認してください: "
for err in "${ERRORS[@]}"; do
  REASON+="$err | "
done
REASON+="詳細は /review コマンドを実行してください。"

REASON_ESC=$(printf '%s' "$REASON" | sed 's/\\/\\\\/g; s/"/\\"/g')
printf '{"decision":"block","reason":"%s"}\n' "$REASON_ESC"
exit 2

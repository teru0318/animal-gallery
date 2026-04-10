---
name: review
description: Animal Galleryポートフォリオのコードレビューを実施。デザイントークン・アクセシビリティ・レスポンシブ・モーダル仕様を全チェックしてレポートを出力する。
---

以下の手順でコードレビューを実施し、結果を表形式でレポートしてください。

## Step 1: ファイル読み込み

`index.html` と `style.css` を読み込んでください。

## Step 2: HTML チェック（12項目）

以下を1項目ずつ確認して ✓/✗ で記録してください:

1. `Noto+Serif+JP` Google Fontsの読み込みが `<head>` 内に存在するか
2. カードグリッドに `aria-live="polite"` が設定されているか
3. モーダルに `role="dialog"` と `aria-modal="true"` があるか
4. モーダルに `id="modal-close"` ボタンが存在するか
5. モーダルに `hidden` 属性があるか（初期非表示）
6. `Escape` キーでモーダルを閉じる処理があるか
7. モーダル閉じ後にフォーカスを元の要素に戻す処理（`lastFocused.focus()`等）があるか
8. 画像に `loading="lazy"` が設定されているか（動的生成含む）
9. 画像パスが相対パス（`images/portfolio/`）になっているか（絶対パス不使用）
10. カードに `tabindex="0"` と `role="button"` がJS内で設定されているか
11. モーダル開閉時に `document.body.style.overflow` を制御しているか
12. フィルターボタンに `data-filter` 属性があるか（all/land/water/sky の4種）

## Step 3: CSS チェック（15項目）

以下を1項目ずつ確認して ✓/✗ で記録してください:

1. `--color-primary: #e8a4b8` がCSS変数として定義されているか
2. フォントスタックに `'Noto Serif JP'` が含まれているか
3. カードhoverが `translateY(-4px)` を使用しているか
4. ボタンの `border-radius` 変数が `50px`（pill形状）であるか
5. 3列グリッド `repeat(3, 1fr)` が定義されているか
6. 2列レイアウト `repeat(2, 1fr)` が定義されているか（tabletブレークポイント）
7. 1列レイアウト `grid-template-columns: 1fr` が定義されているか（mobileブレークポイント）
8. `.filter-bar` スタイルが存在するか
9. `.filter-btn--active` スタイルが存在するか
10. モーダル overlayが `rgba(0, 0, 0, 0.4)` を使用しているか（YAML semantic.overlay仕様）
11. モーダルの `modalScaleIn` アニメーションが定義されているか
12. カードの `cardFadeIn` アニメーションが定義されているか
13. カードhover shadowが `rgba(0, 0, 0, 0.08) 0 2px 8px` に一致しているか（YAML shadows.sm仕様）
14. アクセントshadowに `rgba(232, 164, 184` が含まれているか（YAML shadows.accent仕様）
15. transitionに `0.3s` または `0.25s` が使用されているか

## Step 4: レポート出力

以下のフォーマットでレポートを出力してください:

```
## コードレビュー結果

### HTML チェック（12項目）
| # | 項目 | 結果 |
|---|------|------|
| 1 | Noto+Serif+JP読み込み | ✓ |
...

### CSS チェック（15項目）
| # | 項目 | 結果 |
|---|------|------|
...

### サマリー
- HTML: X/12 通過
- CSS: X/15 通過
- 要対応項目: （✗の項目を列挙）
```

✗ の項目がある場合は、修正方法を具体的に提案してください。
全項目 ✓ の場合は「全チェック通過 — デプロイ可能」と表示してください。

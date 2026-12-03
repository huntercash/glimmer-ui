# Changelog

Every release of Glimmer, newest first. The docs site shows this file at glimmer-ui.com/changelog.
Each entry is a `## version · date` heading followed by a flat list. Start a line with
`Docs:` or `Swift:` when the change is not in the web kit.

## 0.2.0 · 2026-12-03

- Swift: colours are settable. Set `Tokens.primary`, `Tokens.secondary` or any other colour once at launch, as the web does with `--gl-primary`; the button kinds follow. Needs Swift 5.10 (Xcode 15.3) or later.
- Sidebar: a column of menus that folds to a rail of icons, with search (⌘K), rows you can drag between lists, and a handle on its edge. Needs `behaviors.js`.
- Swift: `Sidebar`, the same thing in SwiftUI: bind your sections, the selection and whether it is folded.
- Menu rows can be a `<label>`, so a row can hold a toggle.
- Widget: a thick glass slab with a clear pane lifted off its top for a picture, and a caption below. `widget-tilt` lays it back in perspective.
- Swift: `Widget`, the same slab in SwiftUI, with `thickness`, `lift` and `tilted`.
- Buttons are glass now: the colour lives in an edge light round the rim instead of a solid fill, and the body follows the frost level. `btn-outline` keeps the ring without the glass; `btn-ghost` keeps neither.
- Swift: the button style matches, with `.glass(color)` plus `.success` and `.warning`. `.filled` still compiles but is deprecated.

## 0.1.0 · 2026-11-25

- First public version: glass surfaces, five frost levels, and component classes in plain CSS, usable alone or after Tailwind CSS v4.
- `charts.js`: the `<gl-chart>` element with line, area, bar, pie, donut, heatmap, candlestick, OHLC, RSI and MACD charts.
- `behaviors.js`, `glow.js` and a React wrapper for the few things CSS cannot do, all with type definitions.
- Swift: a matching SwiftUI package with the same tokens, surfaces, components and charts.
- Docs: the site at glimmer-ui.com, with one page per component and a live example on each.
- Published to npm as `@glimmer-ui-core/glimmer`.
- Swift: tagged `v0.1.0`, so the package manifest can pin a version instead of tracking `main`.

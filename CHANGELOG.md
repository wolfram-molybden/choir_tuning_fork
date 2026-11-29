# Changelog

## 2.0.1 — 2026-11-29

### English

- **New address:** the app moved to <https://wolfram-molybden.github.io/choir_pitch/>. Install from this URL. If you have the old `/choir_tuning_fork/` copy installed, uninstall it first.
- **Install reliability.** The installed app is now labelled **Камертон** (short name) so it is easy to find in the Android app drawer; the install dialog name is bilingual.
- Added explicit `prefer_related_applications: false` to the manifest.
- If the native install prompt is dismissed or does nothing, the install guide now opens automatically with troubleshooting instead of leaving you on the settings screen.
- **Troubleshooting added:** check the app drawer (Android may install the app without adding a home-screen icon), remove an old copy, or use **Chrome ⋮ → Add to Home screen** as a fallback and then the Fullscreen button.

### Русский

- **Новый адрес:** приложение переехало на <https://wolfram-molybden.github.io/choir_pitch/>. Устанавливайте с этого адреса. Если установлена старая копия с `/choir_tuning_fork/`, сначала удалите её.
- **Надёжность установки.** Установленное приложение теперь называется **«Камертон»** (короткое имя), поэтому его легче найти в панели приложений Android; имя в диалоге установки двуязычное.
- В манифест добавлено `prefer_related_applications: false`.
- Если системное окно установки закрыто или ничего не происходит, теперь автоматически открывается инструкция с диагностикой, а не остаётся экран настроек.
- **Добавлена диагностика:** проверьте панель приложений (Android может установить приложение без иконки на главном экране), удалите старую копию или используйте **Chrome ⋮ → «Добавить на главный экран»** как запасной вариант, а затем кнопку полноэкранного режима.

## 2.0.0 — 2026-11-29

### English

- **Language switch (English / Русский).** Open **Settings → Language** or tap the `EN` / `РУ` button in the header. On first launch Russian is chosen automatically when the browser is in Russian.
- **Russian note names first.** In the Russian UI notes are named with the fixed-do (French) system — до, ре, ми, фа, соль, ля, си — and the letter name (C, D, E…) is shown second. Staff labels, setlist chips, readout and the big button all follow this order.
- **Full Russian translation** of the interface, including clefs, voice ranges, key signatures, tuning and the install guide.
- **Taller staff for precise tapping.** The distance between adjacent notes is doubled (14 → 28 SVG units). Clefs, ledger lines, key signatures, labels and the active-note highlight were redrawn for the new height, roughly doubling the vertical tap area per note on a phone.
- **New app icons.** The glossy tuning-fork icon set is used in the manifest, home screen, favicon and in-app header.
- **Better narrow-phone layout:** compact header (labels collapse to icons), clef buttons reduce to symbols, accidental buttons show symbols on phones, and the big TAP/HOLD button no longer wraps awkwardly.
- **Clef, key and timbre are now dropdowns**, saving two control rows and keeping the staff in view.
- **One-screen layout:** the app is a fixed-height flex column; the staff takes all remaining space and its vertical scale is recalculated on resize/fullscreen, so it fits the phone instead of overflowing.
- **Fullscreen button** for the browser version (hidden in the installed app), plus a compact readout, setlist and bottom action button.
- **Install app** moved into Settings to leave room for fullscreen in the header.
- **Fixed:** the header install-button label now follows the selected language.
- **Fixed:** starter setlist pitches (A4, F♯4, G3, C3) now match the actual notes; the app opens on A4.

### Русский

- **Переключатель языков (English / Русский).** Откройте **Настройки → Язык** или нажмите кнопку `EN` / `РУ` в шапке. При первом запуске русский выбирается автоматически, если браузер на русском.
- **Русские названия нот — первыми.** В русском интерфейсе используется система до, ре, ми, фа, соль, ля, си; буквенные названия (C, D, E…) показываются вторыми. Так подписаны нотный стан, список первых нот, крупная нота и большая кнопка.
- **Полный перевод интерфейса:** ключи, диапазоны голосов, тональности, настройка строя и инструкция по установке.
- **Нотный стан стал выше ради точного попадания.** Расстояние между соседними нотами увеличено вдвое (14 → 28 единиц SVG). Ключи, добавочные линейки, знаки при ключе, подписи и подсветка активной ноты перерисованы под новую высоту — вертикальная зона попадания на телефоне выросла примерно вдвое.
- **Новые иконки приложения.** Глянцевый камертон используется в манифесте, на главном экране, в favicon и в шапке приложения.
- **Улучшена вёрстка для узких телефонов:** компактная шапка (подписи сворачиваются в иконки), ключи-символы, знаки альтерации символами, большая кнопка ТАП/ДЕРЖАТЬ больше не разваливается.
- **Ключ, тональность и тембр теперь выпадающие списки** — экономит две строки управления и оставляет стан на экране.
- **Одноэкранная вёрстка:** приложение занимает фиксированную высоту, стан забирает всё свободное место, а его вертикальный масштаб пересчитывается при изменении размера/полноэкранном режиме.
- **Кнопка полноэкранного режима** для браузерной версии (в установленном приложении скрыта), компактные чтение ноты, список и нижняя кнопка.
- **Установка приложения** перенесена в настройки, чтобы освободить место для полноэкранной кнопки.
- **Исправлено:** подпись кнопки установки теперь переводится вместе с интерфейсом.
- **Исправлено:** стартовые ноты списка (A4, F♯4, G3, C3) теперь соответствуют реальным нотам; приложение открывается на A4.

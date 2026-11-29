# Changelog

## 2.0.1 — 2026-11-29

### English

- **Theme follows the system by default.** A small **System / Light / Dark** selector was added to Settings; the header sun/moon button still toggles quickly and stores a manual choice.
- **Language follows the system by default.** English is used for every system language except Russian; Russian is selected only when the system language is Russian. Manual English/Russian choices persist, and **System** in Settings resets to automatic.
- Existing settings are migrated: a saved manual language that differs from the system is kept; the theme starts from the system preference on the first launch of this version.
- The repository and install URL are restored to <https://wolfram-molybden.github.io/choir_tuning_fork/>.

### Русский

- **Тема теперь следует системной по умолчанию.** В настройках добавлен выбор **Системная / Светлая / Тёмная**; кнопка солнца/луны в шапке по-прежнему переключает тему и запоминает ручной выбор.
- **Язык теперь следует системному по умолчанию.** Английский используется для всех системных языков, кроме русского; русский выбирается только при русском системном языке. Ручной выбор сохраняется, а пункт **«Системный»** в настройках возвращает автоматический режим.
- Существующие настройки переносятся: сохранённый ручной язык, отличающийся от системного, сохраняется; тема при первом запуске этой версии берётся из системных настроек.
- Адрес репозитория и установки возвращён на <https://wolfram-molybden.github.io/choir_tuning_fork/>.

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

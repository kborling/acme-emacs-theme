# Acme Theme

A light Emacs theme with an old-school vibe, inspired by the Acme and Sam editors from Plan 9. It covers a wide range of packages, and its text colors meet WCAG AA contrast.

This is a maintained fork of [Ian Y.E. Pan's acme-emacs-theme](https://github.com/ianpan870102/acme-emacs-theme), which was itself modified from [John Louis Del Rosario's plan9-theme](https://github.com/john2x/plan9-theme.el). All credit for the original design goes to them.

## Screenshots

![Acme theme: C and a diff side by side, with the tab bar](./screenshots/code.png)

![Acme theme: Org notes beside dired](./screenshots/org.png)

## Install

The `acme-theme` package on MELPA is the original upstream version, without this fork's changes. To use this fork, install it from source (Emacs 29+ for `:vc`):

```elisp
(use-package acme-theme
  :vc (:url "https://github.com/kborling/acme-emacs-theme" :rev :newest)
  :config (load-theme 'acme t))
```

Requires Emacs 28.1 or later.

## Options

```elisp
(setq acme-theme-black-fg t)   ; pure black foreground instead of dark gray
```

Set it before loading the theme.

## Supported Packages

Core: font-lock (including tree-sitter faces), mode-line, header-line, fringe, line numbers, isearch, diff-mode, ediff, smerge, dired, dired+, eshell, compilation, flymake, flyspell, show-paren, widgets and Customize

Completion: corfu, vertico, orderless, marginalia, consult, embark, completion-preview, icomplete, ido, company, ivy, swiper, helm

Org: org-mode, org-agenda, org-habit, org-modern, org-ref

Development: eglot, lsp-mode, flycheck, magit, transient, vc-dir, vc-annotate, log-view, diff-hl, git-gutter, which-key, js2-mode, web-mode, clojure-mode, ledger

Terminal: term, ansi-color, eat, vterm

UI: tab-bar, tab-line, outline, rainbow-delimiters, hl-todo, hl-line, highlight-symbol, highlight-numbers, indent-guide, fill-column-indicator, which-func, smart-mode-line, powerline, spaceline, nano

Apps: mu4e, notmuch, gnus, message, erc, elfeed, shr/eww, deft, gptel, deadgrep, helpful

Misc: sly, slime, anzu, flx, origami, paren-face, yascroll, bookmark, eldoc

## Accessibility

Text colors meet the WCAG AA contrast ratio (4.5:1) on every background the theme uses. Compared with the original:

| Color   | Original  | Now       | Used for                                         |
|---------|-----------|-----------|--------------------------------------------------|
| fg-dark | `#988D6D` | `#605844` | inactive tabs, shadow text, magit context         |
| fg-alt  | `#B8B09A` | `#6E654D` | disabled items, Org block delimiters              |
| yellow  | `#888838` | `#68682B` | doc strings, warnings, annotations, Org TODO      |

## The original Acme editor

Sam has a similar color scheme.

![The original Acme editor](./screenshots/acme-og.png)

## License

Copyright © 2020-2021 Ian Y.E. Pan\
Copyright © 2026 Kevin Borling (fork modifications)

This program is free software: you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation, either version 3 of the License, or (at
your option) any later version.

This program is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU
General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program. If not, see https://www.gnu.org/licenses/.

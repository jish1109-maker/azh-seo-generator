#!/bin/sh
# index.html(아티팩트 원본)을 GitHub Pages용 완전한 HTML 문서로 감싸 docs/index.html을 만든다.
# 아티팩트를 고친 뒤 이 스크립트를 다시 실행하고 커밋하면 Pages도 갱신된다.
set -e
cd "$(dirname "$0")"
mkdir -p docs
{
  printf '%s' '<!doctype html><html lang="ko"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">'
  printf '%s' '<style>:root{color-scheme:light;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}body{margin:0;font:14px system-ui,sans-serif}img{max-width:100%}[hidden]{display:none!important}</style>'
  printf '%s\n' '</head><body>'
  cat index.html
  printf '\n%s\n' '</body></html>'
} > docs/index.html
touch docs/.nojekyll
echo "docs/index.html updated"

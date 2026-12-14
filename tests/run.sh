#!/bin/sh
# Compile every case and compare the rendered text with tests/expected/.
# `sh tests/run.sh --update` rewrites the expected files; read the diff.
set -u
cd "$(dirname "$0")/.." || exit 1
out=$(mktemp -d) || exit 1
trap 'rm -rf "$out"' EXIT
# Expose this checkout as the local package the cases import.
mkdir -p "$out/packages/preview/smooth-pandoc"
ln -s "$PWD" "$out/packages/preview/smooth-pandoc/0.1.0"
export TYPST_PACKAGE_PATH="$out/packages"
fail=0

# Cases run side by side, one per core unless JOBS says otherwise. Each writes
# to its own log, and `finish` prints the logs in the order the cases started.
slots=${JOBS:-$(getconf _NPROCESSORS_ONLN)}
mkfifo "$out/slots" || exit 1
exec 3<>"$out/slots"
i=0
while [ "$i" -lt "$slots" ]; do echo >&3; i=$((i + 1)); done
queued=1000

spawn() { # command...
  read -r _ <&3
  queued=$((queued + 1))
  ( fail=0; "$@"; [ "$fail" = 0 ] || : >"$out/$queued.failed"; echo >&3 ) >"$out/$queued.log" 2>&1 &
}

finish() {
  wait
  cat "$out"/[0-9]*.log
  for marker in "$out"/*.failed; do [ -e "$marker" ] && fail=1; done
}

compile() { # name, source, extra args
  name=$1 source=$2
  shift 2
  if ! typst compile --root . "$@" "$source" "$out/$name.pdf" 2>"$out/$name.err" || [ -s "$out/$name.err" ]; then
    echo "FAIL $name"; cat "$out/$name.err"; fail=1; return 1
  fi
}

golden() { # name, source, extra args
  compile "$@" || return
  pdftotext -layout "$out/$1.pdf" "$out/$1.txt"
  if [ "${UPDATE:-}" = 1 ]; then cp "$out/$1.txt" "tests/expected/$1.txt"
  elif diff -u "tests/expected/$1.txt" "$out/$1.txt"; then echo "ok   $1"
  else echo "FAIL $1"; fail=1
  fi
}

[ "${1:-}" = --update ] && UPDATE=1

passes() { compile "$@" && echo "ok   $1"; }
spawn passes unit tests/cases/unit.typ
for style in apsa ieee chicago-notes apa nature; do
  spawn golden "features-$style" tests/cases/features.typ --input "style=$style"
  spawn golden "native-$style" tests/cases/native.typ --input "style=$style"
  spawn golden "bare-$style" tests/cases/bare.typ --input "style=$style"
  spawn golden "review-$style" tests/cases/review.typ --input "style=$style"
  spawn golden "grouping-$style" tests/cases/grouping.typ --input "style=$style"
done
golden setup tests/cases/setup.typ
golden builtin tests/cases/builtin.typ

rejected() { # source that must fail with its "// expect:" message
  source=$1
  name=$(basename "$source" .typ)
  expected=$(sed -n 's|^// expect: ||p' "$source")
  if typst compile --root . "$source" "$out/$name.pdf" 2>"$out/$name.err"; then
    echo "FAIL $name: compiled"; fail=1
  elif grep -qF "$expected" "$out/$name.err"; then echo "ok   $name"
  else echo "FAIL $name"; cat "$out/$name.err"; fail=1
  fi
}

for source in tests/cases/error-*.typ; do spawn rejected "$source"; done
finish
exit $fail

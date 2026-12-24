#!/usr/bin/env bash
# ScrollCore must stay portable even inside platform conditionals.
set -eu
cd "$(dirname "$0")/.."
test -d Sources/ScrollCore
bad=0
while IFS= read -r -d '' file; do
    if grep -nE '(^|[[:space:];])import[[:space:]]+(class |struct |func |enum |protocol |var |let |typealias )?(AppKit|IOKit|SwiftUI|Cocoa)([^[:alnum:]_]|$)' "$file"; then
        echo "Move platform dependencies out of $file" >&2
        bad=1
    fi
done < <(find Sources/ScrollCore -name '*.swift' -print0)
exit "$bad"

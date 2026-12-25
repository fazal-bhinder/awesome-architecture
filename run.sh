npm i -g pnpm@10 >/dev/null 2>&1; pnpm install --frozen-lockfile > /tmp/i.log 2>&1 || { tail -20 /tmp/i.log; exit 1; }
if [ $SHARD = 1 ]; then git checkout -q HEAD~1 -- .preview-v2; echo OLD CODE; node --test scripts/reader-toc-focus.test.mjs 2>&1 | grep -E "^not ok|^✖|^# (pass|fail)|ℹ (pass|fail)" || true; exit; fi
pnpm docs:check 2>&1 | tail -5; node --test scripts/*.test.mjs 2>&1 | grep -E "✖|ℹ (pass|fail)|^# (pass|fail)|^not ok"; GITHUB_PAGES=true pnpm docs:build 2>&1 | tail -6

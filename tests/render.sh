#!/usr/bin/env bash
# Render each stack (or the ones named) into a scratch repo and run its own gates.
# PROJECT_SETUP may point at project-setup's project_setup.py to add its verify.
set -euo pipefail
# A pre-push hook binds Git to the outer repo; Copier renders into scratch repos.
git_local_env="$(git rev-parse --local-env-vars)"
while IFS= read -r name; do [ -z "$name" ] || unset "$name"; done <<< "$git_local_env"
# The hook also exports GIT_EXEC_PATH, which the git a stack's setup runs refuses to inherit.
unset GIT_EXEC_PATH
template="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
stacks=("$@")
[ ${#stacks[@]} -gt 0 ] || mapfile -t stacks < <(cd "$template" && for d in */; do [ -e "$d{{ _copier_conf.answers_file }}.jinja" ] && echo "${d%/}"; done)
work="$(mktemp -d)"
[ -n "${KEEP:-}" ] && echo "work: $work" || trap 'rm -rf "$work"' EXIT
for stack in "${stacks[@]}"; do
  echo "== $stack"
  creator="$(python3 -c 'import sys, tomllib; print(tomllib.load(open(sys.argv[1], "rb")).get(sys.argv[2], {}).get("run", ""))' "$template/creators.toml" "$stack")"
  if [ -n "$creator" ]; then
    (cd "$work" && sh -c "${creator//\{dir\}/$stack-demo}" >/dev/null)
  fi
  copier copy --quiet --defaults --trust --overwrite --vcs-ref HEAD \
    --data stack="$stack" --data description="Render test" "$template" "$work/$stack-demo"
  (
    cd "$work/$stack-demo"
    git rev-parse --git-dir >/dev/null 2>&1 || git init -q -b main
    mise trust -q .config/mise/conf.d/stack.toml
    mise trust -q mise.toml
    export CI=1
    test ! -e CLAUDE.md
    test ! -e mise.lock
    # A DDEV stack leaves containers and a global project entry behind; a failed cleanup fails the render.
    [ ! -d .ddev ] || trap 'rc=$?; mise exec -- ddev delete --omit-snapshot --yes >/dev/null || { echo "ddev cleanup failed: $stack" >&2; rc=1; }; exit $rc' EXIT
    mise run setup >/dev/null
    git add -A
    mise run check
    # An unparsed external payload must fail the type gate.
    if [ -e src/external-data.d.ts ]; then
      printf 'export function nameOf(raw: string): string {\n  const data = JSON.parse(raw);\n  return data.name;\n}\n' > src/unparsed-probe.ts
      if mise run check > "$work/probe.log" 2>&1; then echo "unparsed payload passed check: $stack" >&2; exit 1; fi
      grep -q 18046 "$work/probe.log" || { cat "$work/probe.log" >&2; echo "check failed for another reason: $stack" >&2; exit 1; }
      rm src/unparsed-probe.ts
    fi
    mise run test
    if mise tasks --json | grep -q '"name": "e2e"'; then mise run e2e; fi
    if mise tasks --json | grep -q '"name": "storybook-build"'; then mise run storybook-build >/dev/null; fi
    python3 .agents/stack/check --structure
    test -x .agents/stack/check
    if [ -n "${PROJECT_SETUP:-}" ]; then
      python3 "$PROJECT_SETUP" . --mode verify --format human
    fi
  )
done
echo "stacks render: PASS (${stacks[*]})"

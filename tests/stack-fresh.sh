#!/usr/bin/env bash
# The weekly stack-fresh rules: it installs today's tools, an outdated tool only warns,
# and an outdated breacan or a project behind the template still fails.
set -euo pipefail
# A pre-push hook exports its repository bindings; scratch Git commands must discover their own .git.
git_local_env="$(git rev-parse --local-env-vars)"
while IFS= read -r name; do [ -z "$name" ] || unset "$name"; done <<< "$git_local_env"
template="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
copier_bin="$(cd "$template" && mise which copier)"
work="$(mktemp -d)"
export TMPDIR="$work"
trap 'rm -rf "$work"' EXIT
mkdir "$work/template" "$work/bin"
tar -C "$template" --exclude=./.git -cf - . | tar -C "$work/template" -xf -
cd "$work/template"
git init -q -b main
git add -A && git -c user.email=t@t -c user.name=t commit -qm "chore: 🔧 working tree"
git tag v900.0.0
"$copier_bin" copy --quiet --defaults --trust --vcs-ref v900.0.0 --data stack=python --data description="Fresh test" "$work/template" "$work/project"
cd "$work/project"
git init -q -b main

# A cached tool binary satisfies `latest`, so the scheduled run would measure the cache.
grep -A2 'jdx/mise-action@' .github/workflows/stack-fresh.yml | grep -qx ' *cache: false' \
  || { echo "stack-fresh restores cached tools" >&2; exit 1; }

# Stand in for mise so a chosen tool is outdated without depending on upstream releases.
outdated() {
  printf '#!/bin/sh\necho %s\n' "'{\"$1\": {\"current\": \"1.0.0\", \"latest\": \"1.0.1\"}}'" > "$work/bin/mise"
  chmod +x "$work/bin/mise"
}
export PATH="$work/bin:$PATH"

# An outdated tool warns and passes, with a workflow annotation on GitHub.
outdated uv
GITHUB_ACTIONS=true python3 .agents/stack/check > "$work/ci.txt" || { cat "$work/ci.txt"; echo "an outdated tool failed the check" >&2; exit 1; }
grep -qx "::warning::tool-behind: uv 1.0.0 → 1.0.1: run mise upgrade" "$work/ci.txt"
env -u GITHUB_ACTIONS python3 .agents/stack/check > "$work/local.txt"
grep -qx -- "- tool-behind: uv 1.0.0 → 1.0.1: run mise upgrade (warning)" "$work/local.txt"

# An outdated breacan is drift from the design system, so it still fails.
outdated github:kickinrad/breacan
if GITHUB_ACTIONS=true python3 .agents/stack/check > "$work/breacan.txt"; then echo "check passed with breacan behind" >&2; exit 1; fi
grep -qx -- "- tool-behind: github:kickinrad/breacan 1.0.0 → 1.0.1: run mise upgrade" "$work/breacan.txt"

# template-behind still fails, with the tool warning alongside it.
outdated uv
git -C "$work/template" tag v900.0.1
if python3 .agents/stack/check > "$work/behind.txt"; then echo "check passed while a release behind" >&2; exit 1; fi
grep -q "template-behind: stack template v900.0.0 → v900.0.1" "$work/behind.txt"
echo "stacks stack-fresh: PASS"

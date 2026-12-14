#!/usr/bin/env bash
# A library stack adds release-please only when it publishes, starting at 0.x;
# on python, a release must also bump the project's version in uv.lock.
set -euo pipefail
git_local_env="$(git rev-parse --local-env-vars)"
while IFS= read -r name; do [ -z "$name" ] || unset "$name"; done <<< "$git_local_env"
template="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
files=(release-please-config.json .release-please-manifest.json .github/workflows/release.yml)
for stack in bun-lib python; do
  for publishes in true false; do
    dir="$work/$stack-$publishes"
    copier copy --quiet --defaults --trust --overwrite --vcs-ref HEAD --skip-tasks \
      --data stack="$stack" --data publishes="$publishes" --data samples=false "$template" "$dir"
    for f in "${files[@]}"; do
      if [ "$publishes" = true ]; then test -s "$dir/$f"; else test ! -e "$dir/$f"; fi
    done
    if [ "$publishes" = true ]; then
      python3 -c 'import json, sys; c = json.load(open(sys.argv[1])); assert c["bump-minor-pre-major"] is True; assert json.load(open(sys.argv[2])) == {".": "0.1.0"}' \
        "$dir/release-please-config.json" "$dir/.release-please-manifest.json"
    fi
  done
done
# Lock the python project, then bump its extra-files with release-please's own updater.
project="$work/python-true"
(cd "$work" && bun add --silent release-please)
(cd "$project" && uv lock --quiet)
NODE_PATH="$work/node_modules" node - "$project" <<'JS'
const fs = require("node:fs");
const { GenericToml } = require("release-please/build/src/updaters/generic-toml.js");
const project = process.argv[2];
const config = JSON.parse(fs.readFileSync(`${project}/release-please-config.json`, "utf8"));
for (const file of config.packages["."]["extra-files"]) {
  const path = `${project}/${file.path}`;
  const updater = new GenericToml(file.jsonpath, { toString: () => "0.2.0" });
  fs.writeFileSync(path, updater.updateContent(fs.readFileSync(path, "utf8")));
}
JS
python3 -c 'import sys, tomllib; lock = tomllib.load(open(sys.argv[1], "rb")); got = [p["version"] for p in lock["package"] if p["name"] == "python-true"]; assert got == ["0.2.0"], f"uv.lock not bumped: {got}"' \
  "$project/uv.lock"
echo "stacks publishes: PASS"

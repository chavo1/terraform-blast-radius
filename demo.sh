#!/usr/bin/env bash
# Shows a rename failing the delete policy, then passing once a moved block exists.
# Works in a temporary folder and creates no cloud resources.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cd "$work"

check() {
  tofu plan -no-color -out=tfplan | grep '^Plan:' || echo "Plan: nothing to add, change or destroy."
  tofu show -json tfplan > plan.json
  conftest test --policy "$here/policy" plan.json
}

echo "== 1. Create the original resource"
cp "$here/before/main.tf" .
tofu init -no-color > /dev/null
tofu apply -no-color -auto-approve > /dev/null

echo "== 2. Rename it without a moved block (the policy should refuse)"
cp "$here/after/main.tf" .
if check; then
  echo "The policy did not catch the delete." >&2
  exit 1
fi

echo "== 3. Add the moved block (the policy should pass)"
cp "$here/after/moved.tf" .
check
echo "Done."

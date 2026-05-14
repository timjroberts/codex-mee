#!/usr/bin/env bash

set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  setup-conversations.sh [github-id] [remote-url]

Creates a per-user orphan branch named conversations/<github-id> in the remote
repository and wires .aimee/memory/raw/conversations to it as a local-only git
submodule in the current repository checkout.

Notes:
- This setup is intentionally local-only.
- The script creates the orphan branch in a temporary clone, not in your active
  checkout.
- The script leaves local, uncommitted changes in .gitmodules so the submodule
  stays local to this checkout.
- If github-id is omitted, the script tries to resolve it from:
  gh auth status --json hosts --jq ".hosts.[].[].login"
EOF
}

fail() {
  printf 'Error: %s\n' "$1" >&2
  exit 1
}

cleanup() {
  if [[ -n "${TMP_DIR:-}" && -d "${TMP_DIR}" ]]; then
    rm -rf "${TMP_DIR}"
  fi
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

resolve_github_id() {
  local raw_output

  if ! command -v gh >/dev/null 2>&1; then
    return 1
  fi

  raw_output="$(gh auth status --json hosts --jq '.hosts.[].[].login' 2>/dev/null || true)"
  raw_output="$(printf '%s\n' "${raw_output}" | awk 'NF' | sort -u)"

  if [[ -z "${raw_output}" ]]; then
    return 1
  fi

  if [[ "$(printf '%s\n' "${raw_output}" | wc -l | tr -d ' ')" != "1" ]]; then
    return 1
  fi

  printf '%s\n' "${raw_output}"
}

if [[ $# -gt 2 ]]; then
  usage >&2
  exit 1
fi

GITHUB_ID="${1:-}"
REMOTE_URL="${2:-}"

if [[ -z "${GITHUB_ID}" ]]; then
  GITHUB_ID="$(resolve_github_id || true)"
fi

if [[ -z "${GITHUB_ID}" ]]; then
  fail "could not resolve github-id automatically; pass it explicitly"
fi

BRANCH="conversations/${GITHUB_ID}"
SUBMODULE_PATH=".aimee/memory/raw/conversations"

if ! [[ "${GITHUB_ID}" =~ ^[A-Za-z0-9._-]+$ ]]; then
  fail "github-id must match [A-Za-z0-9._-]+"
fi

REPO_ROOT="$(git rev-parse --show-toplevel 2>/dev/null)" || fail "run this inside a git repository"
cd "${REPO_ROOT}"

if [[ -z "${REMOTE_URL}" ]]; then
  REMOTE_URL="$(git remote get-url origin 2>/dev/null)" || fail "could not determine origin remote URL"
fi

if [[ -e "${SUBMODULE_PATH}" ]]; then
  fail "${SUBMODULE_PATH} already exists; validate it manually before rerunning setup"
fi

if [[ -f ".gitmodules" ]] && git config -f .gitmodules --get-regexp '^submodule\..*\.path$' 2>/dev/null | grep -Fq "${SUBMODULE_PATH}"; then
  fail ".gitmodules already contains an entry for ${SUBMODULE_PATH}"
fi

if ! git diff --quiet -- .gitmodules; then
  fail ".gitmodules has local changes; commit or stash them before running setup"
fi

TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/conversations-submodule.XXXXXX")"
trap cleanup EXIT

printf 'Creating orphan branch %s in a temporary clone...\n' "${BRANCH}"
git clone --quiet "${REMOTE_URL}" "${TMP_DIR}/repo"

pushd "${TMP_DIR}/repo" >/dev/null

if git ls-remote --exit-code --heads origin "${BRANCH}" >/dev/null 2>&1; then
  fail "remote branch ${BRANCH} already exists"
fi

git checkout --quiet --orphan "${BRANCH}"
git rm -rf --quiet . >/dev/null 2>&1 || true
git clean -fdqx

DESCRIPTION="Folder for AI agent conversations held with ${GITHUB_ID}."
printf '%s\n' "${DESCRIPTION}" > .gitkeep
git add .gitkeep
git commit -m "Initialize conversation branch for '${GITHUB_ID}'"
git push origin "${BRANCH}"

popd >/dev/null

mkdir -p "$(dirname "${SUBMODULE_PATH}")"

printf 'Adding local-only submodule at %s...\n' "${SUBMODULE_PATH}"
git submodule add -b "${BRANCH}" "${REMOTE_URL}" "${SUBMODULE_PATH}"

if git rev-parse --verify --quiet HEAD >/dev/null; then
  git restore --staged .gitmodules "${SUBMODULE_PATH}"
else
  git rm --cached --quiet -f "${SUBMODULE_PATH}" >/dev/null 2>&1 || true
  git rm --cached --quiet -f .gitmodules >/dev/null 2>&1 || true
fi

cat <<EOF
Conversation submodule setup complete.

Branch created:
  ${BRANCH}

Submodule path:
  ${SUBMODULE_PATH}

Important:
- This setup is intentionally local-only and should not be committed on the main branch.
- .gitmodules now has local modifications in this checkout.
- Validate with:
    git submodule status -- ${SUBMODULE_PATH}
EOF

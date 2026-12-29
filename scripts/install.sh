#!/usr/bin/env bash
set -euo pipefail

# Install skillsforyou skills into one or more coding agent skill directories.

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_SRC="${REPO_ROOT}/skills"

TARGET_DIR=""
AGENT="agents"
SYMLINK=false
DRY_RUN=false
LIST_ONLY=false
SKILLS=()

usage() {
  cat <<'EOF'
Usage: ./scripts/install.sh [options] [skill ...]

Options:
  -a, --agent <name>    Target agent preset: agents (default), claude, codex,
                        cursor, gemini, or all
  -t, --target <dir>    Custom target directory (overrides --agent)
  -s, --symlink         Symlink skills instead of copying (easy git pull updates)
  -n, --dry-run         Show what would be installed without making changes
  -l, --list            List available skills and exit
  -h, --help            Show this help message

Examples:
  ./scripts/install.sh
  ./scripts/install.sh --agent claude
  ./scripts/install.sh --agent all --symlink
  ./scripts/install.sh --target ~/my-skills repo-recon diff-minimalist
EOF
}

list_available_skills() {
  for dir in "${SKILLS_SRC}"/*; do
    [[ -d "${dir}" && -f "${dir}/SKILL.md" ]] || continue
    local name
    name="$(basename "${dir}")"
    [[ "${name}" == _* ]] && continue
    echo "${name}"
  done
}

resolve_agent_dirs() {
  case "$1" in
    agents) echo "${HOME}/.agents/skills" ;;
    claude) echo "${HOME}/.claude/skills" ;;
    codex)  echo "${HOME}/.codex/skills" ;;
    cursor) echo "${HOME}/.cursor/skills" ;;
    gemini) echo "${HOME}/.gemini/skills" ;;
    all)
      echo "${HOME}/.agents/skills"
      echo "${HOME}/.claude/skills"
      echo "${HOME}/.codex/skills"
      echo "${HOME}/.cursor/skills"
      echo "${HOME}/.gemini/skills"
      ;;
    *)
      echo "Unknown agent preset: $1" >&2
      echo "Valid presets: agents, claude, codex, cursor, gemini, all" >&2
      exit 1
      ;;
  esac
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -a|--agent)
      AGENT="${2:-}"
      shift 2
      ;;
    -t|--target)
      TARGET_DIR="${2:-}"
      shift 2
      ;;
    -s|--symlink)
      SYMLINK=true
      shift
      ;;
    -n|--dry-run)
      DRY_RUN=true
      shift
      ;;
    -l|--list)
      LIST_ONLY=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      while [[ $# -gt 0 ]]; do
        SKILLS+=("$1")
        shift
      done
      ;;
    -*)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
    *)
      SKILLS+=("$1")
      shift
      ;;
  esac
done

if [[ "${LIST_ONLY}" == true ]]; then
  list_available_skills
  exit 0
fi

if [[ ${#SKILLS[@]} -eq 0 ]]; then
  while IFS= read -r skill; do
    [[ -n "${skill}" ]] && SKILLS+=("${skill}")
  done < <(list_available_skills)
fi

TARGETS=()
if [[ -n "${TARGET_DIR}" ]]; then
  TARGETS+=("${TARGET_DIR}")
else
  while IFS= read -r dir; do
    [[ -n "${dir}" ]] && TARGETS+=("${dir}")
  done < <(resolve_agent_dirs "${AGENT}")
fi

install_one() {
  local target="$1"
  local name="$2"
  local src="${SKILLS_SRC}/${name}"
  local dest="${target}/${name}"

  if [[ ! -d "${src}" || ! -f "${src}/SKILL.md" ]]; then
    echo "Skipping '${name}': not found in ${SKILLS_SRC}" >&2
    return 1
  fi

  if [[ "${DRY_RUN}" == true ]]; then
    if [[ "${SYMLINK}" == true ]]; then
      echo "[dry-run] symlink ${name} -> ${dest}"
    else
      echo "[dry-run] copy ${name} -> ${dest}"
    fi
    return 0
  fi

  mkdir -p "${target}"
  rm -rf "${dest}"
  if [[ "${SYMLINK}" == true ]]; then
    ln -s "${src}" "${dest}"
    echo "Linked ${name} -> ${dest}"
  else
    cp -R "${src}" "${dest}"
    echo "Installed ${name} -> ${dest}"
  fi
}

status=0
for target in "${TARGETS[@]}"; do
  for skill in "${SKILLS[@]}"; do
    install_one "${target}" "${skill}" || status=1
  done
done

if [[ "${DRY_RUN}" == false && ${status} -eq 0 ]]; then
  echo "Done (${#SKILLS[@]} skill(s) into ${#TARGETS[@]} directory(s))."
fi

exit ${status}

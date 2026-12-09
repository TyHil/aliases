aliases:test() {
  echo "Working"
}

aliases:update() {
  local repo_dir
  repo_dir="$(dirname "${BASH_SOURCE[0]}")"

  if [ "$(git -C "$repo_dir" branch --show-current)" != "main" ]; then
    echo "Not on main branch" >&2
    return 1
  fi

  git -C "$repo_dir" fetch origin main && git -C "$repo_dir" pull
}

git:undo() {
  git reset --soft HEAD~1
}

git:checkout() {
  local branch="$1"
  if [ -z "$branch" ]; then
    echo "Usage: git:checkout <branch>" >&2
    return 1
  fi

  git checkout "$branch" >/dev/null && git fetch >/dev/null && git status && git pull >/dev/null
}

git:merge() {
  local branch="$1"
  if [ -z "$branch" ]; then
    echo "Usage: git:merge <branch>" >&2
    return 1
  fi

  git fetch origin "${branch}:${branch}" && git merge "$branch" --no-edit
}

alias docker:update="docker compose pull && docker compose up -d"

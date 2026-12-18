function aliases:test {
  echo "Working"
}

function aliases:update {
  if ((git -C "$PSScriptRoot" branch --show-current) -ne "main") {
    throw "Not on main branch"
  }

  git -C "$PSScriptRoot" fetch origin main && git -C "$PSScriptRoot" pull
}

function git:zdiff3 {
  git config --global merge.conflictStyle zdiff3
}

function git:undo {
  git reset --soft HEAD~1
}

function git:checkout {
  param (
    [Parameter(Mandatory)]
    [string]$Branch
  )

  git checkout $Branch 1>$null && git fetch 1>$null && git status && git pull 1>$null
}

function git:merge {
  param (
    [Parameter(Mandatory)]
    [string]$Branch
  )

  git fetch origin ${Branch}:${Branch} && git merge $Branch --no-edit
}

function docker:update {
  docker compose pull && docker compose up -d
}

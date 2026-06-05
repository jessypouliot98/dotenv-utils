git-pull-dir() {
  local branch="$1"
  local dir="$2"
  local skip_diff=false
  local current_branch=$(git branch --show-current)

  if [[ "$3" == "-s" ]]; then
    skip_diff=true
  fi

  echo "📂 Current branch : $current_branch"
  echo "🔀 Source branch  : $branch"
  echo "📁 Directory      : $dir"
  echo ""

  if [ "$skip_diff" = false ]; then
    echo "=== Preview of changes ==="
    git diff HEAD "$branch" -- "$dir"
    if [ $? -ne 0 ]; then
      echo "❌ Failed to diff. Check that branch '$branch' exists and '$dir' is valid."
      return 1
    fi
    echo ""
  fi

  echo "=== Pulling '$dir' from '$branch' into '$current_branch' ==="
  git checkout "$branch" -- "$dir"
  if [ $? -ne 0 ]; then
    echo "❌ Checkout failed."
    return 1
  fi

  echo ""
  echo "✅ Done. '$dir' pulled from '$branch'. Changes are staged — review with 'git status' before committing."
}

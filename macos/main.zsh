CONFIGS_DIR="$HOME/.my-stuff/configs"

if [ -d "$CONFIGS_DIR" ]; then
  for file in "$CONFIGS_DIR"/*.zsh; do
    [ -r "$file" ] && source "$file"
  done
fi

FUNCTIONS_DIR="$HOME/.my-stuff/functions"

if [ -d "$FUNCTIONS_DIR" ]; then
  for file in "$FUNCTIONS_DIR"/*.zsh; do
    [ -r "$file" ] && source "$file"
  done
fi
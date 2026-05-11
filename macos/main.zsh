DOTENV_UTILS_DIR="$HOME/.env-utils"

CONFIGS_DIR="$DOTENV_UTILS_DIR/configs"

if [ -d "$CONFIGS_DIR" ]; then
  for file in "$CONFIGS_DIR"/*.zsh; do
    [ -r "$file" ] && source "$file"
  done
fi

FUNCTIONS_DIR="$DOTENV_UTILS_DIR/functions"

if [ -d "$FUNCTIONS_DIR" ]; then
  for file in "$FUNCTIONS_DIR"/*.zsh; do
    [ -r "$file" ] && source "$file"
  done
fi
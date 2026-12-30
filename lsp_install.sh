
#!/usr/bin/env bash
#
# MyIDE - Fedora LSP installer
# Languages: Python, JavaScript/TypeScript, Go, Rust, PHP, Java, Shell
#
# Installs tools for the current user where possible.
# Does not modify Doom Emacs configuration.

set -Eeuo pipefail

info() { printf '\n\033[1;34m[INFO]\033[0m %s\n' "$*"; }
ok()   { printf '\033[1;32m[ OK ]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[WARN]\033[0m %s\n' "$*" >&2; }
fail() { printf '\033[1;31m[FAIL]\033[0m %s\n' "$*" >&2; }

if [[ ! -f /etc/fedora-release ]]; then
    fail "This script is intended for Fedora Linux."
    exit 1
fi

if ! command -v sudo >/dev/null 2>&1; then
    fail "sudo is required."
    exit 1
fi

# User-local installation directories.
LOCAL_BIN="$HOME/.local/bin"
NPM_PREFIX="$HOME/.local/npm"
mkdir -p "$LOCAL_BIN" "$NPM_PREFIX"

export PATH="$LOCAL_BIN:$NPM_PREFIX/bin:$HOME/go/bin:$HOME/.cargo/bin:$PATH"

# Persist PATH for future terminal and Emacs sessions.
PATH_LINE='export PATH="$HOME/.local/bin:$HOME/.local/npm/bin:$HOME/go/bin:$HOME/.cargo/bin:$PATH"'
for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
    if [[ -f "$rc" ]] && ! grep -Fq "$PATH_LINE" "$rc"; then
        printf '\n# MyIDE development tools\n%s\n' "$PATH_LINE" >> "$rc"
    fi
done

info "Updating Fedora package metadata..."
sudo dnf makecache

info "Installing system dependencies..."
sudo dnf install -y \
    git curl wget unzip tar gzip \
    python3 python3-pip pipx \
    nodejs npm \
    golang \
    rustup \
    php-cli composer \
    ShellCheck \
    java-25-openjdk-devel \
    || warn "Some optional Fedora packages were unavailable. Continuing."

# Configure npm to install global packages without sudo.
info "Configuring user-local npm..."
npm config set prefix "$NPM_PREFIX"

# Python: Pyright and Ruff.
info "Installing Python language tools..."
if command -v pipx >/dev/null 2>&1; then
    pipx ensurepath || true
    pipx install --force ruff
else
    warn "pipx unavailable; install Ruff separately."
fi

npm install --global pyright

# JavaScript / TypeScript: TypeScript Language Server.
info "Installing JavaScript and TypeScript language servers..."
npm install --global \
    typescript \
    typescript-language-server

# HTML / CSS / JSON language servers.
info "Installing HTML, CSS and JSON language servers..."
npm install --global vscode-langservers-extracted

# Go: official gopls server.
info "Installing Go language server..."
if command -v go >/dev/null 2>&1; then
    go install golang.org/x/tools/gopls@latest
else
    warn "Go is not installed; skipping gopls."
fi

# Rust: rust-analyzer through rustup.
info "Installing Rust language tools..."
if command -v rustup >/dev/null 2>&1; then
    if command -v rustup-init >/dev/null 2>&1; then
        rustup-init -y --no-modify-path
    fi

    rustup toolchain install stable
    rustup default stable
    rustup component add rust-analyzer rust-src
else
    warn "rustup unavailable; install Rust and rust-analyzer manually."
fi

# PHP: Intelephense.
info "Installing PHP language server..."
npm install --global intelephense

# PHP debugging and formatting can be installed separately.
# PHPactor is an alternative PHP language server:
# composer global require phpactor/phpactor

# Shell: Bash Language Server.
info "Installing Bash language server..."
npm install --global bash-language-server

# Java: install JDTLS if Fedora provides the package.
# Current JDTLS releases may require a recent JDK.
info "Checking for Eclipse JDT Language Server..."
if sudo dnf install -y jdtls; then
    ok "JDTLS installed through Fedora."
else
    warn "No installable jdtls Fedora package found."
    warn "Install Eclipse JDTLS separately; see the notes below."
fi

# Verify commands.
info "Checking installed language servers..."

commands=(
    pyright
    ruff
    typescript-language-server
    vscode-html-language-server
    vscode-css-language-server
    vscode-json-language-server
    gopls
    rust-analyzer
    intelephense
    bash-language-server
    shellcheck
    java
)

for cmd in "${commands[@]}"; do
    if command -v "$cmd" >/dev/null 2>&1; then
        ok "$cmd: $(command -v "$cmd")"
    else
        warn "$cmd: not found in PATH"
    fi
done

info "Installation process finished."

set -eu

# JavaScript, TypeScript, CSS, HTML, JSON, Markdown, YAML
if command -v npm >/dev/null 2>&1; then
  npm install --global prettier
else
  info "Skipping Prettier: npm/Node.js not found."
fi

# Python
if command -v uv >/dev/null 2>&1; then
  uv tool install --upgrade ruff
elif command -v pipx >/dev/null 2>&1; then
  pipx upgrade ruff || pipx install ruff
else
  info "Skipping Ruff: install uv or pipx first."
fi

# Rust
if command -v rustup >/dev/null 2>&1; then
  rustup component add rustfmt
else
  info "Skipping rustfmt: rustup not found."
fi

# Shell scripts (also installs shfmt)
if command -v go >/dev/null 2>&1; then
  go install mvdan.cc/sh/v3/cmd/shfmt@latest
else
  info "Skipping shfmt: Go not found."
fi

printf '\n'
printf "Done. Restart Emacs if it was already open."

printf '\n'
printf 'Restart your terminal, then run:\n'
printf '  command -v pyright gopls rust-analyzer intelephense bash-language-server\n'
printf '\n'
printf 'Next: configure Doom Emacs and run doom sync.\n'


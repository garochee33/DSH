#!/bin/bash
# Bootstrap Quantum Trade Bot secrets into GPG-encrypted pass store.
# Run once after DSH setup to migrate keys from .env into sovereign key store.
#
# Usage: bash scripts/bootstrap-qtbot-secrets.sh
#
# After running, load secrets at runtime with:
#   export ANTHROPIC_API_KEY=$(pass dome/qtbot/anthropic-api-key)
#   export RITHMIC_USER=$(pass dome/qtbot/rithmic-user)
#   etc.

set -euo pipefail

info() { printf "  \033[36m▸\033[0m %s\n" "$*"; }
warn() { printf "  \033[33mWARN\033[0m: %s\n" "$*"; }

# Verify GPG is ready
if ! gpg --list-secret-keys 2>/dev/null | grep -q "sec"; then
    echo "No GPG key found. Run DSH setup first: bash scripts/sovereign-setup-mac.sh"
    exit 1
fi

# Verify pass is initialized
if ! pass ls &>/dev/null; then
    GPG_ID=$(gpg --list-secret-keys --with-colons 2>/dev/null | awk -F: '/^sec/{print $5}' | head -1)
    info "Initializing pass store with GPG key: $GPG_ID"
    pass init "$GPG_ID"
fi

info "Bootstrapping Quantum Trade Bot secrets into pass (dome/qtbot/...)"
echo "You will be prompted for each secret value. Press Enter to skip (leaves existing)."
echo

# ─── AI API Keys ──────────────────────────────────────────────────
echo -n "Anthropic API key (ANTHROPIC_API_KEY): "
read -rs ANTHROPIC_KEY
echo
if [ -n "$ANTHROPIC_KEY" ]; then
    echo "$ANTHROPIC_KEY" | pass insert -e dome/qtbot/anthropic-api-key
    info "Stored: dome/qtbot/anthropic-api-key"
fi

# ─── Broker Credentials ───────────────────────────────────────────
echo -n "Rithmic username (RITHMIC_USER) [blank to skip]: "
read -r RITHMIC_USER
if [ -n "$RITHMIC_USER" ]; then
    echo "$RITHMIC_USER" | pass insert -e dome/qtbot/rithmic-user
    info "Stored: dome/qtbot/rithmic-user"
fi

echo -n "Rithmic password (RITHMIC_PASS) [blank to skip]: "
read -rs RITHMIC_PASS
echo
if [ -n "$RITHMIC_PASS" ]; then
    echo "$RITHMIC_PASS" | pass insert -e dome/qtbot/rithmic-pass
    info "Stored: dome/qtbot/rithmic-pass"
fi

echo -n "MT5 account number (MT5_ACCOUNT) [blank to skip]: "
read -r MT5_ACCOUNT
if [ -n "$MT5_ACCOUNT" ]; then
    echo "$MT5_ACCOUNT" | pass insert -e dome/qtbot/mt5-account
    info "Stored: dome/qtbot/mt5-account"
fi

echo -n "MT5 password (MT5_PASS) [blank to skip]: "
read -rs MT5_PASS
echo
if [ -n "$MT5_PASS" ]; then
    echo "$MT5_PASS" | pass insert -e dome/qtbot/mt5-pass
    info "Stored: dome/qtbot/mt5-pass"
fi

# ─── DB Credentials ───────────────────────────────────────────────
echo -n "TimescaleDB password (DB_PASSWORD) [default: postgres]: "
read -rs DB_PASS
echo
DB_PASS="${DB_PASS:-postgres}"
echo "$DB_PASS" | pass insert -e dome/qtbot/db-password
info "Stored: dome/qtbot/db-password"

echo
info "All secrets stored. To load at runtime, add to your shell or .env:"
cat <<'USAGE'

  export ANTHROPIC_API_KEY=$(pass dome/qtbot/anthropic-api-key)
  export RITHMIC_USER=$(pass dome/qtbot/rithmic-user)
  export RITHMIC_PASS=$(pass dome/qtbot/rithmic-pass)
  export DB_PASSWORD=$(pass dome/qtbot/db-password)

Or use DSH's render-env.sh to pull from Keychain:
  source ~/DSH/scripts/render-env.sh

USAGE
info "Never commit .env files with real keys — use pass exclusively."

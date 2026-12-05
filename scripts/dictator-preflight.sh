#!/usr/bin/env bash
# Telegram Dictator macOS Preflight Verifier
# Catches the 2 real launch traps BEFORE booting the Debian 13 ARM64 VM:
#   Trap 1: Mac App Store Telegram (_MASReceipt) cannot pair -> requires Direct 13.2.0+
#   Trap 2: Debian 13 APFS VM halts below 8.59 GB free disk -> recommends >= 10 GB free
set -euo pipefail

PASS=0
WARN=0
FAIL=0

ok()   { printf "  [PASS] %s\n" "$1"; PASS=$((PASS + 1)); }
warn() { printf "  [WARN] %s\n" "$1"; WARN=$((WARN + 1)); }
fail() { printf "  [FAIL] %s\n" "$1"; FAIL=$((FAIL + 1)); }

echo "============================================================"
echo " Telegram Dictator — macOS Preflight Check (@MakaryProAI)"
echo "============================================================"

# 1. OS & Apple Silicon Check
if [[ "$(uname -s)" != "Darwin" ]]; then
  fail "Non-macOS host detected ($(uname -s)). Dictator requires macOS 14+."
  exit 1
fi

ARCH="$(uname -m)"
if [[ "$ARCH" == "arm64" ]]; then
  ok "Apple Silicon detected ($ARCH)"
else
  warn "Non-arm64 architecture ($ARCH). Apple Silicon is primary target."
fi

MACOS_VER="$(sw_vers -productVersion)"
MACOS_MAJOR="${MACOS_VER%%.*}"
if [[ "$MACOS_MAJOR" -ge 14 ]]; then
  ok "macOS version $MACOS_VER (>= 14.0 required)"
else
  fail "macOS version $MACOS_VER is older than macOS 14.0 (Sonoma)."
fi

# 2. Disk Space Check (Trap #2: VM halts below 8.59 GB)
AVAIL_KB="$(df -k / | awk 'NR==2 {print $4}')"
AVAIL_GB="$(awk -v kb="$AVAIL_KB" 'BEGIN {printf "%.2f", kb / 1048576.0}')"
if awk -v gb="$AVAIL_GB" 'BEGIN {exit !(gb >= 10.0)}'; then
  ok "Free disk space: ${AVAIL_GB} GB (>= 10.0 GB safe headroom; VM needs 8.59 GB)"
elif awk -v gb="$AVAIL_GB" 'BEGIN {exit !(gb >= 8.59)}'; then
  warn "Free disk space: ${AVAIL_GB} GB (tight margin above 8.59 GB VM minimum; clear to 10+ GB)"
else
  fail "TRAP #2 HIT: Only ${AVAIL_GB} GB free! Debian 13 VM halts below 8.59 GB. Clear at least 10 GB."
fi

# 3. Telegram.app Source & Version Check (Trap #1: Mac App Store fails pairing!)
TG_APP="/Applications/Telegram.app"
if [[ ! -d "$TG_APP" ]]; then
  fail "Telegram.app not found in /Applications. Download direct 13.2.0+ from https://telegram.org/dl/macos"
else
  TG_VER="$(defaults read "$TG_APP/Contents/Info" CFBundleShortVersionString 2>/dev/null || echo "unknown")"
  if [[ -e "$TG_APP/Contents/_MASReceipt/receipt" ]]; then
    fail "TRAP #1 HIT: /Applications/Telegram.app ($TG_VER) is the Mac App Store build (_MASReceipt present)!"
    echo "         App Store Telegram CANNOT pair with Dictator ('This Telegram cannot connect')."
    echo "         Fix: Install direct Telegram 13.2.0+ from https://telegram.org/dl/macos"
  else
    ok "Direct Telegram.app detected (non-App Store, version: $TG_VER)"
    if [[ "$TG_VER" != "unknown" ]]; then
      if python3 -c "import sys; v=tuple(int(x) for x in '$TG_VER'.split('.')[:3]); sys.exit(0 if v >= (13,2,0) else 1)" 2>/dev/null; then
        ok "Telegram version $TG_VER meets >= 13.2.0 requirement"
      else
        fail "Telegram version $TG_VER is older than 13.2.0. Update via https://telegram.org/dl/macos"
      fi
    fi
  fi
fi

# 4. Dictator.app & Helper MCP Binary Check
DICT_BIN="/Applications/Dictator.app/Contents/Helpers/dictator"
if [[ -x "$DICT_BIN" ]]; then
  ok "Dictator MCP helper binary ready: $DICT_BIN"
  echo ""
  echo "Next step — add Dictator MCP to Claude Code:"
  echo "  claude mcp add dictator $DICT_BIN mcp"
else
  warn "Dictator.app not installed yet. Download official DMG from https://macos.telegram.org/dictator/"
fi

echo ""
echo "============================================================"
echo " Summary: PASS=$PASS | WARN=$WARN | FAIL=$FAIL"
echo "============================================================"
if [[ "$FAIL" -gt 0 ]]; then
  exit 1
fi

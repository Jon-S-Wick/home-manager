{ pkgs, ... }:

[
  # Security & Password Management
  pkgs.bitwarden-desktop
  pkgs.bitwarden-cli
  pkgs.bitwarden-menu
  pkgs.rbw
  pkgs.pinentry-all
  pkgs.proton-vpn

  pkgs.openconnect
  pkgs.sqlite

  # VPN helper (cookie based)
  (pkgs.writeShellScriptBin "vpn-wwu" ''
    #!/usr/bin/env bash
    set -e

    echo "[vpn-wwu] Opening WWU VPN portal in Vivaldi..."
    ${pkgs.vivaldi}/bin/vivaldi "https://remotevpn.wwu.edu" >/dev/null 2>&1 &

    echo "[vpn-wwu] Complete WWU SSO/MFA login in the browser."
    echo "[vpn-wwu] After the login finishes and you're redirected, press Enter here."
    read -r

    COOKIE_DB="$HOME/.config/vivaldi/Default/Network/Cookies"
    if [ ! -f "$COOKIE_DB" ]; then
      COOKIE_DB="$HOME/.config/vivaldi/Default/Cookies"
    fi

    COOKIE=""

    if [ -f "$COOKIE_DB" ]; then
      COOKIE=$(${pkgs.sqlite}/bin/sqlite3 "file:$COOKIE_DB?mode=ro" \
        "SELECT value FROM cookies WHERE host_key LIKE '%remotevpn.wwu.edu%' AND name='acSamlv2Token' ORDER BY creation_utc DESC LIMIT 1;" 2>/dev/null || true)
    fi

    if [ -z "$COOKIE" ]; then
      echo "[vpn-wwu] Could not auto-extract acSamlv2Token from Vivaldi."
      echo "[vpn-wwu] Manually grab it: F12 -> Application -> Cookies -> https://remotevpn.wwu.edu -> acSamlv2Token"
      read -rp "[vpn-wwu] Paste acSamlv2Token: " COOKIE
    else
      echo "[vpn-wwu] Auto-extracted acSamlv2Token from Vivaldi cookies."
    fi

    echo "[vpn-wwu] Connecting with openconnect..."
    exec ${pkgs.openconnect}/bin/openconnect --protocol=anyconnect --authgroup=MFA-Split-Tunnel2 --cookie="acSamlv2Token=$COOKIE" remotevpn.wwu.edu
  '')
]

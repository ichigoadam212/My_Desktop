#!/usr/bin/env bash
set -Eeuo pipefail

mkdir -p "$HOME/.vnc"
cat > "$HOME/.vnc/xstartup" <<'EOF'
#!/usr/bin/env bash
exec /usr/local/bin/desktop-session
EOF
chmod 700 "$HOME/.vnc/xstartup"

tigervncserver :1 \
  -localhost yes \
  -SecurityTypes None \
  -geometry "${VNC_GEOMETRY:-1440x900}" \
  -depth "${VNC_DEPTH:-24}" \
  -xstartup "$HOME/.vnc/xstartup"

websockify --web=/usr/share/novnc 0.0.0.0:6080 localhost:5901 &
WEBSOCKIFY_PID=$!

cleanup() {
  kill "$WEBSOCKIFY_PID" 2>/dev/null || true
  tigervncserver -kill :1 >/dev/null 2>&1 || true
}
trap cleanup EXIT INT TERM

echo "Kali XFCE desktop is ready on port 6080."
echo "Open the forwarded private port and use /vnc.html?autoconnect=true&resize=remote"

wait "$WEBSOCKIFY_PID"

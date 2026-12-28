#!/bin/sh
# Loads the newest Dartuvo, checks it and installs it. For Debian, Ubuntu, Mint and Raspberry Pi.
# packaging/publish_update.py writes the values at the beginning.
set -eu

main() {
    version="0.15.3"
    files="https://raw.githubusercontent.com/LenFi19/bullseye-updates/v$version"

    say() { printf '%s\n' "$*"; }
    fail() { printf '\n%s\n' "$*" >&2; exit 1; }

    command -v apt-get >/dev/null && command -v dpkg >/dev/null ||
        fail "Dartuvo braucht Debian, Ubuntu, Mint oder Raspberry Pi OS. / Dartuvo needs Debian, Ubuntu, Mint or Raspberry Pi OS."
    system=$(dpkg --print-architecture)
    case "$system" in
        amd64) sum="6abbfa3502e99c2c5952d2ce2107dbfb193be5af9a87beb56d14f9d47e5c1bd6" parts="6" ;;
        arm64) sum="d0f42b69f0efbad3d4e8e48cf2a9a56c7b999ba4dd42c8e8a135db0ba35614ab" parts="6" ;;
        *) fail "Dartuvo braucht ein System mit 64 Bit, dieses hier ist $system. / Dartuvo needs a 64-bit system, this one is $system." ;;
    esac
    command -v curl >/dev/null || fail "Es fehlt curl / curl is missing: sudo apt install curl"
    administrator=""
    if [ "$(id -u)" != 0 ]; then
        command -v sudo >/dev/null || fail "Bitte als root starten. / Please run this as root."
        administrator="sudo"
    fi

    folder=$(mktemp -d)
    trap 'rm -rf "$folder"' EXIT
    # The program that installs reads the package under another name.
    chmod 755 "$folder"
    package="$folder/Dartuvo-$system.deb"
    say "Dartuvo $version ($system) wird geladen. / Loading Dartuvo $version ($system)."
    number=1
    while [ "$number" -le "$parts" ]; do
        part=$(printf '%02d' "$number")
        curl -fL --retry 3 --progress-bar "$files/Dartuvo-$system.deb.$part" >> "$package" ||
            fail "Der Download hat nicht geklappt. / The download failed."
        number=$((number + 1))
    done
    printf '%s  %s\n' "$sum" "$package" | sha256sum --check --status ||
        fail "Der Download ist beschädigt. / The download is damaged."

    $administrator apt-get update -qq || true
    $administrator apt-get install -y "$package"
    # An older version that still runs has to make room for the new one.
    service="dartuvo@$(id -un)"
    if systemctl is-active --quiet "$service" 2>/dev/null; then
        $administrator systemctl restart "$service"
    elif /opt/dartuvo/python/bin/python3 -m dartsoft.control; then
        sleep 3
        nohup dartuvo --background --quiet >/dev/null 2>&1 &
    fi
    say ""
    say "Fertig. Du findest Dartuvo im Menü, oder starte: dartuvo"
    say "Done. You find Dartuvo in the menu, or run: dartuvo"
    if grep -qs '^ENABLED=yes' /etc/ufw/ufw.conf; then
        say ""
        say "Deine Firewall ist an. Für Handy und TV / Your firewall is on. For phone and TV:"
        say "  sudo ufw allow dartuvo"
    fi
}

# In a function, so that nothing runs if only a part of this file arrived.
main "$@"

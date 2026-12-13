#!/usr/bin/env bash
# Lepas berita-pc dari direktori skill agent.
# Hanya symlink yang menunjuk ke repo ini yang dihapus; folder repo TIDAK dihapus.
set -euo pipefail

SKILL_ID="berita-pc"
REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ALL_AGENTS=false

usage() {
  cat <<'EOF'
Skill Berita PC — uninstaller

Usage:
  ./uninstall.sh             Lepas symlink dari ~/.agents/skills/berita-pc
  ./uninstall.sh --all       Lepas juga dari Claude, Codex, dan OpenCode global
  ./uninstall.sh --help      Tampilkan bantuan

Hanya symlink yang menunjuk ke folder repo ini yang dihapus.
Folder repo (~ tempat script ini berada) tidak ikut terhapus;
hapus manual bila benar-benar ingin membersihkannya.
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --all)
      ALL_AGENTS=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Opsi tidak dikenal: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

unlink_target() {
  local target="$1"
  if [[ -L "$target" ]]; then
    local current
    current="$(readlink "$target" || true)"
    if [[ "$current" == "$REPO_DIR" ]]; then
      rm -- "$target"
      echo "Terlepas: $target"
    else
      echo "Lewati $target (symlink ke tempat lain, bukan repo ini)."
    fi
  elif [[ -e "$target" ]]; then
    echo "Lewati $target (bukan symlink; tidak disentuh)."
  else
    echo "Tidak ada: $target"
  fi
}

unlink_base() {
  unlink_target "$1/$SKILL_ID"
}

if [[ -n "${SKILL_INSTALL_DIR:-}" ]]; then
  unlink_target "$SKILL_INSTALL_DIR"
else
  unlink_base "$HOME/.agents/skills"
  if $ALL_AGENTS; then
    unlink_base "$HOME/.claude/skills"
    unlink_base "$HOME/.codex/skills"
    unlink_base "$HOME/.config/opencode/skills"
  fi
fi

cat <<EOF

Selesai. Skill $SKILL_ID sudah tidak terdaftar di direktori agent di atas.
Mulai sesi agent baru (atau reload skills) agar perubahan berlaku.
Folder repo ($REPO_DIR) masih ada — hapus manual bila perlu.
EOF

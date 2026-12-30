#!/usr/bin/env sh
# One-line installer for itrb (Igris The Red Blood) on Linux/macOS:
#   curl -fsSL https://raw.githubusercontent.com/KnightShadows/The-Red-Blood/main/install.sh | sh
set -eu

REPO="KnightShadows/The-Red-Blood"
INSTALL_DIR="${HOME}/.itrb/bin"

OS="$(uname -s)"
ARCH="$(uname -m)"

case "${OS}-${ARCH}" in
  Linux-x86_64)  TARGET="linux-x86_64" ;;
  Darwin-arm64)  TARGET="macos-arm64" ;;
  *) echo "Unsupported platform: ${OS}-${ARCH}" >&2; exit 1 ;;
esac

TAG="$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest" | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -n 1)"
[ -n "$TAG" ] || { echo "Failed to resolve latest release tag." >&2; exit 1; }

ARCHIVE="itrb-${TAG}-${TARGET}.tar.gz"
BASE_URL="https://github.com/${REPO}/releases/download/${TAG}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Downloading ${ARCHIVE} (${TAG})..."
curl -fsSL "${BASE_URL}/${ARCHIVE}" -o "${TMP}/${ARCHIVE}"
curl -fsSL "${BASE_URL}/SHA256SUMS.txt" -o "${TMP}/SHA256SUMS.txt"

(
  cd "$TMP"
  grep "  ${ARCHIVE}\$" SHA256SUMS.txt > archive.sha256
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum -c archive.sha256
  else
    shasum -a 256 -c archive.sha256
  fi
)

mkdir -p "$INSTALL_DIR"
tar -xzf "${TMP}/${ARCHIVE}" -C "$TMP"
mv "${TMP}/itrb" "${INSTALL_DIR}/itrb"
chmod +x "${INSTALL_DIR}/itrb"

"${INSTALL_DIR}/itrb" version
echo "Installed to ${INSTALL_DIR}/itrb"
echo "Add to PATH: export PATH=\"${INSTALL_DIR}:\$PATH\""

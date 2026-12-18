#!/usr/bin/env bash
# Publishes a build as a GitHub release of this repository.
# Usage: ./release.sh app <version> | ./release.sh pos <version>
# Builds nothing: run the product's own build first (see README.md).
set -euo pipefail

REPO="FedeiaTech/ferrematica-releases"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"

product="${1:-}"
version="${2:-}"
if [[ -z "$product" || -z "$version" ]]; then
  echo "Usage: $0 app|pos <version>" >&2
  exit 2
fi
if ! [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Version must look like 1.2.3, got: $version" >&2
  exit 2
fi

workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT

case "$product" in
  app)
    src="$ROOT/App/build/app/outputs/flutter-apk/app-release.apk"
    [[ -f "$src" ]] || { echo "Missing $src: build the App first." >&2; exit 1; }
    asset="$workdir/ferrematica-express-$version.apk"
    cp "$src" "$asset"
    tag="app-v$version"
    title="Ferrematica Express $version"
    notes="Android app. Download the .apk on the phone and open it to install or update (keeps data and session)."
    ;;
  pos)
    src="$ROOT/SistemaGestionFerreteria/dist/SistemaGestionPyme"
    [[ -f "$src/SistemaGestionPyme.exe" ]] || { echo "Missing $src: run dist\\build-installer.bat first." >&2; exit 1; }
    if find "$src" -name 'gestion_pyme.db*' | grep -q .; then
      echo "Refusing: a gestion_pyme.db file is inside $src (it would publish business data)." >&2
      exit 1
    fi
    asset="$workdir/SistemaGestionPyme-$version.zip"
    powershell.exe -NoProfile -Command \
      "Compress-Archive -Path '$(cygpath -w "$src")' -DestinationPath '$(cygpath -w "$asset")'"
    tag="pos-v$version"
    title="Sistema de Gestión Pyme $version"
    notes="Windows point of sale. Extract the whole folder. To update, copy the .exe, app and runtime over the old ones and keep gestion_pyme.db (see README)."
    ;;
  *)
    echo "Unknown product: $product (use app or pos)" >&2
    exit 2
    ;;
esac

gh release create "$tag" "$asset" --repo "$REPO" --title "$title" --notes "$notes"

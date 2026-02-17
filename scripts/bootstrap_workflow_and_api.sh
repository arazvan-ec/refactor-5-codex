#!/usr/bin/env bash
set -euo pipefail

# Uso:
#   scripts/bootstrap_workflow_and_api.sh [DEST_DIR]
#
# Requiere:
# - python3
# - acceso de red a github.com y drive.google.com
#
# Qué hace:
# 1) Instala el plugin/workflow como skill local para Codex.
# 2) Descarga la API REST desde Google Drive.
# 3) Descomprime el artefacto en DEST_DIR/rest-api-src.

DEST_DIR="${1:-third_party}"
API_FILE_ID="1gSx5mQkHVd4Ag99MHU1mXnULmzONi8bZ"
API_ZIP="${DEST_DIR}/rest-api.zip"
API_OUT_DIR="${DEST_DIR}/rest-api-src"

mkdir -p "${DEST_DIR}"

echo "[1/3] Instalando workflow como skill para Codex..."
python3 /opt/codex/skills/.system/skill-installer/scripts/install-skill-from-github.py \
  --repo arazvan-ec/workflow \
  --path . \
  --name workflow-plugin

echo "[2/3] Descargando API REST desde Google Drive..."
if command -v gdown >/dev/null 2>&1; then
  gdown "https://drive.google.com/uc?id=${API_FILE_ID}" -O "${API_ZIP}"
else
  python3 -m pip install --user gdown
  export PATH="$HOME/.local/bin:$PATH"
  gdown "https://drive.google.com/uc?id=${API_FILE_ID}" -O "${API_ZIP}"
fi

echo "[3/3] Descomprimiendo API REST en ${API_OUT_DIR}..."
rm -rf "${API_OUT_DIR}"
mkdir -p "${API_OUT_DIR}"
unzip -q "${API_ZIP}" -d "${API_OUT_DIR}"

echo

echo "Bootstrap completado."
echo "IMPORTANTE: reinicia Codex para que detecte el skill instalado."

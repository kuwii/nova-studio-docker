#!/usr/bin/env bash

MODULE_NAME=$1

if [[ -z "${MODULE_NAME}" ]]; then
    echo "ERROR: Module name is empty."
    exit 1
fi

echo "Install module $1 ..."

ZIP_URL="${VERSION_URL}/${MODULE_NAME}.zip"
TMP_ZIP="${NOVASTUDIO_HOME}/${MODULE_NAME}.zip"
DEST_DIR="${NOVASTUDIO_HOME}/${MODULE_NAME}"
SCRIPT_NAME="${MODULE_NAME}.sh"
SCRIPT_URL="${VERSION_URL}/${SCRIPT_NAME}"
SCRIPT_PATH="${DEST_DIR}/${SCRIPT_NAME}"

# Download module package
echo "Download module package from ${ZIP_URL} to ${TMP_ZIP} ..." 
curl -s -fL -o "${TMP_ZIP}" "${ZIP_URL}"
RET=$?
if [[ ${RET} != 0 ]]; then
    echo "ERROR: Failed to download module."
    exit 1
fi

# Extract module package
echo "Extract module to ${DEST_DIR} ..."
mkdir "${DEST_DIR}"
unzip -o "${TMP_ZIP}" -d "${DEST_DIR}"
RET=$?
if [[ ${RET} != 0 ]]; then
    echo "ERROR: Failed to extract module."
    exit 1
fi
rm "${TMP_ZIP}"

# Download module script
echo "Download module script from ${SCRIPT_URL} to ${SCRIPT_PATH} ..."
curl -s -fL -o "${SCRIPT_PATH}" "${SCRIPT_URL}"
RET=$?
if [[ ${RET} != 0 ]]; then
    echo "ERROR: Failed to download module script."
    exit 1
fi
chmod +x "${SCRIPT_PATH}"


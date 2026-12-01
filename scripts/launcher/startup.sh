# Source this file before starting any GTA VI VIctory launcher, including new variants.
# This is VIctory's documented --start sequence for diagnostics builds.
# Set VICTORY_SKIP_OPENING=0 for a manual start or set VICTORY_KEYS to customize.
if [[ ${VICTORY_SKIP_OPENING:-1} == 1 && ! -v VICTORY_KEYS ]]; then
    export VICTORY_KEYS='12:Enter,16:Enter,20:Enter,24:Enter,28:Enter,32:Enter,36:Enter,40:Enter,44:Enter,48:Enter'
fi

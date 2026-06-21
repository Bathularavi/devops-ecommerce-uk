#!/bin/bash
set -euo pipefail

RED="\033[0;31m"; GREEN="\033[0;32m"; YELLOW="\033[1;33m"; RESET="\033[0m"

info()    { echo -e "${GREEN}[INFO]${RESET}  $*"; }
warn()    { echo -e "${YELLOW}[WARN]${RESET}  $*"; }
error()   { echo -e "${RED}[ERROR]${RESET} $*" >&2; exit 1; }

check_prerequisites() {
    info "Checking prerequisites..."
    local missing=()
    for tool in docker kubectl helm terraform; do
        if ! command -v "${tool}" &>/dev/null; then
            missing+=("${tool}")
        fi
    done
    if [ ${#missing[@]} -gt 0 ]; then
        error "Missing tools: ${missing[*]}"
    fi
    info "All prerequisites met ✓"
}

check_prerequisites
info "Deploy helper loaded successfully"

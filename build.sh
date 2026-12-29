#!/bin/sh
set -e
cd "$(dirname "$0")"
BLOOD_CC="${BLOOD_CC:-$HOME/.local/bin/wgpu-clang}" blood build terminal_blood.main -o bloodterm
install -m 755 bloodterm "$HOME/.local/bin/bloodterm"

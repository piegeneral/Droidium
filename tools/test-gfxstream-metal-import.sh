
#!/usr/bin/env bash
# Uses a strict fake Vulkan driver; runs without Metal on Linux and macOS.
set -euo pipefail

repo=$(cd "$(dirname "$0")/.." && pwd)
root=${GFX_DIR:-"$HOME/gfx"}
src="$root/src/gfxstream-d047a57228332d995d36600792fa9ccc26cf8ae6"
work=$(mktemp -d "${TMPDIR:-/tmp}/indroid-metal-import-test.XXXXXX")
trap 'rm -rf "$work"' EXIT

vulkan_include=()

if command -v brew >/dev/null 2>&1; then
    vulkan_include+=(-I"$(brew --prefix vulkan-headers)/include")
fi

"${CXX:-c++}" -std=c++17 -Wall -Wextra -Werror -DVK_USE_PLATFORM_METAL_EXT \
    -I"$repo/tools" \
    -I"$src/common/vulkan/include" \
    "${vulkan_include[@]}" \
    "$repo/tests/metal-image-import.cpp" -o "$work/metal-image-import"

"$work/metal-image-import"

#!/bin/bash

duet_config_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
duet_workspace="$duet_config_dir/build/workspace"

initialize_duet_workspace() (
    mkdir -p "$duet_workspace/config" || exit
    cp "$duet_config_dir/config/west.yml" "$duet_workspace/config/west.yml" || exit
    cd -- "$duet_workspace" || exit
    if [[ ! -f .west/config ]]; then
        west init -l config || exit
    fi
    west update
)

build_duet() (
    cd -- "$duet_workspace" || exit
    build_id_overlay="$duet_config_dir/build/duet-build-id.overlay"
    python3 "$duet_config_dir/scripts/duet_build_id.py" \
        "$duet_config_dir" "$duet_workspace/zmk" "$build_id_overlay" || exit
    west build -p -s zmk/app -b nice_nano@2.0.0//zmk -d "$duet_config_dir/build/duet" -- \
        -DZephyr_DIR="$duet_workspace/zephyr/share/zephyr-package/cmake" \
        -DEXTRA_DTC_OVERLAY_FILE="$build_id_overlay" \
        -DSHIELD=duet -DZMK_EXTRA_MODULES="$duet_config_dir" -DZMK_CONFIG="$duet_config_dir/config" &&
        mkdir -p "$duet_config_dir/build/artifacts" &&
        cp "$duet_config_dir/build/duet/zephyr/zmk.uf2" "$duet_config_dir/build/artifacts/duet-zmk.uf2"
)

initialize_duet_workspace

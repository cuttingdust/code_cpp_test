#!/usr/bin/env bash
set -euo pipefail

if (( $# > 1 )) || [[ -n "${1-}" && "$1" != --update-submodules ]]; then
    echo '用法：bash src/vcpkg_install.sh [--update-submodules]' >&2
    exit 2
fi

script_dir=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
cd "$script_dir"

submodule_exit=0
git -C .. submodule update --init --remote --recursive -- \
    src/third_party/json src/third_party/replxx src/third_party/indicators ||
    submodule_exit=$?
if [[ "${1-}" == --update-submodules ]]; then
    exit "$submodule_exit"
fi
if (( submodule_exit != 0 )); then
    echo '[vcpkg_install] 子模块更新失败，继续安装 vcpkg 依赖。' >&2
fi

vcpkg_command=vcpkg
if [[ -n "${VCPKG_ROOT:-}" && -x "$VCPKG_ROOT/vcpkg" ]]; then
    vcpkg_command="$VCPKG_ROOT/vcpkg"
fi
# 使用 CMake 清单模式的默认安装目录，让 update.sh 复用依赖。
"$vcpkg_command" install "--x-install-root=$script_dir/build/vcpkg_installed"
exit "$submodule_exit"

# code_cpp_test

这个仓库收录了 C++23 练习和工具，包括 STL、控制台输入输出、小游戏和视频处理示例。CMake 工程位于 `src`。

## 配置和构建

准备支持 C++23 的编译器、CMake 和 vcpkg。将 `VCPKG_ROOT` 指向 vcpkg 安装目录，项目会使用 `src/vcpkg.json` 中声明的依赖。运行视频示例前，确保 CMake 能找到 `ffmpeg`、`ffplay` 和 `ffprobe`。

在仓库根目录执行以下命令。

```text
git submodule update --init --recursive
cmake -S src -B src/build
cmake --build src/build --config Debug
```

## 常用脚本

| 用途 | Windows | Bash |
| --- | --- | --- |
| 重新配置 CMake | `src\update.bat --configure-only` | `bash src/update.sh` |
| 打开 CMake 生成的 IDE 工程 | `src\open.bat` | `bash src/open.sh` |
| 删除 `src/build` 后重新配置 | `src\clean.bat` | `bash src/clean.sh` |

Windows 下直接运行 `src\update.bat` 会先更新子模块到远端版本。通过脚本配置或打开 Visual Studio 工程时，仓库根目录的 ReSharper 团队配置会同步到生成的解决方案旁。清理脚本会一起移除 `src/build` 中的 CMake 缓存和 vcpkg 依赖。

Bash 入口可以传入 CMake 配置参数，例如 `bash src/open.sh -G Xcode`。打开工程需要生成器支持 `cmake --open`。

在仓库根目录使用 Bash 安装依赖并构建时，可按以下顺序执行。

```bash
bash src/vcpkg_install.sh && bash src/update.sh && cmake --build src/build
```

`vcpkg_install.sh` 会更新三个 Git 子模块并把依赖装进 `src/build/vcpkg_installed`，供 CMake 复用。加上 `--update-submodules` 可只更新子模块。

## 可选的稀疏检出

在 Windows 上运行 `sparse-checkout.bat` 可隐藏已跟踪的 `.sh` 文件。在 macOS 或 Linux 上运行 `bash sparse-checkout.sh` 可隐藏已跟踪的 Windows 脚本及部分二进制文件。Bash 版本支持 `--list` 查看隐藏项和 `--show 路径` 恢复指定文件。两个入口都支持 `--disable` 恢复完整检出。

无参数运行会替换当前仓库已有的稀疏检出规则。

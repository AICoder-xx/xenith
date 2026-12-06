# Third-party notices

Xenith distributes the following components with the Linux and HiveOS packages. Paths below start at the miner installation directory. The HiveOS archive places that directory under `xenith/`. The proprietary Xenith license applies to Xenith's own components. Third-party copyright notices, license grants and exceptions remain effective under their respective terms.

## Mining and verification

| Component | License and notices in the distribution |
| --- | --- |
| CUDA mining code derived from the BPM project, Pearl code and NVIDIA CUTLASS headers | The ISC notices for BPM and Pearl and the BSD-3-Clause notice for CUTLASS are reproduced in `licenses/BPM-ISC.txt` and `licenses/BPM-upstream-notices.md`. The upstream notice identifies the applicable terms for the individual components. |
| Pearl proof verification CLI and Rust dependencies | `licenses/pearl-proof-audit-NOTICES.txt` identifies the upstream revision, lists the versions and declared licenses of 127 crates and includes upstream license texts. |
| Go runtime used by the integrity launcher and the installer’s embedded decompressor | BSD-3-Clause. See `licenses/go-runtime-LICENSE`. |
| libdeflate 1.19 | MIT (Expat). See `licenses/libdeflate-1.19-COPYRIGHT.txt`. |

## System and language runtimes

| Component | License and notices in the distribution |
| --- | --- |
| CPython 3.12 and its standalone runtime | Python Software Foundation License and historical Python licenses. See `lib/python3.12/LICENSE.txt`. Individual runtime dependencies retain the terms in `licenses/python-build-standalone/`, including notices for OpenSSL, SQLite, Expat, libffi, bzip2, XZ, ncurses and zlib. |
| GCC runtime libraries `libgcc_s.so.1` and `libstdc++.so.6` | GNU GPL version 3 with the GCC Runtime Library Exception for the applicable runtime components. See `licenses/libgcc-s1-copyright.txt` and `licenses/libstdc++6-copyright.txt` for the exception and file-specific notices. |
| libxcrypt | GNU LGPL version 2.1 or later, with additional file-specific terms. See `licenses/libcrypt1-copyright.txt`. |
| LZ4 and XZ Utils / liblzma | The LZ4 library uses the BSD 2-Clause license. The XZ Utils and LZ4 package notices identify the license for each component. See `licenses/liblz4-1-copyright.txt` and `licenses/liblzma5-copyright.txt`. |
| libsodium | ISC with additional component-specific notices. See `licenses/libsodium-copyright.txt` and `licenses/libsodium23-copyright.txt`. |
| zlib and Zstandard | The zlib library uses the zlib license. The Zstandard distribution includes BSD and GPL license terms as identified in its package notices. See `licenses/zlib1g-copyright.txt`, `licenses/zstd-copyright.txt` and the corresponding standalone-runtime notices. |

## Source downloads for bundled components

The following Ubuntu source packages correspond to the listed runtime components. The source descriptor records SHA-256 digests for the upstream archive and Ubuntu packaging. The packaging archive contains the distribution patches and build rules.

| Component | Source package and version | Downloads from the Ubuntu archive |
| --- | --- | --- |
| libcrypt.so.1 | libxcrypt `1:4.4.10-10ubuntu4` | [Descriptor](https://archive.ubuntu.com/ubuntu/pool/main/libx/libxcrypt/libxcrypt_4.4.10-10ubuntu4.dsc) · [Upstream source](https://archive.ubuntu.com/ubuntu/pool/main/libx/libxcrypt/libxcrypt_4.4.10.orig.tar.xz) · [Packaging](https://archive.ubuntu.com/ubuntu/pool/main/libx/libxcrypt/libxcrypt_4.4.10-10ubuntu4.debian.tar.xz) |
| libgcc_s.so.1, libstdc++.so.6 | gcc-10 `10.5.0-1ubuntu1~20.04` | [Descriptor](https://archive.ubuntu.com/ubuntu/pool/main/g/gcc-10/gcc-10_10.5.0-1ubuntu1~20.04.dsc) · [Upstream source](https://archive.ubuntu.com/ubuntu/pool/main/g/gcc-10/gcc-10_10.5.0.orig.tar.gz) · [Packaging](https://archive.ubuntu.com/ubuntu/pool/main/g/gcc-10/gcc-10_10.5.0-1ubuntu1~20.04.debian.tar.xz) |
| zstd executable | libzstd `1.4.4+dfsg-3ubuntu0.1` | [Descriptor](https://archive.ubuntu.com/ubuntu/pool/main/libz/libzstd/libzstd_1.4.4+dfsg-3ubuntu0.1.dsc) · [Upstream source](https://archive.ubuntu.com/ubuntu/pool/main/libz/libzstd/libzstd_1.4.4+dfsg.orig.tar.xz) · [Packaging](https://archive.ubuntu.com/ubuntu/pool/main/libz/libzstd/libzstd_1.4.4+dfsg-3ubuntu0.1.debian.tar.xz) |
| liblzma.so.5 | xz-utils `5.2.4-1ubuntu1.1` | [Descriptor](https://archive.ubuntu.com/ubuntu/pool/main/x/xz-utils/xz-utils_5.2.4-1ubuntu1.1.dsc) · [Upstream source](https://archive.ubuntu.com/ubuntu/pool/main/x/xz-utils/xz-utils_5.2.4.orig.tar.xz) · [Packaging](https://archive.ubuntu.com/ubuntu/pool/main/x/xz-utils/xz-utils_5.2.4-1ubuntu1.1.debian.tar.xz) |
| liblz4.so.1 | lz4 `1.9.2-2ubuntu0.20.04.1` | [Descriptor](https://archive.ubuntu.com/ubuntu/pool/main/l/lz4/lz4_1.9.2-2ubuntu0.20.04.1.dsc) · [Upstream source](https://archive.ubuntu.com/ubuntu/pool/main/l/lz4/lz4_1.9.2.orig.tar.gz) · [Packaging](https://archive.ubuntu.com/ubuntu/pool/main/l/lz4/lz4_1.9.2-2ubuntu0.20.04.1.debian.tar.xz) |
| libsodium | libsodium `1.0.18-1` | [Descriptor](https://archive.ubuntu.com/ubuntu/pool/main/libs/libsodium/libsodium_1.0.18-1.dsc) · [Upstream source](https://archive.ubuntu.com/ubuntu/pool/main/libs/libsodium/libsodium_1.0.18.orig.tar.gz) · [Packaging](https://archive.ubuntu.com/ubuntu/pool/main/libs/libsodium/libsodium_1.0.18-1.debian.tar.xz) |
| libz.so.1 | zlib `1:1.2.11.dfsg-2ubuntu1.5` | [Descriptor](https://archive.ubuntu.com/ubuntu/pool/main/z/zlib/zlib_1.2.11.dfsg-2ubuntu1.5.dsc) · [Upstream source](https://archive.ubuntu.com/ubuntu/pool/main/z/zlib/zlib_1.2.11.dfsg.orig.tar.gz) · [Packaging](https://archive.ubuntu.com/ubuntu/pool/main/z/zlib/zlib_1.2.11.dfsg-2ubuntu1.5.debian.tar.xz) |
| libdeflate.so.0 | libdeflate `1.19-1build1.1` | [Descriptor](https://archive.ubuntu.com/ubuntu/pool/main/libd/libdeflate/libdeflate_1.19-1build1.1.dsc) · [Upstream source](https://archive.ubuntu.com/ubuntu/pool/main/libd/libdeflate/libdeflate_1.19.orig.tar.gz) · [Packaging](https://archive.ubuntu.com/ubuntu/pool/main/libd/libdeflate/libdeflate_1.19-1build1.1.debian.tar.xz) |

The packaged ELF runpath is `$ORIGIN` for `lib/libstdc++.so.6` and `$ORIGIN/../lib` for `bin/zstd`. These paths select the copies of their dependencies shipped with the miner.

The NumPy 2.5.5 wheel also bundles OpenBLAS/LAPACK and the GCC Fortran runtime within its OpenBLAS shared object. The wheel identifies libgfortran as GPL-3.0-or-later with the GCC Runtime Library Exception 3.1. The bundled OpenBLAS build reports version 0.3.34.237.2. For NumPy sources, its OpenBLAS build and the GCC library sources, see the [NumPy release files](https://pypi.org/project/numpy/2.5.5/#files), [OpenBLAS wheel release](https://pypi.org/project/scipy-openblas64/0.3.34.237.2/), [OpenBLAS wheel build repository](https://github.com/MacPython/openblas-libs) and [upstream libgfortran source tree](https://gcc.gnu.org/git/?p=gcc.git;a=tree;f=libgfortran).

## Python wheels and GPU libraries

These versions and license identifiers come from the bundled wheel metadata. Their license files are under `lib/python3.12/site-packages/`.

| Distribution | Version | License or notice |
| --- | --- | --- |
| CuPy for CUDA 12 | 14.2.0 | MIT. The wheel includes additional notices for bundled components in its `dist-info/licenses/` directory and under `cupy/_core/include/`. |
| cuda-pathfinder | 1.9.1 | Apache-2.0. See the wheel's `dist-info/licenses/LICENSE`. |
| NumPy | 2.5.5 | The wheel declares BSD-3-Clause, 0BSD, MIT, Zlib and CC0-1.0. Its `dist-info/licenses/` directory also covers bundled dependencies, including the OpenBLAS library distributed with the wheel. |
| Python blake3 | 1.0.11 | CC0-1.0 or Apache-2.0. See the wheel's `dist-info/licenses/LICENSE`. |
| NVIDIA CUDA runtime | 12.9.79 | NVIDIA proprietary CUDA license terms. See the runtime wheel's `dist-info/licenses/License.txt`. |
| NVIDIA CUDA NVRTC | 12.9.86 | NVIDIA proprietary CUDA license terms. See the NVRTC wheel's `dist-info/licenses/License.txt`. |

The package copyright files retain the upstream attributions, license notices and exceptions for their respective components.

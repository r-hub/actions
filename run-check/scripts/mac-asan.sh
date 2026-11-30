#! /bin/bash

# Use XCode 27.2 ------------------------------------------------
# CRAN's M1-SAN uses the macOS 27 SDK, its libc++ 22 reports UBSan
# errors (e.g. empty std::copy to DATAPTR() of zero-length vectors)
# that the libc++ 21 of the macOS 26 SDK does not.
sudo rm -f /Applications/Xcode.app
sudo ln -sfF /Applications/Xcode_27.2.app /Applications/Xcode.app
sudo xcode-select -s /Applications/Xcode.app

# Compile with sanitizers ---------------------------------------
mkdir -p ~/.R
cat >> ~/.R/Makevars <<EOF
CC+=-mmacos-version-min=26 -fsanitize=address,undefined
CXX+=-mmacos-version-min=26 -fsanitize=address,undefined
CXX11+=-mmacos-version-min=26 -fsanitize=address,undefined
CXX14+=-mmacos-version-min=26 -fsanitize=address,undefined
CXX17+=-mmacos-version-min=26 -fsanitize=address,undefined
CXX20+=-mmacos-version-min=26 -fsanitize=address,undefined
CXX23+=-mmacos-version-min=26 -fsanitize=address,undefined
REC_INSTALL_OPT=--dsym
EOF

# Need to patch the shell script, because these env vars --------
# do not go through a shell because of Apple security.
R=$(readlink `which R`)
CLANG_RES=$(xcrun clang -print-resource-dir)
head -1 ${R} >> /tmp/R
cat >> /tmp/R <<EOF
export DYLD_FORCE_FLAT_NAMESPACE=1
export DYLD_INSERT_LIBRARIES=${CLANG_RES}/lib/darwin/libclang_rt.asan_osx_dynamic.dylib
# Same as CRAN's M1-SAN setup
export MallocNanoZone=0
export UBSAN_OPTIONS="\${UBSAN_OPTIONS:-print_stacktrace=1}"
EOF
cat ${R} >> /tmp/R
chmod +x /tmp/R
sudo mv /tmp/R ${R}

# For debugging -------------------------------------------------
echo '#' mac-asan setup -------------------------------------------
echo which R: $(which R)
echo ASAN runtime: ${CLANG_RES}/lib/darwin/libclang_rt.asan_osx_dynamic.dylib
echo R CMD config CC: $(R CMD config CC)
echo R CMD config CXX: $(R CMD config CXX)
echo R CMD config CXX11: $(R CMD config CXX11)
echo R CMD config CXX14: $(R CMD config CXX14)
echo R CMD config CXX17: $(R CMD config CXX17)
echo R CMD config CXX20: $(R CMD config CXX20)
echo R CMD config CXX23: $(R CMD config CXX23)
echo ------------------------------------------------------------

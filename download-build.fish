#!/usr/bin/env fish
aria2c -x 16 -s 16 https://github.com/terralang/llvm-build/releases/download/llvm-18.1.8/clang+llvm-18.1.8-x86_64-linux-gnu.tar.xz
#!/usr/bin/env fish
cmake -DTERRA_ENABLE_CUDA=OFF -DCMAKE_PREFIX_PATH=$PWD/../clang+llvm-18.1.8-x86_64-linux-gnu -DCMAKE_BUILD_TYPE=Release -DLLVM_ENABLE_TERMINFO=OFF -DLLVM_ENABLE_LIBEDIT=OFF -DLLVM_ENABLE_ZLIB=OFF -DLLVM_ENABLE_LIBXML2=OFF -DLLVM_ENABLE_ASSERTIONS=OFF ..

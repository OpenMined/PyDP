#!/bin/bash
set -e # exit on error

mkdir -p build
cd build 
cmake .. -DCMAKE_BUILD_TYPE=Release -DCMAKE_CXX_STANDARD=17 -DCMAKE_CXX_STANDARD_REQUIRED=ON
make _pydp -j
mv ./src/bindings/PyDP/_pydp*so ../src/pydp/_pydp.so 

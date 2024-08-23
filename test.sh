#!/bin/bash

cd /g/g90/kambhampaty1/projects/scr/code/ior

export LD_LIBRARY_PATH=/g/g90/kambhampaty1/.local/scr-v3.1.0/install/lib:/g/g90/kambhampaty1/.local/scr-v3.1.0/install/lib64:$LD_LIBRARY_PATH
# ./configure CFLAGS="-g -vvvvv -I/g/g90/kambhampaty1/.local/scr-v3.1.0/install/include" LDFLAGS="-L/g/g90/kambhampaty1/.local/scr-v3.1.0/install/lib64 -L/g/g90/kambhampaty1/.local/scr-v3.1.0/install/lib" LIBS="-lscr"
./configure CFLAGS="-I/g/g90/kambhampaty1/.local/scr-v3.1.0/install/include" LDFLAGS="-L/g/g90/kambhampaty1/.local/scr-v3.1.0/install/lib64 -L/g/g90/kambhampaty1/.local/scr-v3.1.0/install/lib" LIBS="-lscr"

make clean
make

if [ $? -ne 0 ]; then
echo "=======  MAKE FAILED  ========"
fi
 
# cd src/
# mpirun -tv -n 32 ./ior -t 1m -b 16m -s 16
# mpirun -n 32 ./ior -t 1m -b 16m -s 16 

echo "=======  BASIC TESTS ======="
./testing/basic-tests.sh

echo "=======  COMPLEX TESTS ======="
./testing/complex-tests.sh

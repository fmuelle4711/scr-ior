#!/bin/bash

cd /g/g90/kambhampaty1/projects/scr/code/past_work/ior

export LD_LIBRARY_PATH=/g/g90/kambhampaty1/.local/scr-v3.1.0/install/lib:/g/g90/kambhampaty1/.local/scr-v3.1.0/install/lib64:$LD_LIBRARY_PATH
./configure CFLAGS="-I/g/g90/kambhampaty1/.local/scr-v3.1.0/install/include" LDFLAGS="-L/g/g90/kambhampaty1/.local/scr-v3.1.0/install/lib64 -L/g/g90/kambhampaty1/.local/scr-v3.1.0/install/lib" LIBS="-lscr"

cd src/
mpirun -n 32 ./ior -t 1m -b 16m -s 16

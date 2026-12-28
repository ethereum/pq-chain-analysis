#!/bin/bash
# RPC=<archive node> bash run.sh
cd "$(dirname "$0")" && RPC=${RPC:?an archive node} forge test -vv --threads 1

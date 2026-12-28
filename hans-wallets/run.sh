#!/bin/bash
# RPC=<Ethereum archive node> bash run.sh   (the Base test reads the public https://mainnet.base.org)
cd "$(dirname "$0")" && RPC=${RPC:?an archive node} forge test -vv --threads 1

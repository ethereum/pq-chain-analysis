D=$PWD; cd /home/user/workspace/repo/.amp/in/orb-backup/t6053b
exec uv run -q --no-project --with pyyaml --with eth-abi --with eth-utils --with 'eth-hash[pycryptodome]' python -u "$@"

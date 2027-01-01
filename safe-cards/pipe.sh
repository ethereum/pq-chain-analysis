while ! grep -q DONE /tmp/w14/sf/mk.out; do sleep 3; done
cd /home/user/workspace/repo/.amp/in/orb-backup/trust; U="uv run -q --with eth-abi,eth-account,eth-utils,eth-hash[pycryptodome]"
[ -f /tmp/w14/sf/extra.ok ] || { python3 /tmp/w14/sf/extra.py && touch /tmp/w14/sf/extra.ok; }
SW=$1 $U python3 safegen2.py $(cat $2) > $3 2>&1; echo DONE >> $3

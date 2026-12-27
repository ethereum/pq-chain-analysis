export ETH_RPC_URL=http://127.0.0.1:8546/a-d2c710a1
A=0xd2c710a1934a15ab62facacaae90f8e71f2c8543
lo=20000000; hi=26438999
while [ $((hi-lo)) -gt 1 ]; do
  m=$(((lo+hi)/2))
  c=$(cast code $A --block $m --rpc-url $ETH_RPC_URL 2>&1)
  if [ "$c" = "0x" ]; then lo=$m; else hi=$m; fi
done
echo deployed at $hi

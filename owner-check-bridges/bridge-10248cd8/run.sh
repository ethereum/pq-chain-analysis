#!/bin/bash
export PATH=$PATH:/Users/random_anon/.foundry/bin
L=http://127.0.0.1:8596
anvil --fork-url ${ETH_RPC_URL:?an archive node} --fork-block-number 26600000 --hardfork prague --port 8596 --silent > anvil.log 2>&1 &
AP=$!; trap "kill $AP" EXIT
for i in $(seq 1 60); do cast block-number --rpc-url $L >/dev/null 2>&1 && break; sleep 2; done
echo "fork at block: $(cast block-number --rpc-url $L)"
imp(){ cast rpc anvil_impersonateAccount $1 --rpc-url $L >/dev/null; cast rpc anvil_setBalance $1 0x56bc75e2d63100000 --rpc-url $L >/dev/null; }
snd(){ f=$1; shift; cast send "$@" --from $f --unlocked --legacy --gas-price 2000000000 --gas-limit 3000000 --rpc-url $L 2>&1 | grep -E "^status|Error|reason|revert" | tr '\n' ' '; echo; }
BR=0x10248cd8ced4341af27695f7d5fc7b66371a43f6; OWN=0x012116f5156da0adc1b677d6bd4563e041627ba0; REN=0xeb4c2781e4eba804ce9a9803c67d0893436bb27d
DEP=0x00000000000000000000000000000000000d0001; RELAY=0x00000000000000000000000000000000000e0001; STR=0x1111111111111111111111111111111111111111
imp $OWN; imp $DEP; imp $RELAY; imp $STR
KEY=$(cast wallet new --json | python3 -c "import sys,json;d=json.load(sys.stdin)[0];print(d['private_key'],d['address'])"); KPK=${KEY% *}; K=${KEY#* }
echo "fresh one-time signer K (never used on chain): $K, nonce $(cast nonce $K --rpc-url $L), code size $(cast codesize $K --rpc-url $L)"
dep(){ cast send --from $DEP --unlocked --legacy --gas-price 2000000000 --gas-limit 3000000 --rpc-url $L --json --create "$1" | python3 -c "import sys,json;print(json.load(sys.stdin)['contractAddress'])"; }
DB=$(cat out/OneShot.bin); D=$(dep 0x$DB); echo "delegate code D: $D"
PRE=0x7072652d7175616e74756d2d70726f6f66 ; COMMIT=$(cast keccak $PRE); NEXT=$(cast keccak 0x6e657874)
CB=$(cat out/NewOwner.bin)$(cast abi-encode 'c(address,address,bytes32)' $BR $D $COMMIT | cut -c3-)
C=$(dep 0x$CB); echo "new owner contract C: $C"
echo "owner before: $(cast call $BR 'owner()(address)' --rpc-url $L)"; echo "renBTC held: $(cast call $REN 'balanceOf(address)(uint256)' $BR --rpc-url $L)"
echo -n "the current owner hands the bridge to C: "; snd $OWN $BR 'transferOwnership(address)' $C
echo "owner now: $(cast call $BR 'owner()(address)' --rpc-url $L)"
ID=4242; AMT=1000; TO=0x00000000000000000000000000000000000f0001
# abi.encodePacked(address token, address sender, uint256 amount, uint32 id, address bridge)
PACK=0x$(echo $REN | cut -c3-)$(echo $K | cut -c3-)$(cast to-uint256 $AMT | cut -c3-)$(printf '%08x' $ID)$(echo $BR | cut -c3-); HASH=$(cast keccak $PACK)
SIG=$(cast wallet sign --no-hash --private-key $KPK $HASH)
AUTH=$(cast wallet sign-auth $D --private-key $KPK --rpc-url $L)
echo -n "control: a signature by K while C owns the bridge is refused (K is not owner; direct release): "; cast call $BR 'release(address,address,uint256,uint32,bytes)' $REN $TO $AMT $ID $SIG --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-110
echo -n "control: the payout without the stand-in post-quantum proof is refused: "; cast call $C 'pay(bytes,address,address,address,uint256,uint32,bytes,bytes32)' 0x00 $K $REN $TO $AMT $ID $SIG $NEXT --from $RELAY --rpc-url $L 2>&1 | tail -1 | cut -c1-110
echo -n "ONE transaction (type 4, sent by a relayer, authorization signed by K): "
cast send $C 'pay(bytes,address,address,address,uint256,uint32,bytes,bytes32)' $PRE $K $REN $TO $AMT $ID $SIG $NEXT --auth $AUTH --from $RELAY --unlocked --gas-limit 1500000 --rpc-url $L 2>&1 | grep -E "^status|^type|Error|reason|revert" | tr '\n' ' '; echo
echo "owner after: $(cast call $BR 'owner()(address)' --rpc-url $L)  (C is $C)"
echo "renBTC held by bridge after: $(cast call $REN 'balanceOf(address)(uint256)' $BR --rpc-url $L); recipient: $(cast call $REN 'balanceOf(address)(uint256)' $TO --rpc-url $L)"
echo "K's code after: $(cast code $K --rpc-url $L)"
echo -n "replay of K's now-public signature after the transaction (id used, owner is C): "; cast call $BR 'release(address,address,uint256,uint32,bytes)' $REN $TO $AMT 4243 $SIG --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-110
echo -n "K, whose key the transaction exposed, can no longer be a valid signer (owner is C): "; cast call $BR 'transferOwnership(address)' $STR --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-110

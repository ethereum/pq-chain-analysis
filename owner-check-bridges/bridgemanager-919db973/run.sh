#!/bin/bash
# One-time-signer route on bridgemanager-919db973 (block 26,600,000), on a local fork whose upstream is the census gateway.
export PATH=$PATH:/Users/random_anon/.foundry/bin
cd "$(dirname "$0")"
L=http://127.0.0.1:8597
anvil --fork-url ${ETH_RPC_URL:?an archive node} --fork-block-number 26600000 --hardfork prague --port 8597 --silent > anvil.log 2>&1 &
AP=$!; trap "kill $AP" EXIT
for i in $(seq 1 60); do cast block-number --rpc-url $L >/dev/null 2>&1 && break; sleep 2; done
echo "fork at block: $(cast block-number --rpc-url $L)"
imp(){ cast rpc anvil_impersonateAccount $1 --rpc-url $L >/dev/null; cast rpc anvil_setBalance $1 0x56bc75e2d63100000 --rpc-url $L >/dev/null; }
snd(){ f=$1; shift; cast send "$@" --from $f --unlocked --legacy --gas-price 2000000000 --gas-limit 3000000 --rpc-url $L 2>&1 | grep -E "^status|Error|reason|revert" | tr '\n' ' '; echo; }
M=0x919db973426c200b07ad9f5bef27b97eb00ca35c; OWN=0x098112ba806d1f6f0e013d46084d567f32df0d50
C1=0xdefc242c3502cb0061f927f11ef28325542249e3; N1=0x5e8d34aafafe1f3c9aa1d5a9c6ea223d3edf7c04
C2=0xfe2c31386a2fa91bc3fed2da260f09b829aeaf5e; N2=0xe1985f6f3f56f1389d76ebe8d27ed1d66612e50e
DEP=0x00000000000000000000000000000000000d0001; RELAY=0x00000000000000000000000000000000000e0001; STR=0x1111111111111111111111111111111111111111
TO=0x00000000000000000000000000000000000f0001
imp $OWN; imp $DEP; imp $RELAY; imp $STR
KEY=$(cast wallet new --json | python3 -c "import sys,json;d=json.load(sys.stdin)[0];print(d['private_key'],d['address'])"); KPK=${KEY% *}; K=${KEY#* }
echo "fresh one-time signer K (never used on chain): $K, nonce $(cast nonce $K --rpc-url $L), code size $(cast codesize $K --rpc-url $L)"
dep(){ cast send --from $DEP --unlocked --legacy --gas-price 2000000000 --gas-limit 3000000 --rpc-url $L --json --create "$1" | python3 -c "import sys,json;print(json.load(sys.stdin)['contractAddress'])"; }
D=$(dep 0x$(cat out/OneShot.bin)); echo "delegate code D: $D"
PRE=0x7072652d7175616e74756d2d70726f6f66; COMMIT=$(cast keccak $PRE); NEXT=$(cast keccak 0x6e657874)
C=$(dep 0x$(cat out/NewOwner.bin)$(cast abi-encode 'c(address,bytes32)' $M $COMMIT | cut -c3-)); echo "new owner contract C: $C"
echo "(a) transferOwnership is gated by msg.sender == owner() (OpenZeppelin Ownable, Ownable.sol line 69 onlyOwner, line 51 _checkOwner): from a stranger: $(cast call $M 'transferOwnership(address)' $STR --from $STR --rpc-url $L 2>&1 | tail -1 | cut -c1-110)"
echo "owner before: $(cast call $M 'owner()(address)' --rpc-url $L)"
echo "held before: Arties $(cast call $N1 'balanceOf(address)(uint256)' $M --rpc-url $L), Crash $(cast call $N2 'balanceOf(address)(uint256)' $M --rpc-url $L)"
echo -n "the current owner hands the manager to C (plain call, gated by msg.sender): "; snd $OWN $M 'transferOwnership(address)' $C
echo "owner now: $(cast call $M 'owner()(address)' --rpc-url $L)"
# signatures by K, bound to msg.sender == K: abi.encodePacked(sender, manager, collection, tokenId, takeFee, nonce), signed with the Ethereum prefix
sign(){ col=$1; id=$2; n=$(cast call $M 'nonces(address,uint256)(uint256)' $col $id --rpc-url $L | awk '{print $1}')
  P=0x$(echo $K | cut -c3-)$(echo $M | cut -c3-)$(echo $col | cut -c3-)$(cast to-uint256 $id | cut -c3-)00$(cast to-uint256 $n | cut -c3-)
  cast wallet sign --private-key $KPK $(cast keccak $P); }
S1=$(sign $C1 1892); S2=$(sign $C1 1893); S3=$(sign $C2 1301)
GO=$(cast calldata 'go(address,address[],address[],uint256[],bytes[],address,address)' $M "[$C1,$C1,$C2]" "[$N1,$N1,$N2]" "[1892,1893,1301]" "[$S1,$S2,$S3]" $TO $C)
echo -n "control: K's signature while C owns the manager is refused (direct pull from K): "; cast call $M 'pullFromBridge(address,uint256,string,string,bytes,bool)' $C1 1892 x y $S1 false --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-110
echo -n "control: the payout without the stand-in post-quantum proof is refused: "; cast call $C 'pay(bytes,address,bytes,bytes32)' 0x00 $K $GO $NEXT --from $RELAY --rpc-url $L 2>&1 | tail -1 | cut -c1-110
AUTH=$(cast wallet sign-auth $D --private-key $KPK --rpc-url $L)
echo -n "ONE transaction (type 4, sent by a relayer, authorization signed by K): "
cast send $C 'pay(bytes,address,bytes,bytes32)' $PRE $K $GO $NEXT --auth $AUTH --from $RELAY --unlocked --gas-limit 2500000 --rpc-url $L 2>&1 | grep -E "^status|^type|Error|reason|revert" | tr '\n' ' '; echo
echo "owner after: $(cast call $M 'owner()(address)' --rpc-url $L)  (C is $C)"
echo "held after: Arties $(cast call $N1 'balanceOf(address)(uint256)' $M --rpc-url $L), Crash $(cast call $N2 'balanceOf(address)(uint256)' $M --rpc-url $L); recipient: Arties $(cast call $N1 'balanceOf(address)(uint256)' $TO --rpc-url $L), Crash $(cast call $N2 'balanceOf(address)(uint256)' $TO --rpc-url $L)"
echo "K's code after: $(cast code $K --rpc-url $L)"
echo -n "replay of K's now-public signature after the transaction (nonce used, owner is C): "; cast call $M 'pullFromBridge(address,uint256,string,string,bytes,bool)' $C1 1892 x y $S1 false --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-110
SM=$(sign $C1 99999)
echo -n "K signs a fresh mint of a new token after the transaction (the exposed key, owner is C): "; cast call $M 'pullFromBridge(address,uint256,string,string,bytes,bool)' $C1 99999 x y $SM false --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-110
echo -n "K, whose key the transaction exposed, cannot pass ownership (owner is C): "; cast call $M 'transferOwnership(address)' $STR --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-110

#!/bin/bash
# One-time-signer route on fomobridge-ab437d6a (block 26,600,000), on a local fork whose upstream is the census gateway.
export PATH=$PATH:/home/anon/.foundry/bin
cd "$(dirname "$0")"
L=http://127.0.0.1:8598
anvil --fork-url ${ETH_RPC_URL:?an archive node} --fork-block-number 26600000 --hardfork prague --port 8598 --silent > anvil.log 2>&1 &
AP=$!; trap "kill $AP" EXIT
for i in $(seq 1 60); do cast block-number --rpc-url $L >/dev/null 2>&1 && break; sleep 2; done
echo "fork at block: $(cast block-number --rpc-url $L), chain id $(cast chain-id --rpc-url $L)"
imp(){ cast rpc anvil_impersonateAccount $1 --rpc-url $L >/dev/null; cast rpc anvil_setBalance $1 0x56bc75e2d63100000 --rpc-url $L >/dev/null; }
snd(){ f=$1; shift; cast send "$@" --from $f --unlocked --legacy --gas-price 2000000000 --gas-limit 3000000 --rpc-url $L 2>&1 | grep -E "^status|Error|reason|revert" | tr '\n' ' '; echo; }
sg(){ cast call $BR 'isSigner(address)(bool)' $1 --rpc-url $L; }
BR=0xab437d6a7ae088fe256b13539b1c2f5258cf69de; TOK=0x2b5d9bc884f3b74b45ed99a6f9866689a3384681
OWN=0x7edcf153429ac4eba16001911e18d5d544ef88b9; S2=0x2f0b0c7648885be036d074913a2ddeb09f428301
DEP=0x00000000000000000000000000000000000d0001; RELAY=0x00000000000000000000000000000000000e0001; STR=0x1111111111111111111111111111111111111111
TO=0x00000000000000000000000000000000000f0001; AMT=210000000000000000000; FROMCHAIN=56; TXH=$(cast keccak 0x6f6e652d74696d65)
imp $OWN; imp $S2; imp $DEP; imp $RELAY; imp $STR
KEY=$(cast wallet new --json | python3 -c "import sys,json;d=json.load(sys.stdin);d=d['data'][0] if 'data' in d else (d[0] if isinstance(d,list) else d);print(d['private_key'],d['address'])"); KPK=${KEY% *}; K=${KEY#* }
echo "fresh one-time signer K (never used on chain): $K, nonce $(cast nonce $K --rpc-url $L), code size $(cast codesize $K --rpc-url $L)"
echo "before: owner $OWN code size $(cast codesize $OWN --rpc-url $L), nonce $(cast nonce $OWN --rpc-url $L); isSigner(owner)=$(sg $OWN), isSigner(constructor signer $S2)=$(sg $S2), nonce $(cast nonce $S2 --rpc-url $L)"
echo "bridge holds $(cast call $TOK 'balanceOf(address)(uint256)' $BR --rpc-url $L) of the token"
dep(){ cast send --from $DEP --unlocked --legacy --gas-price 2000000000 --gas-limit 3000000 --rpc-url $L --json --create "$1" | python3 -c "import sys,json;print(json.load(sys.stdin)['contractAddress'])"; }
D=$(dep 0x$(cat out/OneShot.bin)); echo "delegate code D: $D"
PRE=0x7072652d7175616e74756d2d70726f6f66; COMMIT=$(cast keccak $PRE); NEXT=$(cast keccak 0x6e657874)
C=$(dep 0x$(cat out/NewSigner.bin)$(cast abi-encode 'c(address,bytes32)' $BR $COMMIT | cut -c3-)); echo "new signer contract C: $C"
echo "(a) addSigner is gated by onlySigner (SignerRole.sol line 61), msg.sender must be in the set; from a stranger: $(cast call $BR 'addSigner(address)' $STR --from $STR --rpc-url $L 2>&1 | tail -1 | cut -c1-120)"
echo "(b) renounceSigner is gated the same way (Roles.remove, line 26): from a stranger: $(cast call $BR 'renounceSigner()' --from $STR --rpc-url $L 2>&1 | tail -1 | cut -c1-120)"
# message: prefixed(keccak256(abi.encodePacked(this, msg.sender, token, amount, fromChain, block.chainid, txhash))) signed by K; msg.sender == K
CID=$(cast chain-id --rpc-url $L)
PACK=0x$(echo $BR | cut -c3-)$(echo $K | cut -c3-)$(echo $TOK | cut -c3-)$(cast to-uint256 $AMT | cut -c3-)$(cast to-uint256 $FROMCHAIN | cut -c3-)$(cast to-uint256 $CID | cut -c3-)$(echo $TXH | cut -c3-)
SIG=$(cast wallet sign --private-key $KPK $(cast keccak $PACK)); R=0x${SIG:2:64}; S=0x${SIG:66:64}; V=$((16#${SIG:130:2}))
echo -n "control: K's signature is refused while K is not in the set (direct withdraw from K): "; cast call $BR 'withdraw(address,uint256,uint256,bytes32,(uint8,bytes32,bytes32))' $TOK $AMT $FROMCHAIN $TXH "($V,$R,$S)" --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-120
GO=$(cast calldata 'go(address,address,uint256,uint256,bytes32,uint8,bytes32,bytes32,address)' $BR $TOK $AMT $FROMCHAIN $TXH $V $R $S $TO)
echo "--- setup by the live signers, plain calls gated on msg.sender (no delay, no signature)"
echo -n "the owner adds C to the signer set: "; snd $OWN $BR 'addSigner(address)' $C
echo -n "the owner renounces its own (forgeable) signer role: "; snd $OWN $BR 'renounceSigner()'
echo -n "the constructor-supplied signer renounces its role: "; snd $S2 $BR 'renounceSigner()'
echo "after setup: isSigner(owner)=$(sg $OWN), isSigner(constructor signer)=$(sg $S2), isSigner(C)=$(sg $C)"
echo -n "control: the payout without the stand-in post-quantum proof is refused: "; cast call $C 'pay(bytes,address,bytes,bytes32)' 0x00 $K $GO $NEXT --from $RELAY --rpc-url $L 2>&1 | tail -1 | cut -c1-120
AUTH=$(cast wallet sign-auth $D --private-key $KPK --rpc-url $L)
echo -n "ONE transaction (type 4, sent by a relayer, authorization signed by K): "
cast send $C 'pay(bytes,address,bytes,bytes32)' $PRE $K $GO $NEXT --auth $AUTH --from $RELAY --unlocked --gas-limit 2500000 --gas-price 3000000000 --priority-gas-price 1000000000 --rpc-url $L 2>&1 | grep -E "^status|^type|Error|reason|revert" | tr '\n' ' '; echo
echo "bridge holds after: $(cast call $TOK 'balanceOf(address)(uint256)' $BR --rpc-url $L); recipient: $(cast call $TOK 'balanceOf(address)(uint256)' $TO --rpc-url $L)"
echo "signer set after: isSigner(K)=$(sg $K), isSigner(C)=$(sg $C), isSigner(owner)=$(sg $OWN), isSigner(constructor signer)=$(sg $S2)"
echo "K's code after: $(cast code $K --rpc-url $L)"
echo -n "replay of K's now-public signature after the transaction: "; cast call $BR 'withdraw(address,uint256,uint256,bytes32,(uint8,bytes32,bytes32))' $TOK $AMT $FROMCHAIN $TXH "($V,$R,$S)" --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-120
TXH2=$(cast keccak 0x6f746865722d74786861736800); PACK2=0x$(echo $BR | cut -c3-)$(echo $K | cut -c3-)$(echo $TOK | cut -c3-)$(cast to-uint256 1 | cut -c3-)$(cast to-uint256 $FROMCHAIN | cut -c3-)$(cast to-uint256 $CID | cut -c3-)$(echo $TXH2 | cut -c3-)
SIG2=$(cast wallet sign --private-key $KPK $(cast keccak $PACK2)); R2=0x${SIG2:2:64}; S2s=0x${SIG2:66:64}; V2=$((16#${SIG2:130:2}))
echo -n "K signs a new withdrawal after the transaction (the exposed key, no longer in the set): "; cast call $BR 'withdraw(address,uint256,uint256,bytes32,(uint8,bytes32,bytes32))' $TOK 1 $FROMCHAIN $TXH2 "($V2,$R2,$S2s)" --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-120
echo -n "K cannot add signers either (not in the set): "; cast call $BR 'addSigner(address)' $STR --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-120
echo -n "the former owner cannot add signers any more: "; cast call $BR 'addSigner(address)' $STR --from $OWN --rpc-url $L 2>&1 | tail -1 | cut -c1-120

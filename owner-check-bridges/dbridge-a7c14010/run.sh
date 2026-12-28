#!/bin/bash
# One-time-signer route on dbridge-a7c14010 (block 26,600,000), on a local fork whose upstream is the census gateway.
# The handover is sent THROUGH the admin Safe's own execTransaction, by its single owner (impersonated).
export PATH=$PATH:/home/anon/.foundry/bin
cd "$(dirname "$0")"
L=http://127.0.0.1:8599
anvil --fork-url http://127.0.0.1:8546/census --fork-block-number 26600000 --hardfork prague --port 8599 --silent > anvil.log 2>&1 &
AP=$!; trap "kill $AP" EXIT
for i in $(seq 1 60); do cast block-number --rpc-url $L >/dev/null 2>&1 && break; sleep 2; done
echo "fork at block: $(cast block-number --rpc-url $L)"
imp(){ cast rpc anvil_impersonateAccount $1 --rpc-url $L >/dev/null; cast rpc anvil_setBalance $1 0x56bc75e2d63100000 --rpc-url $L >/dev/null; }
snd(){ f=$1; shift; cast send "$@" --from $f --unlocked --gas-price 3000000000 --priority-gas-price 1000000000 --gas-limit 3000000 --rpc-url $L 2>&1 | grep -E "^status|Error|reason|revert" | tr '\n' ' '; echo; }
BR=0xa7c14010afa616fa23a2bb0a94d76dd57dde644d; VOW=0x1bbf25e71ec48b84d773809b4ba55b6f4be946fb
SAFE=0xfaf28f1b60f70048d4744db7358f0773ad2d9022; SOWN=0x361cd1cae3799f9c5e4be29fce1100086d0a160e
R1=0x0414b0da467b79d47a37ebf48794354b59ed2d8e; R2=0xc96e3f653cd8103e19c89381133ca91b34e6d231; R3=0x24c71fcfa175cbcfada4cc1e9c84d7dead31b3bf
DEP=0x00000000000000000000000000000000000d0001; RELAY=0x00000000000000000000000000000000000e0001; STR=0x1111111111111111111111111111111111111111
TO=0x00000000000000000000000000000000000f0001; ZERO=0x0000000000000000000000000000000000000000
ADMIN=0x0000000000000000000000000000000000000000000000000000000000000000; REL=$(cast keccak RELAYER_ROLE)
imp $SOWN; imp $DEP; imp $RELAY; imp $STR
hr(){ cast call $BR 'hasRole(bytes32,address)(bool)' $1 $2 --rpc-url $L; }
KEY=$(cast wallet new --json | python3 -c "import sys,json;d=json.load(sys.stdin);d=d['data'][0] if 'data' in d else (d[0] if isinstance(d,list) else d);print(d['private_key'],d['address'])"); KPK=${KEY% *}; K=${KEY#* }
echo "fresh one-time signer K (never used on chain): $K, nonce $(cast nonce $K --rpc-url $L), code size $(cast codesize $K --rpc-url $L)"
echo "before: DEFAULT_ADMIN held by the Safe: $(hr $ADMIN $SAFE); relayers $R1 $(hr $REL $R1), $R2 $(hr $REL $R2), $R3 $(hr $REL $R3); Safe owner $SOWN nonce $(cast nonce $SOWN --rpc-url $L), threshold $(cast call $SAFE 'getThreshold()(uint256)' --rpc-url $L)"
echo "bridge holds $(cast call $VOW 'balanceOf(address)(uint256)' $BR --rpc-url $L) VOW; platform fee for VOW: $(cast call $BR 'supportedTokens(address)(uint256,bool,bool)' $VOW --rpc-url $L | head -1)"
dep(){ cast send --from $DEP --unlocked --legacy --gas-price 2000000000 --gas-limit 3000000 --rpc-url $L --json --create "$1" | python3 -c "import sys,json;print(json.load(sys.stdin)['contractAddress'])"; }
D=$(dep 0x$(cat out/OneShot.bin)); echo "delegate code D: $D"
PRE=0x7072652d7175616e74756d2d70726f6f66; COMMIT=$(cast keccak $PRE); NEXT=$(cast keccak 0x6e657874)
C=$(dep 0x$(cat out/NewAdmin.bin)$(cast abi-encode 'c(address,bytes32)' $BR $COMMIT | cut -c3-)); echo "new admin contract C: $C"
echo "(a) grantRole is gated by the role's admin, DEFAULT_ADMIN_ROLE (OpenZeppelin AccessControl; no _setRoleAdmin in DBridge): from a stranger: $(cast call $BR 'grantRole(bytes32,address)' $REL $STR --from $STR --rpc-url $L 2>&1 | tail -1 | cut -c1-130)"
sx(){ # sx TO DATA : the Safe executes a call to the bridge; threshold 1, approved by its owner as msg.sender (v=1 signature)
  SIG=0x$(printf '%064s' ${SOWN#0x} | tr ' ' 0)$(printf '%064d' 0)01
  snd $SOWN $SAFE 'execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)' $1 0 $2 0 0 0 0 $ZERO $ZERO $SIG; }
echo "--- setup: three plain Safe transactions by its single owner (threshold 1, no delay, no guard, no module)"
echo -n "Safe grants DEFAULT_ADMIN_ROLE to C: "; sx $BR $(cast calldata 'grantRole(bytes32,address)' $ADMIN $C)
for R in $R1 $R2 $R3; do echo -n "Safe revokes relayer $R: "; sx $BR $(cast calldata 'revokeRole(bytes32,address)' $REL $R); done
echo -n "Safe renounces its own DEFAULT_ADMIN_ROLE (its owner key is forgeable): "; sx $BR $(cast calldata 'renounceRole(bytes32,address)' $ADMIN $SAFE)
echo "after setup: admin: Safe $(hr $ADMIN $SAFE), C $(hr $ADMIN $C); relayers: $(hr $REL $R1) $(hr $REL $R2) $(hr $REL $R3); K $(hr $REL $K)"
AMT=$(cast call $VOW 'balanceOf(address)(uint256)' $BR --rpc-url $L | awk '{print $1}'); IDX=7; SRC=0x00000000000000000000000000000000000a0001; CID=1
BID=$(cast keccak 0x$(echo $TO | cut -c3-)$(echo $SRC | cut -c3-)$(cast to-uint256 $CID | cut -c3-)$(echo $VOW | cut -c3-)$(cast to-uint256 $AMT | cut -c3-)$(cast to-uint256 $IDX | cut -c3-))
DH=$(cast call $BR 'domainHash()(bytes32)' --rpc-url $L); TH=$(cast keccak "BridgeToken(bytes32 bridgeId,address sender,uint256 chainId,address tokenAddress,uint256 amount)")
SH=$(cast keccak $(cast abi-encode 'f(bytes32,bytes32,address,uint256,address,uint256)' $TH $BID $TO $CID $VOW $AMT))
DIG=$(cast keccak 0x1901$(echo $DH | cut -c3-)$(echo $SH | cut -c3-))
SIG=$(cast wallet sign --no-hash --private-key $KPK $DIG)
WD="($BID,$IDX,$TO,$CID,$CID,$SRC,$VOW,$AMT,[$SIG,$SIG,$SIG])"
GO=$(cast calldata 'go(address,(bytes32,uint256,address,uint256,uint256,address,address,uint256,bytes[]))' $BR "$WD")
FEE=$(cast call $BR "supportedTokens(address)(uint256,bool,bool)" $VOW --rpc-url $L | head -1 | awk "{print \$1}")
echo -n "control: K's three signatures are refused while K is not a relayer (direct bridge from K): "; cast call $BR 'bridge((bytes32,uint256,address,uint256,uint256,address,address,uint256,bytes[]))' "$WD" --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-120
echo -n "control: the payout without the stand-in post-quantum proof is refused: "; cast call $C 'pay(bytes,address,bytes,bytes32)' 0x00 $K $GO $NEXT --value $FEE --from $RELAY --rpc-url $L 2>&1 | tail -1 | cut -c1-120
AUTH=$(cast wallet sign-auth $D --private-key $KPK --rpc-url $L)
echo -n "ONE transaction (type 4, sent by a relayer, authorization signed by K): "
cast send $C 'pay(bytes,address,bytes,bytes32)' $PRE $K $GO $NEXT --value $FEE --auth $AUTH --from $RELAY --unlocked --gas-limit 3000000 --gas-price 3000000000 --priority-gas-price 1000000000 --rpc-url $L 2>&1 | grep -E "^status|^type|Error|reason|revert" | tr '\n' ' '; echo
echo "VOW: bridge $(cast call $VOW 'balanceOf(address)(uint256)' $BR --rpc-url $L), payee $(cast call $VOW 'balanceOf(address)(uint256)' $TO --rpc-url $L)"
echo "roles after: K relayer $(hr $REL $K); the three old relayers $(hr $REL $R1) $(hr $REL $R2) $(hr $REL $R3); C admin $(hr $ADMIN $C); the Safe admin $(hr $ADMIN $SAFE)"
echo "K's code after: $(cast code $K --rpc-url $L)"
echo -n "replay: K's three signatures again after the transaction (K is no longer a relayer): "; cast call $BR 'bridge((bytes32,uint256,address,uint256,uint256,address,address,uint256,bytes[]))' "$WD" --from $K --rpc-url $L 2>&1 | tail -1 | cut -c1-120
echo -n "the Safe's owner, whose key is forgeable, can no longer grant roles: "; echo "$(cast call $BR 'grantRole(bytes32,address)' $REL $STR --from $SAFE --rpc-url $L 2>&1 | tail -1 | cut -c1-120)"

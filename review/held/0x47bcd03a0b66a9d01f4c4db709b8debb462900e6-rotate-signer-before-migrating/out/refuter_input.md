# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Fluffy signature checker's operator must rotate before moving to real code

Contract: unnamed 0x47bcd03a0b66a9d01f4c4db709b8debb462900e6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x47bcd03a0b66a9d01f4c4db709b8debb462900e6#code)

Why this severity: Works until the operator's account takes real code; the owner can replace the operator first.

What happens: This contract checks signatures for contracts the FLUFFY TOKEN lists: a call passes only if each stored operator signs, matched by ECDSA recovery. One operator is stored. If its account moves to real code, its signatures stop matching; an EIP-7702 delegation keeps working.

What the team can do: Replace the operator with setoperators before the operator's account moves to real code.

Evidence:
- [The code](https://etherscan.io/address/0x1fb0c4deac032df07021ddcdc0f09740ce53047d#code) recovers each signature with ecrecover and requires it to equal the operator stored at the same position.
- [The proxy](https://etherscan.io/address/0x47bcd03a0b66a9d01f4c4db709b8debb462900e6) stores one operator, an account with no code; its owner can replace it with setoperators.

# Sentences of What happens

- what-1: This contract checks signatures for contracts the FLUFFY TOKEN lists: a call passes only if each stored operator signs, matched by ECDSA recovery.  (checks: token-name, only-fluffy, sig-ok, sig-bad, len, ecr, cmp)
- what-2: One operator is stored. If its account moves to real code, its signatures stop matching; an EIP-7702 delegation keeps working.  (checks: op0, op1, op-code, ecr, cmp)

# Other parts and their checks

- evidence-1: checks ecr, cmp, len, sig-ok, sig-bad
- evidence-2: checks op0, op1, op-code, set-owner, set-other, owner
- justification: checks ecr, cmp, set-owner, owner-eoa, owner-nonce
- action: checks set-owner, set-other, owner, owner-eoa, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] ecr: the code calls the ecrecover precompile (address 1) forwarding all gas
    {"bytecode": "0x1fb0c4deac032df07021ddcdc0f09740ce53047d", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 6,123 bytes
- [ok] cmp: the recovered address is compared with the stored operator at the same index
    {"bytecode": "0x1fb0c4deac032df07021ddcdc0f09740ce53047d", "has": "816001600160a01b0316816001600160a01b031614610c9057"}
    found: present in 6,123 bytes
- [ok] len: the code carries the FluffyOffchain invalid-signatures revert
    {"bytecode": "0x1fb0c4deac032df07021ddcdc0f09740ce53047d", "has": "466c756666794f6666636861696e3a20494e56414c4944205349474e41545552"}
    found: present in 6,123 bytes
- [ok] token-name: the token this checker consults is named FLUFFY TOKEN
    {"call": "0xc2a2e9b87b37938d934fd51cfec0c5fd5cb14c31", "fn": "name()(string)", "args": [], "is": "FLUFFY TOKEN"}
    found: FLUFFY TOKEN
- [ok] only-fluffy: only a contract the token lists may call the signature check
    {"call": "0x47bcd03a0b66a9d01f4c4db709b8debb462900e6", "data": "0x69a5278600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b552b5ed3495fea1bc0613f107664cde81f4d17f51b8b9afc6bbbad3fb46ef776b650ee4b7fd7a60dd2c2816ddb83b11afbc1cae9e791506e2686de864ad27bb1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000", "from": "0x0dba393497f75cc8bfecbfc1df539c5811bc1d7e", "reverts_with": "FluffyRewards: ONLY FLUFFY CONTRACT"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: FluffyRewards: ONLY FLUFFY CONTRACT', 'data': '0x08c379a00000000000000000000000000000000000000000000000000)
- [ok] sig-bad: a signature by a key other than the stored operator is refused
    {"call": "0x47bcd03a0b66a9d01f4c4db709b8debb462900e6", "data": "0x69a5278600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b552b5ed3495fea1bc0613f107664cde81f4d17f51b8b9afc6bbbad3fb46ef776b650ee4b7fd7a60dd2c2816ddb83b11afbc1cae9e791506e2686de864ad27bb1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000", "from": "0x9e611aba892e76ce0daf52f807dce0e34d77f160", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] sig-ok: with the stored operator replaced by a test key, that key's signature is accepted: the check compares with the stored operator
    {"call": "0x47bcd03a0b66a9d01f4c4db709b8debb462900e6", "data": "0x69a5278600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b552b5ed3495fea1bc0613f107664cde81f4d17f51b8b9afc6bbbad3fb46ef776b650ee4b7fd7a60dd2c2816ddb83b11afbc1cae9e791506e2686de864ad27bb1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000021234000000000000000000000000000000000000000000000000000000000000", "from": "0x9e611aba892e76ce0daf52f807dce0e34d77f160", "override": {"0x47bcd03a0b66a9d01f4c4db709b8debb462900e6": {"stateDiff": {"0x42d72674974f694b5f5159593243114d38a5c39c89d6b62fee061ff523240ee1": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"}}}, "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] op0: the first stored operator
    {"call": "0x47bcd03a0b66a9d01f4c4db709b8debb462900e6", "fn": "operators(uint256)(address)", "args": [0], "is": "0x0dba393497f75cc8bfecbfc1df539c5811bc1d7e"}
    found: 0x0dba393497f75cc8bfecbfc1df539c5811bc1d7e
- [ok] op1: there is no second operator
    {"call": "0x47bcd03a0b66a9d01f4c4db709b8debb462900e6", "fn": "operators(uint256)(address)", "args": [1], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] op-code: the operator's account has no code at the block
    {"code": "0x0dba393497f75cc8bfecbfc1df539c5811bc1d7e", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner at the block
    {"call": "0x47bcd03a0b66a9d01f4c4db709b8debb462900e6", "fn": "owner()(address)", "args": [], "is": "0x1bf444f9260739ce2de30cd94a4a46ce8b1bef83"}
    found: 0x1bf444f9260739ce2de30cd94a4a46ce8b1bef83
- [ok] owner-eoa: the owner is an account with no code
    {"code": "0x1bf444f9260739ce2de30cd94a4a46ce8b1bef83", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent transactions
    {"nonce": "0x1bf444f9260739ce2de30cd94a4a46ce8b1bef83", "min": 173}
    found: 173
- [ok] set-owner: the owner can call setoperators to replace the operator list
    {"call": "0x47bcd03a0b66a9d01f4c4db709b8debb462900e6", "data": "0xf8e0788300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266", "from": "0x1bf444f9260739ce2de30cd94a4a46ce8b1bef83", "is": "0x"}
    found: 0x
- [ok] set-other: setoperators is owner-only
    {"call": "0x47bcd03a0b66a9d01f4c4db709b8debb462900e6", "data": "0xf8e0788300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266", "from": "0x0dba393497f75cc8bfecbfc1df539c5811bc1d7e", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Mint and sale signatures stop if the signer moves to real code

Contract: unnamed 0xdee19444440358a4a459b6d1cb89ad508cdf298d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xdee19444440358a4a459b6d1cb89ad508cdf298d#code)

Why this severity: Mints and sales need the stored signer's signature; they stop if that key takes real code; the owner can replace it.

What happens: The contract mints ERC-1155 tokens and transfers them in a second function; both require an ECDSA signature recovering to the signer key it stores. If the signer's account takes real code, recovery returns nothing and both stop; the owner can replace it first; an EIP-7702 delegation keeps working.

What the team can do: Replace the stored signer with the owner-only setter (0xd555b80d) before moving the signer's account to real code.

Evidence:
- The [implementation](https://etherscan.io/address/0x82c39610e56224fd7085cb25d4ac2ecdbd938114#code) calls ecrecover with all gas and compares the recovered address with the signer stored in slot 4.
- The [proxy](https://etherscan.io/address/0xdee19444440358a4a459b6d1cb89ad508cdf298d#code) stores signer and owner [0xd337…6c10b](https://etherscan.io/address/0xd3372657d5a897052c57a25d085f2328d4a6c10b) in slots 4 and 3; the owner-only setter 0xd555b80d writes slot 4.
- A mint signed by a different key succeeds when slot 4 is set to that key and reverts against the real signer; [the code](https://etherscan.io/address/0x82c39610e56224fd7085cb25d4ac2ecdbd938114#code) has no ERC-1271 selector.

# Sentences of What happens

- what-1: The contract mints ERC-1155 tokens and transfers them in a second function; both require an ECDSA signature recovering to the signer key it stores.  (checks: supports-erc1155, transfer-single, mint-selector, sale-selector, ecrecover, eth-prefix, compare-slot4, mint-ok, sale-ok, sale-wrong)
- what-2: If the signer's account takes real code, recovery returns nothing and both stop; the owner can replace it first; an EIP-7702 delegation keeps working.  (checks: eip, compare-slot4, signer-slot, setter-owner, setter-other, setter-store, owner)

# Other parts and their checks

- evidence-1: checks ecrecover, eth-prefix, compare-slot4
- evidence-2: checks signer-slot, owner-slot, owner, setter-owner, setter-other, setter-store, setter-selector
- evidence-3: checks mint-ok, mint-bad, mint-wrong, no-1271, no-1271-legacy, sale-wrong
- justification: checks eip, compare-slot4, signer-slot, setter-owner, setter-store
- action: checks setter-owner, setter-other, setter-store, owner, signer-slot
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] proxy-slot: the proxy's EIP-1967 implementation slot names 0x82c39610…8114
    {"storage": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000082c39610e56224fd7085cb25d4ac2ecdbd938114"}
    found: 0x00000000000000000000000082c39610e56224fd7085cb25d4ac2ecdbd938114
- [ok] proxy-code: the proxy holds 12,525 bytes of runtime code
    {"code": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "is": "contract", "bytes": 12525}
    found: contract, 12,525 bytes
- [ok] proxy-delegatecall: the proxy's fallback loads the implementation slot and delegatecalls to it
    {"bytecode": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "has": "7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc543660008037600080366000845af43d6000803e8060008114610145573d6000f35b600080fd"}
    found: present in 12,525 bytes
- [ok] impl-code: the implementation holds 17,386 bytes of runtime code
    {"code": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "is": "contract", "bytes": 17386}
    found: contract, 17,386 bytes
- [ok] ecrecover: the ECDSA helper calls ecrecover with all remaining gas
    {"bytecode": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "has": "600060018288888860405160008152602001604052604051611c6994939291906134bc565b6020604051602081039080840390855afa"}
    found: present in 17,386 bytes
- [ok] eth-prefix: the helper applies the Ethereum signed-message prefix before recovery
    {"bytecode": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "has": "7f19457468657265756d205369676e6564204d6573736167653a0a333200000000"}
    found: present in 17,386 bytes
- [ok] compare-slot4: the code loads slot 4 and compares it with the recovered address
    {"bytecode": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "has": "600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614"}
    found: present in 17,386 bytes
- [ok] mint-selector: the implementation's dispatch has selector 0xcd3974e3 (mint)
    {"bytecode": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "has": "63cd3974e3"}
    found: present in 17,386 bytes
- [ok] sale-selector: the implementation's dispatch has selector 0xed26d480 (sale)
    {"bytecode": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "has": "63ed26d480"}
    found: present in 17,386 bytes
- [ok] transfer-single: the code logs the ERC-1155 TransferSingle event
    {"bytecode": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "has": "7fc3d58168c5ae7397731d063d5bbf3d657854427343f4c083240f7aacaa2d0f62"}
    found: present in 17,386 bytes
- [ok] setter-selector: the implementation's dispatch has selector 0xd555b80d (setter)
    {"bytecode": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "has": "63d555b80d"}
    found: present in 17,386 bytes
- [ok] signer-slot: slot 4 holds the signer 0xd337…6c10b at the block
    {"storage": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "slot": "0x4", "is": "0x000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b"}
    found: 0x000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b
- [ok] owner-slot: slot 3 holds the owner 0xd337…6c10b at the block
    {"storage": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "slot": "0x3", "is": "0x000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b"}
    found: 0x000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b
- [ok] owner: owner() returns 0xd337…6c10b
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "fn": "owner()(address)", "is": "0xd3372657d5a897052c57a25d085f2328d4a6c10b"}
    found: 0xd3372657d5a897052c57a25d085f2328d4a6c10b
- [ok] paused: paused() is false at the block
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] admin: admin() returns 0xd337…6c10b
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "fn": "admin()(address)", "is": "0xd3372657d5a897052c57a25d085f2328d4a6c10b"}
    found: 0xd3372657d5a897052c57a25d085f2328d4a6c10b
- [ok] supports-erc1155: the proxy reports the ERC-1155 interface
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "fn": "supportsInterface(bytes4)(bool)", "args": ["0xd9b67a26"], "is": true}
    found: True
- [ok] signer-code: the signer and owner account has no code at the block
    {"code": "0xd3372657d5a897052c57a25d085f2328d4a6c10b", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer and owner account has sent 3 transactions
    {"nonce": "0xd3372657d5a897052c57a25d085f2328d4a6c10b", "is": 3}
    found: 3
- [ok] setter-owner: the owner can call the signer setter 0xd555b80d
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "data": "0xd555b80d000000000000000000000000000000000000000000000000000000000000dead", "from": "0xd3372657d5a897052c57a25d085f2328d4a6c10b", "is": "0x"}
    found: 0x
- [ok] setter-other: the signer setter reverts for any other caller
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "data": "0xd555b80d000000000000000000000000000000000000000000000000000000000000dead", "from": "0x000000000000000000000000000000000000dead", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] setter-store: the setter writes its argument into slot 4
    {"bytecode": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "has": "80600460006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550"}
    found: present in 17,386 bytes
- [ok] mint-ok: a mint signed by the key in slot 4 succeeds when slot 4 is set to that key
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "data": "0xcd3974e30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d200adaac931831bd660bc36c919055105e5d0d91e75712fee67787bed925d7a000000000000000000000000000000000000000000000000000000000000001b9515d214b783a9feaa3d4ca1a78b7b43cd384036ac31f0797c44d5f8ba6904c308960fdadcb51ec649943c89c402801195823e00b1684dbce01e4458fcf43513", "from": "0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0", "override": {"0xdee19444440358a4a459b6d1cb89ad508cdf298d": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000004": "0x000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0"}}}, "is": "0x"}
    found: 0x
- [ok] mint-bad: the same mint with an invalid signature reverts
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "data": "0xcd3974e30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d200adaac931831bd660bc36c919055105e5d0d91e75712fee67787bed925d7a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0", "override": {"0xdee19444440358a4a459b6d1cb89ad508cdf298d": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000004": "0x000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0"}}}, "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] mint-wrong: a mint signed by another key reverts against the real signer in slot 4
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "data": "0xcd3974e30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007093f66f7c43e9233b5dee025665ff3329bdcf5bda7fddd92688e96a2451ac86000000000000000000000000000000000000000000000000000000000000001bce12e71c79fba35a9b29d2e6a3553d80db14ed20c6451fb3b5b9b72bcd053a326def5b1a9b84b4b0ab87d3d72f86c0a5e8087bb16b5608287ebd421f7b08bff2", "from": "0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] sale-ok: a sale signed by the key in slot 4 succeeds when slot 4 is set to that key
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "data": "0xed26d4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007bcaa91285d26acdcfc91df4072de801bdc53498770776f39868519620586cf66000000000000000000000000000000000000000000000000000000000000001b524a917700bbfaf5fc6969a9cc6371a7677f7b7b86b2414ac4c69d012fb1d2403057c95e2b6993affb4e3ce2b7c0141b408e114eef8536b02f873c8c3d815748", "from": "0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0", "override": {"0xdee19444440358a4a459b6d1cb89ad508cdf298d": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000004": "0x000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0", "0xeddb6698d7c569ff62ff64f1f1492bf14a54594835ba0faac91f84b4f5d81460": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xb517ed00febedc60d5c13cb4125ceb8fc0b2f1a7dd995a963acfbb3623a05950": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "is": "0x"}
    found: 0x
- [ok] sale-bad: the same sale with an invalid signature reverts
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "data": "0xed26d4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007bcaa91285d26acdcfc91df4072de801bdc53498770776f39868519620586cf66000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0", "override": {"0xdee19444440358a4a459b6d1cb89ad508cdf298d": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000004": "0x000000000000000000000000cccb0d968e89ee5c36c7f2a0850f1f87fee097a0", "0xeddb6698d7c569ff62ff64f1f1492bf14a54594835ba0faac91f84b4f5d81460": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xb517ed00febedc60d5c13cb4125ceb8fc0b2f1a7dd995a963acfbb3623a05950": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] sale-wrong: a sale signed by another key stops at the signature check against the real signer
    {"call": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "data": "0xed26d4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007164ac55903c5add67a7dcf1c74875f2f021bfb400b574a1693b27de0af5c8ed6000000000000000000000000000000000000000000000000000000000000001b1149c9cd2d437c3642b1c6fa66ae4fc0b15810888611b2f0b1fe19b65498eab105985e2a37ffe8f5e02479c069b16d4a3e8f8600ea10ec2530ad43328de51067", "from": "0xcccb0d968e89ee5c36c7f2a0850f1f87fee097a0", "override": {"0x82c39610e56224fd7085cb25d4ac2ecdbd938114": {"stateDiff": {"0xeddb6698d7c569ff62ff64f1f1492bf14a54594835ba0faac91f84b4f5d81460": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "reverts_with": "hash not verify"}
    found: reverted (eth_call: {'message': 'execution reverted: hash not verify', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000)
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "has": "1626ba7e", "absent": true}
    found: absent in 17,386 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "has": "20c13b0b", "absent": true}
    found: absent in 17,386 bytes
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] proxy-no-mint: the proxy's own dispatch has no mint selector
    {"bytecode": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "has": "63cd3974e3", "absent": true}
    found: absent in 12,525 bytes

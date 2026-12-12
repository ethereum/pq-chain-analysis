# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Holders of this XAUt wrapper whose accounts take real code lose permit

Contract: XERC20 0xb7637d6b27778cc6113595c47b315a00127808dd
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; a direct approve still works.

What happens: This token, named Tether Gold (XAUt), has a lockbox that wraps XAUt; today its supply is zero and the lockbox holds none. A holder approves a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#code) refuses a valid signature of another key as invalid, and the code has no ERC-1271 selector to ask the holder's account.
- [approve](https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#code) called by the holder itself succeeds without a signature.
- [totalSupply](https://etherscan.io/address/0xb7637d6b27778cc6113595c47b315a00127808dd#readContract) is zero at this block: nobody holds the token yet.

# Sentences of What happens

- what-1: This token, named Tether Gold (XAUt), has a lockbox that wraps XAUt; today its supply is zero and the lockbox holds none.  (checks: name, symbol, lockbox, lockbox-xerc20, lockbox-erc20, supply, lockbox-bal)
- what-2: A holder approves a spender with an ECDSA-signed permit or with a direct approve call.  (checks: permit-fn, permit-wrong-signer, ecdsa-lib, approve-direct)
- what-3: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.  (checks: permit-wrong-signer, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks permit-wrong-signer, no-1271, no-1271-legacy
- evidence-2: checks approve-direct
- evidence-3: checks supply
- justification: checks permit-wrong-signer, approve-direct, no-1271
- action: checks permit-wrong-signer, approve-direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "XERC20"}

# The author's checks, as run

- [ok] name: the token's name on chain is Tether Gold
    {"call": "0xb7637d6b27778cc6113595c47b315a00127808dd", "fn": "name()(string)", "is": "Tether Gold"}
    found: Tether Gold
- [ok] symbol: the token's symbol is XAUt
    {"call": "0xb7637d6b27778cc6113595c47b315a00127808dd", "fn": "symbol()(string)", "is": "XAUt"}
    found: XAUt
- [ok] supply: the token has no supply at this block
    {"call": "0xb7637d6b27778cc6113595c47b315a00127808dd", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] lockbox: the token names its lockbox
    {"call": "0xb7637d6b27778cc6113595c47b315a00127808dd", "fn": "lockbox()(address)", "is": "0x2b8e03c7b7fbf7f743cc3d4f4b0bcd693babb842"}
    found: 0x2b8e03c7b7fbf7f743cc3d4f4b0bcd693babb842
- [ok] lockbox-xerc20: the lockbox points back at this token
    {"call": "0x2b8e03c7b7fbf7f743cc3d4f4b0bcd693babb842", "fn": "XERC20()(address)", "is": "0xb7637d6b27778cc6113595c47b315a00127808dd"}
    found: 0xb7637d6b27778cc6113595c47b315a00127808dd
- [ok] lockbox-erc20: the lockbox wraps the XAUt token
    {"call": "0x2b8e03c7b7fbf7f743cc3d4f4b0bcd693babb842", "fn": "ERC20()(address)", "is": "0x68749665ff8d2d112fa859aa293f07a622782f38"}
    found: 0x68749665ff8d2d112fa859aa293f07a622782f38
- [ok] lockbox-bal: the lockbox holds no XAUt
    {"call": "0x68749665ff8d2d112fa859aa293f07a622782f38", "fn": "balanceOf(address)(uint256)", "args": ["0x2b8e03c7b7fbf7f743cc3d4f4b0bcd693babb842"], "is": 0}
    found: 0
- [ok] permit-fn: the code has the permit function
    {"selector": "0xb7637d6b27778cc6113595c47b315a00127808dd", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] ecdsa-lib: permit recovers the signature with the ECDSA library
    {"call": "0xb7637d6b27778cc6113595c47b315a00127808dd", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x1111111111111111111111111111111111111111", "0x1111111111111111111111111111111111111111", 1, 99999999999, 27, "0x1111111111111111111111111111111111111111111111111111111111111111", "0x1111111111111111111111111111111111111111111111111111111111111111"], "reverts_with": "ECDSA: invalid signature"}
    found: reverted (eth_call: {'message': 'execution reverted: ECDSA: invalid signature', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] permit-wrong-signer: a valid ECDSA signature by another key is refused: the recovered address must be the holder
    {"call": "0xb7637d6b27778cc6113595c47b315a00127808dd", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x1111111111111111111111111111111111111111", "0x1111111111111111111111111111111111111111", 1, 99999999999, 27, "0x4cb0a4b6652f970fc2521634ef9170c1eca627d63ae0f549d5a03e685381c5f1", "0x075bfb27496443c2a77af4b6330223d5f0548da86ed213203b354ff96d598061"], "reverts_with": "ERC20Permit: invalid signature"}
    found: reverted (eth_call: {'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001e45)
- [ok] approve-direct: a holder sets an allowance by calling approve itself, without a signature
    {"call": "0xb7637d6b27778cc6113595c47b315a00127808dd", "fn": "approve(address,uint256)(bool)", "args": ["0x1111111111111111111111111111111111111111", 1], "from": "0x1111111111111111111111111111111111111111", "is": true}
    found: True
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0xb7637d6b27778cc6113595c47b315a00127808dd", "has": "1626ba7e", "absent": true}
    found: absent in 8,032 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0xb7637d6b27778cc6113595c47b315a00127808dd", "has": "20c13b0b", "absent": true}
    found: absent in 8,032 bytes
- [ok] name-src: the verified source names the contract XERC20
    {"source": "0xb7637d6b27778cc6113595c47b315a00127808dd", "file": "solidity/contracts/XERC20.sol", "line": 9, "has": "contract XERC20"}
    found: solidity/contracts/XERC20.sol lines 9-9: contract XERC20 is ERC20, Ownable, IXERC20, ERC20Permit {

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MBLK deposits and collections stop if their signer moves to real code

Contract: MBLKVesting 0x7fb439601528b63aa85bc559d410cbffd63796de
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code)

Why this severity: Works until an approved signer's account takes real code; the owner can approve a new signer first.

What happens: Users deposit and collect MBLK with a signature from an owner-approved signer; two keys without code are approved. If a signer's account takes real code, its signatures stop counting; EIP-7702 delegation still works. The owner can approve a new signer; the owner and admins can also move the tokens.

What the team can do: Approve a new signer with updateSignerStatus before moving an approved signer's account to real code.

Evidence:
- [DepositFunds and CollectFunds](https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code) accept a signature only if ECDSA recovers an approved signer.
- [updateSignerStatus](https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code) lets the owner, an account without code, approve or remove signers.
- The [contract](https://etherscan.io/address/0x7fb439601528b63aa85bc559d410cbffd63796de#code) is not paused and holds 1,156,450 MBLK, which AdminTransfer can also move out.

# Sentences of What happens

- what-1: Users deposit and collect MBLK with a signature from an owner-approved signer; two keys without code are approved.  (checks: dep, col, setter, signer1, signer2, signer1code, signer2code)
- what-2: If a signer's account takes real code, its signatures stop counting; EIP-7702 delegation still works.  (checks: ecrecover, dep, col)
- what-3: The owner can approve a new signer; the owner and admins can also move the tokens.  (checks: setter, owner, admintransfer)

# Other parts and their checks

- evidence-1: checks dep, col, ecrecover
- evidence-2: checks setter, owner, ownercode
- evidence-3: checks paused, bal, token, admintransfer
- justification: checks ecrecover, setter, owner, ownercode
- action: checks setter, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] dep: DepositFunds requires the recovered signer to be approved
    {"source": "0x7fb439601528b63aa85bc559d410cbffd63796de", "file": "MBLKVesting.sol", "lines": [1647, 1648], "has": "require(authorizedSigners[msgSigner], \"Invalid Signer\");"}
    found: MBLKVesting.sol lines 1647-1648: address msgSigner = recover(prefixedHash, signature_); require(authorizedSigners[msgSigner], "Invalid Signer");
- [ok] col: CollectFunds sends MBLK to the caller after requiring an approved recovered signer
    {"source": "0x7fb439601528b63aa85bc559d410cbffd63796de", "file": "MBLKVesting.sol", "lines": [1664, 1670], "has": "MBLK.transfer(msg.sender, amount_);"}
    found: MBLKVesting.sol lines 1664-1670: address msgSigner = recover(prefixedHash, signature_); require(authorizedSigners[msgSigner], "Invalid Signer"); require(
- [ok] ecrecover: the ECDSA library recovers the signer with plain ecrecover
    {"source": "0x7fb439601528b63aa85bc559d410cbffd63796de", "file": "MBLKVesting.sol", "line": 713, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: MBLKVesting.sol lines 713-713: address signer = ecrecover(hash, v, r, s);
- [ok] setter: the owner approves or removes signers
    {"source": "0x7fb439601528b63aa85bc559d410cbffd63796de", "file": "MBLKVesting.sol", "lines": [1632, 1633], "has": "function updateSignerStatus(address signer, bool status) external onlyOwner {"}
    found: MBLKVesting.sol lines 1632-1633: function updateSignerStatus(address signer, bool status) external onlyOwner { authorizedSigners[signer] = status;
- [ok] admintransfer: the owner or an admin moves MBLK out without a signature
    {"source": "0x7fb439601528b63aa85bc559d410cbffd63796de", "file": "MBLKVesting.sol", "lines": [1674, 1676], "has": "function AdminTransfer(address to, uint256 amount_) external onlyAdmin"}
    found: MBLKVesting.sol lines 1674-1676: function AdminTransfer(address to, uint256 amount_) external onlyAdmin { MBLK.transfer(to, amount_);
- [ok] owner: the owner at the block
    {"call": "0x7fb439601528b63aa85bc559d410cbffd63796de", "fn": "owner()(address)", "is": "0xa51ceda3b9c151c8f74286b48a6769436b5452a0"}
    found: 0xa51ceda3b9c151c8f74286b48a6769436b5452a0
- [ok] ownercode: the owner is an account without code
    {"code": "0xa51ceda3b9c151c8f74286b48a6769436b5452a0", "is": "empty"}
    found: empty, 0 bytes
- [ok] paused: the contract is not paused
    {"call": "0x7fb439601528b63aa85bc559d410cbffd63796de", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] token: the token it moves is MBLK
    {"call": "0x7fb439601528b63aa85bc559d410cbffd63796de", "fn": "MBLK()(address)", "is": "0xf47245e9a3ba3dca8b004e34afc1290b1d435a52"}
    found: 0xf47245e9a3ba3dca8b004e34afc1290b1d435a52
- [ok] bal: the contract holds 1,156,450.7 MBLK (18 decimals)
    {"call": "0xf47245e9a3ba3dca8b004e34afc1290b1d435a52", "fn": "balanceOf(address)(uint256)", "args": ["0x7fb439601528b63aa85bc559d410cbffd63796de"], "is": "1156450715950000000100640"}
    found: 1156450715950000000100640
- [ok] upd1: the owner's updateSignerStatus(0x8c2fb6f7..., true) at block 18,641,661
    {"tx": "0x38c58ad531297a5c38795b120f94a9b66403bc89cc4fbbacfddd379da3c192ec", "to": "0x7fb439601528b63aa85bc559d410cbffd63796de", "ok": true}
    found: block 18,641,661, to 0x7fb439601528b63aa85bc559d410cbffd63796de, succeeded
- [ok] upd2: the owner's updateSignerStatus(0xf474deb4..., true) at block 20,261,768
    {"tx": "0x062a0db221ba4596ec2060858810c46f7e9ed3301f33be662bfa2340ddd3eda5", "to": "0x7fb439601528b63aa85bc559d410cbffd63796de", "ok": true}
    found: block 20,261,768, to 0x7fb439601528b63aa85bc559d410cbffd63796de, succeeded
- [ok] signer1: 0x8c2fb6f7... is an approved signer at the block
    {"call": "0x7fb439601528b63aa85bc559d410cbffd63796de", "fn": "isSigner(address)(bool)", "args": ["0x8c2fb6f7c08df994e2313e07fb13b245fb6b0f79"], "is": true}
    found: True
- [ok] signer2: 0xf474deb4... is an approved signer at the block
    {"call": "0x7fb439601528b63aa85bc559d410cbffd63796de", "fn": "isSigner(address)(bool)", "args": ["0xf474deb4e04922a3ec72aac28e67cab6e10f42c7"], "is": true}
    found: True
- [ok] signer1code: signer 0x8c2fb6f7... has no code
    {"code": "0x8c2fb6f7c08df994e2313e07fb13b245fb6b0f79", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer2code: signer 0xf474deb4... has no code
    {"code": "0xf474deb4e04922a3ec72aac28e67cab6e10f42c7", "is": "empty"}
    found: empty, 0 bytes
- [ok] collect: a signed CollectFunds succeeded at block 21,269,215 (November 2024)
    {"tx": "0xe3f349a264afcc2e266670bf103144a9b1ecf1cf467eed49556b095033cd6c1c", "to": "0x7fb439601528b63aa85bc559d410cbffd63796de", "ok": true}
    found: block 21,269,215, to 0x7fb439601528b63aa85bc559d410cbffd63796de, succeeded

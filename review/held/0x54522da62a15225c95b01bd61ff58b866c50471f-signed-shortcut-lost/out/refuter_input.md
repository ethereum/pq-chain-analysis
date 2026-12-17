# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Primitive position holders whose accounts take real code lose permit

Contract: PrimitiveManager 0x54522da62a15225c95b01bd61ff58b866c50471f
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 13 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x54522da62a15225c95b01bd61ff58b866c50471f#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The manager mints its position tokens to users' accounts; an owner approves an operator over them by signed permit or by a direct call. An owner whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and the direct call still works.

What the team can do: Tell holders that permit stops once their account takes real code; a direct setApprovalForAll call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x54522da62a15225c95b01bd61ff58b866c50471f#code) recovers the signature with ECDSA and requires it to equal the owner named in the call.
- [setApprovalForAll](https://etherscan.io/address/0x54522da62a15225c95b01bd61ff58b866c50471f#code) grants the caller's own operator approval with no signature.

# Sentences of What happens

- what-1: The manager mints its position tokens to users' accounts; an owner approves an operator over them by signed permit or by a direct call.  (checks: mint, recover, match-owner, direct)
- what-2: An owner whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and the direct call still works.  (checks: recover, match-owner, direct)

# Other parts and their checks

- evidence-1: checks recover, match-owner, permit-selector
- evidence-2: checks direct, set-selector
- justification: checks recover, match-owner, direct
- action: checks direct, set-selector
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-selector: the deployed code has the permit function
    {"selector": "0x54522da62a15225c95b01bd61ff58b866c50471f", "fn": "permit(address,address,bool,uint256,uint8,bytes32,bytes32)"}
    found: 0xf51cc7dd present
- [ok] set-selector: the deployed code has the direct setApprovalForAll
    {"selector": "0x54522da62a15225c95b01bd61ff58b866c50471f", "fn": "setApprovalForAll(address,bool)"}
    found: 0xa22cb465 present
- [ok] recover: permit recovers the signature's signer with ECDSA
    {"source": "0x54522da62a15225c95b01bd61ff58b866c50471f", "file": "ERC1155Permit.sol", "line": 39, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: contracts/base/ERC1155Permit.sol lines 39-39: address signer = ECDSA.recover(hash, v, r, s);
- [ok] match-owner: the recovered address must equal the owner named in the call
    {"source": "0x54522da62a15225c95b01bd61ff58b866c50471f", "file": "ERC1155Permit.sol", "line": 41, "has": "if (signer != owner) revert InvalidSigError();"}
    found: contracts/base/ERC1155Permit.sol lines 41-41: if (signer != owner) revert InvalidSigError();
- [ok] set-write: a matching signature grants the operator approval over the owner's tokens
    {"source": "0x54522da62a15225c95b01bd61ff58b866c50471f", "file": "ERC1155Permit.sol", "line": 44, "has": "_setApprovalForAll(owner, operator, approved);"}
    found: contracts/base/ERC1155Permit.sol lines 44-44: _setApprovalForAll(owner, operator, approved);
- [ok] direct: setApprovalForAll sets the caller's own operator approval, with no signature
    {"source": "0x54522da62a15225c95b01bd61ff58b866c50471f", "file": "ERC1155.sol", "lines": [102, 105], "has": "_operatorApprovals[_msgSender()][operator] = approved;"}
    found: contracts/base/ERC1155.sol lines 102-105: function setApprovalForAll(address operator, bool approved) public virtual override { require(_msgSender() != operator, 
- [ok] mint: position tokens are minted to accounts, the owners whose approvals permit governs
    {"source": "0x54522da62a15225c95b01bd61ff58b866c50471f", "file": "PositionManager.sol", "line": 37, "has": "_mint(account, uint256(poolId), amount, _empty);"}
    found: contracts/base/PositionManager.sol lines 37-37: _mint(account, uint256(poolId), amount, _empty);
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector, plain or shifted
    {"bytecode": "0x54522da62a15225c95b01bd61ff58b866c50471f", "has": "1626ba7e", "absent": true}
    found: absent in 18,714 bytes
- [ok] no-1271-legacy: the runtime code holds no legacy isValidSignature selector
    {"bytecode": "0x54522da62a15225c95b01bd61ff58b866c50471f", "has": "20c13b0b", "absent": true}
    found: absent in 18,714 bytes

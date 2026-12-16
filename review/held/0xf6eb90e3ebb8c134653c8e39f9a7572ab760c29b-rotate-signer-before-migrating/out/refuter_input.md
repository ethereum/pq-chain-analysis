# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WireNode owner must hand over ownership before moving to real code

Contract: WireNode 0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b#code)

Why this severity: Allowlist passes work until the owner's account takes real code; the owner can first move ownership to another key.

What happens: WireNode sells ERC-1155 tokens; its allowlist mint accepts a pass only if the stored owner signed it with ECDSA. If the owner's account takes real code, every pass fails; an EIP-7702 delegation keeps working. Public mint is off and no token of its two ids has been minted.

What the team can do: Transfer ownership to a key that will keep signing before the owner's account takes real code.

Evidence:
- [isValidAccessMessage](https://etherscan.io/address/0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b#code) recovers the pass signature and accepts it only when it equals the owner.

# Sentences of What happens

- what-1: WireNode sells ERC-1155 tokens; its allowlist mint accepts a pass only if the stored owner signed it with ECDSA.  (checks: wl, ecdsa, match)
- what-2: If the owner's account takes real code, every pass fails; an EIP-7702 delegation keeps working.  (checks: ecdsa, match)
- what-3: Public mint is off and no token of its two ids has been minted.  (checks: public, ids, asset1, asset2)

# Other parts and their checks

- evidence-1: checks ecdsa, match
- justification: checks ecdsa, match, rotate
- action: checks rotate, owner, owner-eoa
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] wl: the allowlist mint requires a valid signed pass
    {"source": "0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b", "file": "WireNode.sol", "line": 1767, "has": "function whitelistMint(uint256 id, uint256 amount, address pass, uint8 _v, bytes32 _r, bytes32 _s) payable public onlyValidAccess( pass, _v, _r, _s)"}
    found: WireNode.sol lines 1767-1767: function whitelistMint(uint256 id, uint256 amount, address pass, uint8 _v, bytes32 _r, bytes32 _s) payable public onlyVa
- [ok] ecdsa: the pass signature is recovered with ecrecover
    {"source": "0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b", "file": "WireNode.sol", "line": 2407, "has": "address recoverd = ecrecover("}
    found: WireNode.sol lines 2407-2407: address recoverd = ecrecover(
- [ok] match: the pass is valid only when the recovered address is the stored owner
    {"source": "0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b", "file": "WireNode.sol", "line": 2429, "has": "return owner == recoverd;"}
    found: WireNode.sol lines 2429-2429: return owner == recoverd;
- [ok] rotate: transferOwnership lets the owner replace the owner address
    {"source": "0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b", "file": "WireNode.sol", "lines": [101, 107], "has": "owner = newOwner;"}
    found: WireNode.sol lines 101-107: function transferOwnership(address newOwner) public onlyOwner { require(newOwner != address(0)); emit OwnershipTransferr
- [ok] owner: the owner at the block
    {"call": "0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b", "fn": "owner()(address)", "is": "0xf8f90c42dcf5b4d286d675d9dc4c32d473fb7faf"}
    found: 0xf8f90c42dcf5b4d286d675d9dc4c32d473fb7faf
- [ok] owner-eoa: the owner has no code at the block
    {"code": "0xf8f90c42dcf5b4d286d675d9dc4c32d473fb7faf", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-live: the owner has sent 16 transactions
    {"nonce": "0xf8f90c42dcf5b4d286d675d9dc4c32d473fb7faf", "is": 16}
    found: 16
- [ok] public: public mint is off at the block
    {"call": "0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b", "fn": "publicEnabled()(bool)", "is": false}
    found: False
- [ok] ids: two token ids exist
    {"call": "0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b", "fn": "assets()(uint256[])", "is": [1, 2]}
    found: (1, 2)
- [ok] asset1: id 1: none minted of a supply of 21
    {"call": "0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b", "fn": "asset(uint256)((uint256,uint256,uint256,uint256,uint8,address,bool,bool))", "args": [1], "is": [1, 0, 21, 750000000000000000000000, 1, "0x0000000000000000000000000000000000000000", false, true]}
    found: (1, 0, 21, 750000000000000000000000, 1, '0x0000000000000000000000000000000000000000', False, True)
- [ok] asset2: id 2: none minted of a supply of 84
    {"call": "0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b", "fn": "asset(uint256)((uint256,uint256,uint256,uint256,uint8,address,bool,bool))", "args": [2], "is": [2, 0, 84, 100000000000000000000000, 1, "0x0000000000000000000000000000000000000000", false, true]}
    found: (2, 0, 84, 100000000000000000000000, 1, '0x0000000000000000000000000000000000000000', False, True)
- [ok] admin-role: the owner holds ADMIN_ROLE
    {"call": "0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xf8f90c42dcf5b4d286d675d9dc4c32d473fb7faf"], "is": true}
    found: True

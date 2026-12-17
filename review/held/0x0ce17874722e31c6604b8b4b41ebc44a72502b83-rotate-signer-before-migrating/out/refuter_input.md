# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Private mints fail for buyers if the fixed signer's account takes real code

Contract: AngryFrogs 0x0ce17874722e31c6604b8b4b41ebc44a72502b83
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 12 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0ce17874722e31c6604b8b4b41ebc44a72502b83#code)

Why this severity: Nothing breaks until the signer's account takes real code, and no function can replace that signer.

What happens: The private sale mints only with a signature checked against an admin address set at deployment; no function can replace that signer. The sale is closed at the block; the owner can reopen it. If the signer's account takes real code, every private mint fails; an EIP-7702 delegation keeps working.

What the team can do: Keep the mint signer's account free of real code while the private sale can still be reopened; only a new deployment could replace it.

Evidence:
- The [verified source](https://etherscan.io/address/0x0ce17874722e31c6604b8b4b41ebc44a72502b83#code) recovers the buyer's signature and requires it to equal the admin set at deployment.
- A [real private mint](https://etherscan.io/tx/0xaa2d4292f346107c274eabc978838dbb382046762759e8147262ab2235748024) paid 0.069 ETH for one token in April 2023; the sale is closed at the block.

# Sentences of What happens

- what-1: The private sale mints only with a signature checked against an admin address set at deployment; no function can replace that signer.  (checks: recovery, compare-admin, signer-set-once, owner-functions)
- what-2: The sale is closed at the block; the owner can reopen it. If the signer's account takes real code, every private mint fails; an EIP-7702 delegation keeps working.  (checks: sale-state, sale-toggle, owner-is, recovery)

# Other parts and their checks

- evidence-1: checks recovery, compare-admin, signer-set-once
- evidence-2: checks mint-2023, sale-state
- justification: checks recovery, compare-admin, signer-set-once, owner-functions
- action: checks signer-set-once, sale-toggle, owner-is
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recovery: the private mint recovers the signature with the precompile
    {"source": "0x0ce17874722e31c6604b8b4b41ebc44a72502b83", "file": "AngryFrogs.sol", "line": 210, "has": "address signatory = ecrecover(digest, v, r, s);"}
    found: AngryFrogs.sol lines 210-210: address signatory = ecrecover(digest, v, r, s);
- [ok] compare-admin: the recovered address must equal the stored admin or the mint reverts
    {"source": "0x0ce17874722e31c6604b8b4b41ebc44a72502b83", "file": "AngryFrogs.sol", "line": 211, "has": "require(signatory == admin, \"Invalid signatory\");"}
    found: AngryFrogs.sol lines 211-211: require(signatory == admin, "Invalid signatory");
- [ok] signer-set-once: the constructor sets the mint signer once from its argument
    {"source": "0x0ce17874722e31c6604b8b4b41ebc44a72502b83", "file": "AngryFrogs.sol", "lines": [57, 65], "has": "admin = _admin;"}
    found: AngryFrogs.sol lines 57-65: constructor(address _admin) ERC721S("Angry Frogs Famiglia", "AFFs") { MAX_SUPPLY = 10000; CLAIM_COUNT = 1462; GIVEAWAY_C
- [ok] owner-functions: the ownership functions change only Ownable's owner, not the mint signer
    {"source": "0x0ce17874722e31c6604b8b4b41ebc44a72502b83", "file": "Ownable.sol", "lines": [58, 73], "has": "function transferOwnership"}
    found: Ownable.sol lines 58-73: function renounceOwnership() public virtual onlyOwner { emit OwnershipTransferred(_owner, address(0)); _owner = address(
- [ok] sale-toggle: the owner can turn the private sale back on
    {"source": "0x0ce17874722e31c6604b8b4b41ebc44a72502b83", "file": "AngryFrogs.sol", "lines": [89, 91], "has": "function setPrivateSaleStatus(bool status) external onlyOwner"}
    found: AngryFrogs.sol lines 89-91: function setPrivateSaleStatus(bool status) external onlyOwner { privateSale = status; }
- [ok] admin-slot: the stored mint signer is 0x04b9aaca1ad41cb19f6c21aa512cec2765d87698, the address the 2023 private mints recovered
    {"storage": "0x0ce17874722e31c6604b8b4b41ebc44a72502b83", "slot": "0x0a", "is": "0x0000000000000000000004b9aaca1ad41cb19f6c21aa512cec2765d87698000a"}
    found: 0x0000000000000000000004b9aaca1ad41cb19f6c21aa512cec2765d87698000a
- [ok] signer-eoa: the signer account holds no code at the block
    {"code": "0x04b9aaca1ad41cb19f6c21aa512cec2765d87698", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer has never sent a transaction; it only signs off chain
    {"nonce": "0x04b9aaca1ad41cb19f6c21aa512cec2765d87698", "is": 0}
    found: 0
- [ok] sale-state: the private sale is closed at the block
    {"call": "0x0ce17874722e31c6604b8b4b41ebc44a72502b83", "fn": "privateSale()(bool)", "is": false}
    found: False
- [ok] owner-is: the owner that can reopen the private sale
    {"call": "0x0ce17874722e31c6604b8b4b41ebc44a72502b83", "fn": "owner()(address)", "is": "0x1642463fe605a54e2cac23601fda99815622a4be"}
    found: 0x1642463fe605a54e2cac23601fda99815622a4be
- [ok] owner-nonce: the owner account has sent 221 transactions
    {"nonce": "0x1642463fe605a54e2cac23601fda99815622a4be", "is": 221}
    found: 221
- [ok] mint-2023: a real private mint paid 0.069 ETH for one token in April 2023
    {"tx": "0xaa2d4292f346107c274eabc978838dbb382046762759e8147262ab2235748024", "to": "0x0ce17874722e31c6604b8b4b41ebc44a72502b83", "ok": true}
    found: block 14,639,389, to 0x0ce17874722e31c6604b8b4b41ebc44a72502b83, succeeded

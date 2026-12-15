# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Frooties whitelist mint stops if its signer's account takes real code

Contract: Frooties 0x1a921a5e81cc401fd323c38cc26cdb27297ed4de
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code)

Why this severity: Breaks only if the whitelist signer moves to real code; the admin can replace that key first.

What happens: Frooties lets buyers mint when a stored whitelist signer signs their address with ECDSA. If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Public minting is open at the block at the same price, so buyers can still mint directly.

What the team can do: Replace the whitelist signer with setGovernance before that signer's account moves to real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code) recovers the signature with ecrecover and requires it to match the stored whitelistSigner.
- [setGovernance](https://etherscan.io/address/0x1a921a5e81cc401fd323c38cc26cdb27297ed4de#code) lets the admin, an account without code, replace the whitelist signer.

# Sentences of What happens

- what-1: Frooties lets buyers mint when a stored whitelist signer signs their address with ECDSA.  (checks: compare, recover, signer)
- what-2: If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.  (checks: compare, recover, signer-code)
- what-3: Public minting is open at the block at the same price, so buyers can still mint directly.  (checks: public, pubts, now, supply, salesupply)

# Other parts and their checks

- evidence-1: checks compare, recover
- evidence-2: checks rotate, owner, admin, admin-code
- justification: checks compare, rotate, owner, admin, admin-code, admin-nonce
- action: checks rotate, owner, admin
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] compare: whitelistMint recovers the signer and requires it to equal the stored whitelistSigner
    {"source": "0x1a921a5e81cc401fd323c38cc26cdb27297ed4de", "file": "contracts/frooties.sol", "lines": [80, 81], "has": "require(signer == whitelistSigner, \"Signer does not match\");"}
    found: contracts/frooties.sol lines 80-81: address signer = recoverSigner(prefixHash, signature); require(signer == whitelistSigner, "Signer does not match");
- [ok] recover: recoverSigner uses ecrecover
    {"source": "0x1a921a5e81cc401fd323c38cc26cdb27297ed4de", "file": "contracts/frooties.sol", "line": 184, "has": "return ecrecover(hash, v, r, s);"}
    found: contracts/frooties.sol lines 184-184: return ecrecover(hash, v, r, s);
- [ok] rotate: setGovernance, admin-only, replaces the whitelist signer
    {"source": "0x1a921a5e81cc401fd323c38cc26cdb27297ed4de", "file": "contracts/frooties.sol", "lines": [151, 154], "has": "whitelistSigner = newWhitelistSigner;"}
    found: contracts/frooties.sol lines 151-154: function setGovernance(address newAdmin, address newWhitelistSigner) external onlyOwner { admin = newAdmin; whitelistSig
- [ok] owner: onlyOwner admits only the stored admin
    {"source": "0x1a921a5e81cc401fd323c38cc26cdb27297ed4de", "file": "contracts/frooties.sol", "line": 42, "has": "require(msg.sender == admin, \"Only owner\");"}
    found: contracts/frooties.sol lines 42-42: require(msg.sender == admin, "Only owner");
- [ok] admin: the admin at the block
    {"call": "0x1a921a5e81cc401fd323c38cc26cdb27297ed4de", "fn": "admin()(address)", "is": "0x0e61a8fb14f6ac999646212d30b2192cd02080dd"}
    found: 0x0e61a8fb14f6ac999646212d30b2192cd02080dd
- [ok] admin-code: the admin is an account without code
    {"code": "0x0e61a8fb14f6ac999646212d30b2192cd02080dd", "is": "empty"}
    found: empty, 0 bytes
- [ok] admin-nonce: the admin has sent 777 transactions
    {"nonce": "0x0e61a8fb14f6ac999646212d30b2192cd02080dd", "min": 777}
    found: 777
- [ok] signer: the whitelist signer at the block
    {"call": "0x1a921a5e81cc401fd323c38cc26cdb27297ed4de", "fn": "whitelistSigner()(address)", "is": "0x1f979d06b999d058a6a950452260beacf2f9d903"}
    found: 0x1f979d06b999d058a6a950452260beacf2f9d903
- [ok] signer-code: the whitelist signer has no code today
    {"code": "0x1f979d06b999d058a6a950452260beacf2f9d903", "is": "empty"}
    found: empty, 0 bytes
- [ok] public: mint needs no signature once publicTimestamp has passed, with the same mintChecks
    {"source": "0x1a921a5e81cc401fd323c38cc26cdb27297ed4de", "file": "contracts/frooties.sol", "lines": [66, 67], "has": "require(block.timestamp >= publicTimestamp, \"Public mint not active\");"}
    found: contracts/frooties.sol lines 66-67: function mint(uint256 quantity) external payable mintChecks(quantity) { require(block.timestamp >= publicTimestamp, "Pub
- [ok] pubts: public mint start time
    {"call": "0x1a921a5e81cc401fd323c38cc26cdb27297ed4de", "fn": "publicTimestamp()(uint256)", "is": "1651863600"}
    found: 1651863600
- [ok] now: the block's timestamp is past the public mint start
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getCurrentBlockTimestamp()(uint256)", "is": "1794969479"}
    found: 1794969479
- [ok] supply: 24 tokens minted
    {"call": "0x1a921a5e81cc401fd323c38cc26cdb27297ed4de", "fn": "totalSupply()(uint256)", "is": "24"}
    found: 24
- [ok] salesupply: sale supply is 1,061, so minting is still possible
    {"call": "0x1a921a5e81cc401fd323c38cc26cdb27297ed4de", "fn": "saleSupply()(uint256)", "is": "1061"}
    found: 1061

# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bridge minting stops if its approver or notary key moves to real code

Contract: BridgeMinter 0x2140cf34d891d97d543360f3da67dc4087e70a47
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code)

Why this severity: Breaks only if the approver or notary account moves to real code; the owner can replace either key first.

What happens: This bridge mints Elevate Bridged Token to a receiver only when both the stored approver key and the stored notary key sign the transfer with ECDSA. If either key's account moves to real code, its signature stops matching and minting stops; an EIP-7702 delegation keeps working.

What the team can do: Replace the approver or notary key with setApprover or setNotary before moving that key's account to real code.

Evidence:
- [bridge](https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code) requires a signature recovered with ecrecover from both the approver and the notary before it mints.
- [setApprover and setNotary](https://etherscan.io/address/0x2140cf34d891d97d543360f3da67dc4087e70a47#code) let the owner, an account that has sent transactions, replace either key.

# Sentences of What happens

- what-1: This bridge mints Elevate Bridged Token to a receiver only when both the stored approver key and the stored notary key sign the transfer with ECDSA.  (checks: ecdsa, both, mint, token, approver, notary, minter)
- what-2: If either key's account moves to real code, its signature stops matching and minting stops; an EIP-7702 delegation keeps working.  (checks: ecdsa, both)

# Other parts and their checks

- evidence-1: checks ecdsa, both, mint
- evidence-2: checks setters, owner, ownerlive
- justification: checks ecdsa, both, setters, owner, ownerlive
- action: checks setters, owner, ownerlive
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the signature is recovered with ecrecover
    {"source": "0x2140cf34d891d97d543360f3da67dc4087e70a47", "file": "bridge_minter.sol", "line": 130, "has": "return ecrecover(message, v, r, s);"}
    found: bridge_minter.sol lines 130-130: return ecrecover(message, v, r, s);
- [ok] both: bridge requires a matching signature from both the approver and the notary
    {"source": "0x2140cf34d891d97d543360f3da67dc4087e70a47", "file": "bridge_minter.sol", "lines": [86, 87], "has": "require(checkEncoding(notarizedMessage,messageHash,hashToVerify,notary));"}
    found: bridge_minter.sol lines 86-87: require(checkEncoding(approvedMessage,messageHash,hashToVerify,approver)); //dev: invalid signature require(checkEncodin
- [ok] mint: a bridged transfer mints the token to the receiver
    {"source": "0x2140cf34d891d97d543360f3da67dc4087e70a47", "file": "bridge_minter.sol", "line": 90, "has": "IMinter(tokenAddress).mint(sender, bridgedAmount);"}
    found: bridge_minter.sol lines 90-90: IMinter(tokenAddress).mint(sender, bridgedAmount);
- [ok] setters: setApprover and setNotary, owner-only, replace the two keys
    {"source": "0x2140cf34d891d97d543360f3da67dc4087e70a47", "file": "bridge_minter.sol", "lines": [64, 76], "has": "function setNotary(address replacement)"}
    found: bridge_minter.sol lines 64-76: function setApprover(address replacement) external onlyOwner { require(replacement != address(0)); approver = replacemen
- [ok] owner: the owner is 0xd6d30eda75dff53de5bc9f75523e1aca2050ec50
    {"storage": "0x2140cf34d891d97d543360f3da67dc4087e70a47", "slot": "0x1", "is": "0x000000000000000000000000d6d30eda75dff53de5bc9f75523e1aca2050ec50"}
    found: 0x000000000000000000000000d6d30eda75dff53de5bc9f75523e1aca2050ec50
- [ok] ownerlive: the owner account has sent transactions
    {"nonce": "0xd6d30eda75dff53de5bc9f75523e1aca2050ec50", "min": 10}
    found: 10
- [ok] notary: the notary key is set
    {"storage": "0x2140cf34d891d97d543360f3da67dc4087e70a47", "slot": "0x2", "is": "0x000000000000000000000000997945255484fa1abe00b9bbb287ac3d42da5703"}
    found: 0x000000000000000000000000997945255484fa1abe00b9bbb287ac3d42da5703
- [ok] approver: the approver key is set
    {"storage": "0x2140cf34d891d97d543360f3da67dc4087e70a47", "slot": "0x3", "is": "0x000000000000000000000000475786fc8c728c3f154f84f3fd20641a1663cd5f"}
    found: 0x000000000000000000000000475786fc8c728c3f154f84f3fd20641a1663cd5f
- [ok] token: the token the bridge mints is Elevate Bridged Token
    {"call": "0xb0d98244fbf8c41b0a34a0b3845c4e2a131be3a0", "fn": "name()(string)", "is": "Elevate Bridged Token"}
    found: Elevate Bridged Token
- [ok] minter: the token accepts a mint from this bridge at the block
    {"call": "0xb0d98244fbf8c41b0a34a0b3845c4e2a131be3a0", "data": "0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000005f5e100", "from": "0x2140cf34d891d97d543360f3da67dc4087e70a47", "is": "0x"}
    found: 0x

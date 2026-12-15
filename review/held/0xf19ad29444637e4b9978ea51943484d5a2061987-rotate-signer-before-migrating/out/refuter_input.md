# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Smokin' Bearz allowlist mint stops if its signer moves to real code

Contract: SmokinBearz 0xf19ad29444637e4b9978ea51943484d5a2061987
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xf19ad29444637e4b9978ea51943484d5a2061987#code)

Why this severity: Breaks only if the allowlist signer moves to real code; the owner can replace that key first.

What happens: This NFT sale lets allowlisted buyers mint only with an ECDSA signature from one stored signer key. If that key's account takes real code, allowlist mints fail; an EIP-7702 delegation keeps working. Minting is paused and no token has been minted; the owner can reopen it.

What the team can do: Replace the allowlist signer with setSignatureAddress before moving that key's account to real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0xf19ad29444637e4b9978ea51943484d5a2061987#code) recovers the signature and requires it to equal wlSignatureAddress.
- [setSignatureAddress](https://etherscan.io/address/0xf19ad29444637e4b9978ea51943484d5a2061987#code) lets the owner replace the signer key.

# Sentences of What happens

- what-1: This NFT sale lets allowlisted buyers mint only with an ECDSA signature from one stored signer key.  (checks: recover, compare, signer)
- what-2: If that key's account takes real code, allowlist mints fail; an EIP-7702 delegation keeps working.  (checks: recover, compare)
- what-3: Minting is paused and no token has been minted; the owner can reopen it.  (checks: paused, wl, supply, unpause, owner, owner-eoa)

# Other parts and their checks

- evidence-1: checks recover, compare
- evidence-2: checks setter, owner
- justification: checks recover, compare, setter, owner, owner-eoa, owner-nonce
- action: checks setter, owner, owner-eoa, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: whitelistMint recovers the signer with ECDSA
    {"source": "0xf19ad29444637e4b9978ea51943484d5a2061987", "file": "src/SmokinBearz.sol", "line": 80, "has": "address recoveredAddress = digest.recover(signature);"}
    found: src/SmokinBearz.sol lines 80-80: address recoveredAddress = digest.recover(signature);
- [ok] compare: the recovered address must equal the stored signer key
    {"source": "0xf19ad29444637e4b9978ea51943484d5a2061987", "file": "src/SmokinBearz.sol", "line": 81, "has": "require(recoveredAddress == wlSignatureAddress, \"Invalid signature\");"}
    found: src/SmokinBearz.sol lines 81-81: require(recoveredAddress == wlSignatureAddress, "Invalid signature");
- [ok] setter: the owner can replace the signer key
    {"source": "0xf19ad29444637e4b9978ea51943484d5a2061987", "file": "src/SmokinBearz.sol", "lines": [121, 123], "has": "function setSignatureAddress(address _wlSignatureAddress) public onlyOwner {"}
    found: src/SmokinBearz.sol lines 121-123: function setSignatureAddress(address _wlSignatureAddress) public onlyOwner { wlSignatureAddress = _wlSignatureAddress; }
- [ok] unpause: the owner can unpause minting
    {"source": "0xf19ad29444637e4b9978ea51943484d5a2061987", "file": "src/SmokinBearz.sol", "lines": [109, 111], "has": "function setMintingPaused(bool _mintingPaused) public onlyOwner {"}
    found: src/SmokinBearz.sol lines 109-111: function setMintingPaused(bool _mintingPaused) public onlyOwner { mintingPaused = _mintingPaused; }
- [ok] signer: one signer key is set
    {"call": "0xf19ad29444637e4b9978ea51943484d5a2061987", "fn": "wlSignatureAddress()(address)", "is": "0x456B5C3cE9Cf5d43E8B7e2AaF3c0d8a5dd427B82"}
    found: 0x456b5c3ce9cf5d43e8b7e2aaf3c0d8a5dd427b82
- [ok] owner: the owner is set
    {"call": "0xf19ad29444637e4b9978ea51943484d5a2061987", "fn": "owner()(address)", "is": "0x701da39c68486342d4afb8bb3e87e69e2286e266"}
    found: 0x701da39c68486342d4afb8bb3e87e69e2286e266
- [ok] owner-eoa: the owner has no code
    {"code": "0x701da39c68486342d4afb8bb3e87e69e2286e266", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent transactions
    {"nonce": "0x701da39c68486342d4afb8bb3e87e69e2286e266", "min": 24}
    found: 24
- [ok] paused: minting is paused at the block
    {"call": "0xf19ad29444637e4b9978ea51943484d5a2061987", "fn": "mintingPaused()(bool)", "is": true}
    found: True
- [ok] wl: the allowlist phase is on
    {"call": "0xf19ad29444637e4b9978ea51943484d5a2061987", "fn": "whitelistEnabled()(bool)", "is": true}
    found: True
- [ok] supply: no token has been minted
    {"call": "0xf19ad29444637e4b9978ea51943484d5a2061987", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0

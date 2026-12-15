# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT whitelist signer must rotate its key before moving to real code

Contract: MasonBase 0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d#code)

Why this severity: Whitelist mints stop if the signing key moves to real code; the owner can replace the key first.

What happens: This NFT sale lets whitelisted buyers mint only with an ECDSA signature from one stored signing key, which the owner can replace. If that key's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working. Both sales are off and nothing is minted yet.

What the team can do: Replace the signing key with setSigningAddress before moving that key's account to real code.

Evidence:
- [whitelistMint](https://etherscan.io/address/0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d#code) recovers the buyer's signature with ECDSA and reverts unless it matches the stored signing key.
- [setSigningAddress](https://etherscan.io/address/0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d#code) lets the owner, an account without code, replace the signing key.

# Sentences of What happens

- what-1: This NFT sale lets whitelisted buyers mint only with an ECDSA signature from one stored signing key, which the owner can replace.  (checks: wlmint, ecdsa, match, keyslot, rotate)
- what-2: If that key's account takes real code, whitelist mints fail; an EIP-7702 delegation keeps working.  (checks: ecdsa, match)
- what-3: Both sales are off and nothing is minted yet.  (checks: wloff, saleoff, minted)

# Other parts and their checks

- evidence-1: checks wlmint, ecdsa, match
- evidence-2: checks rotate, owner, ownercode
- justification: checks ecdsa, match, rotate, owner
- action: checks rotate, owner, ownercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] wlmint: whitelistMint runs the requiresWhitelist signature check
    {"source": "0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d", "file": "contracts/MasonBase.sol", "line": 69, "has": "function whitelistMint(uint256 _count, bytes calldata _signature) external payable requiresWhitelist(_signature)"}
    found: contracts/MasonBase.sol lines 69-69: function whitelistMint(uint256 _count, bytes calldata _signature) external payable requiresWhitelist(_signature) require
- [ok] ecdsa: the whitelist signature is recovered with ECDSA
    {"source": "0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d", "file": "contracts/mason/utils/EIP712Common.sol", "line": 132, "has": "address recoveredAddress = digest.recover(signature);"}
    found: contracts/mason/utils/EIP712Common.sol lines 132-132: address recoveredAddress = digest.recover(signature);
- [ok] match: the recovered address must equal the stored signing key
    {"source": "0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d", "file": "contracts/mason/utils/EIP712Common.sol", "line": 133, "has": "if(recoveredAddress != signingKey) revert InvalidSignature();"}
    found: contracts/mason/utils/EIP712Common.sol lines 133-133: if(recoveredAddress != signingKey) revert InvalidSignature();
- [ok] rotate: the owner can replace the signing key
    {"source": "0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d", "file": "contracts/mason/utils/EIP712Common.sol", "lines": [79, 81], "has": "function setSigningAddress(address newSigningKey) public onlyOwner {"}
    found: contracts/mason/utils/EIP712Common.sol lines 79-81: function setSigningAddress(address newSigningKey) public onlyOwner { signingKey = newSigningKey; }
- [ok] owner: the owner is set at the block
    {"call": "0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d", "fn": "owner()(address)", "is": "0xb66d49b0c77dc222028458a27a1eee40749089bb"}
    found: 0xb66d49b0c77dc222028458a27a1eee40749089bb
- [ok] ownercode: the owner is an account without code, able to send transactions
    {"code": "0xb66d49b0c77dc222028458a27a1eee40749089bb", "is": "empty"}
    found: empty, 0 bytes
- [ok] keyslot: a signing key is set: a junk signature fails with InvalidSignature, not NoSigningKey
    {"call": "0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d", "fn": "checkWhitelist(bytes)(bool)", "args": ["0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b"], "reverts_with": "0x8baa579f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x8baa579f'})
- [ok] keyzero: with slot 9 zeroed the check reverts NoSigningKey, so slot 9 holds the signing key
    {"call": "0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d", "fn": "checkWhitelist(bytes)(bool)", "args": ["0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b"], "override": {"0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000009": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}, "reverts_with": "0xeac1e662"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xeac1e662'})
- [ok] keyval: the signing key at the block
    {"storage": "0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d", "slot": "0x9", "is": "0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4"}
    found: 0x000000000000000000000000d05f9d82c76076d0af50d14ad7273984d25fa9e4
- [ok] keycode: the signing key's account has no code at the block
    {"code": "0xd05f9d82c76076d0af50d14ad7273984d25fa9e4", "is": "empty"}
    found: empty, 0 bytes
- [ok] wloff: the whitelist sale is off
    {"call": "0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d", "fn": "whitelistIsActive()(bool)", "is": false}
    found: False
- [ok] saleoff: the public sale is off
    {"call": "0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d", "fn": "saleIsActive()(bool)", "is": false}
    found: False
- [ok] minted: no token is minted
    {"call": "0x1210481b1a49c6f8e991c72fc7ff82d4bd2e4b0d", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0

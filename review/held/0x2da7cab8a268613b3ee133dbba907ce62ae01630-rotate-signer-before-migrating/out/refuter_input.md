# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
NFT sale stops minting if its signer key moves to real code

Contract: NFiniTi721 0x2da7cab8a268613b3ee133dbba907ce62ae01630
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2da7cab8a268613b3ee133dbba907ce62ae01630#code)

Why this severity: Breaks only if the minting signer's account takes real code; the owner can replace that key first.

What happens: This 21-piece NFT sale mints a token only with an ECDSA signature from one stored signer key. If that key's account takes real code, minting stops; an EIP-7702 delegation keeps working. The sale is open and nothing is minted yet.

What the team can do: Replace the minting signer with updateAuthorizedSigner before that signer's account moves to real code.

Evidence:
- [mint](https://etherscan.io/address/0x2da7cab8a268613b3ee133dbba907ce62ae01630#code) requires a signature that recovers to authorizedSigner.
- [updateAuthorizedSigner](https://etherscan.io/address/0x2da7cab8a268613b3ee133dbba907ce62ae01630#code) lets the owner, a plain account, replace the signer.

# Sentences of What happens

- what-1: This 21-piece NFT sale mints a token only with an ECDSA signature from one stored signer key.  (checks: mintsig, recover, compare, onlymint, max)
- what-2: If that key's account takes real code, minting stops; an EIP-7702 delegation keeps working.  (checks: recover, compare, ecrecover)
- what-3: The sale is open and nothing is minted yet.  (checks: paused, count)

# Other parts and their checks

- evidence-1: checks mintsig, recover, compare
- evidence-2: checks rotate, owner, ownereoa
- justification: checks recover, compare, rotate, owner, ownereoa
- action: checks rotate, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] mintsig: mint reverts unless the signature is valid
    {"source": "0x2da7cab8a268613b3ee133dbba907ce62ae01630", "file": "NFiniTi721.sol", "line": 2244, "has": "if (!_isValidSignature(tokenId_, signature_)) {"}
    found: NFiniTi721.sol lines 2244-2244: if (!_isValidSignature(tokenId_, signature_)) {
- [ok] recover: the signer is recovered with ECDSA
    {"source": "0x2da7cab8a268613b3ee133dbba907ce62ae01630", "file": "NFiniTi721.sol", "line": 2356, "has": "address signer = ECDSA.recover(messageHash, signature_);"}
    found: NFiniTi721.sol lines 2356-2356: address signer = ECDSA.recover(messageHash, signature_);
- [ok] compare: the recovered address must equal the stored authorizedSigner
    {"source": "0x2da7cab8a268613b3ee133dbba907ce62ae01630", "file": "NFiniTi721.sol", "line": 2358, "has": "return (signer == authorizedSigner);"}
    found: NFiniTi721.sol lines 2358-2358: return (signer == authorizedSigner);
- [ok] ecrecover: the ECDSA library calls the ecrecover precompile, with no ERC-1271 branch
    {"source": "0x2da7cab8a268613b3ee133dbba907ce62ae01630", "file": "NFiniTi721.sol", "line": 2050, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: NFiniTi721.sol lines 2050-2050: address signer = ecrecover(hash, v, r, s);
- [ok] onlymint: mint is where tokens are minted
    {"source": "0x2da7cab8a268613b3ee133dbba907ce62ae01630", "file": "NFiniTi721.sol", "line": 2278, "has": "_safeMint(msg.sender, tokenId_);"}
    found: NFiniTi721.sol lines 2278-2278: _safeMint(msg.sender, tokenId_);
- [ok] rotate: the owner-only updateAuthorizedSigner replaces the signer
    {"source": "0x2da7cab8a268613b3ee133dbba907ce62ae01630", "file": "NFiniTi721.sol", "lines": [2285, 2293], "has": "authorizedSigner = authorizedSigner_;"}
    found: NFiniTi721.sol lines 2285-2293: function updateAuthorizedSigner( address authorizedSigner_ ) external onlyOwner { if (authorizedSigner_ == address(0)) {
- [ok] owner: the owner that can replace the signer is set
    {"call": "0x2da7cab8a268613b3ee133dbba907ce62ae01630", "fn": "owner()(address)", "is": "0xdd8d662e9b077d1fc9fa009c0ffab5d695d00db0"}
    found: 0xdd8d662e9b077d1fc9fa009c0ffab5d695d00db0
- [ok] ownereoa: the owner is an account without code
    {"code": "0xdd8d662e9b077d1fc9fa009c0ffab5d695d00db0", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer: the stored signer key
    {"call": "0x2da7cab8a268613b3ee133dbba907ce62ae01630", "fn": "authorizedSigner()(address)", "is": "0x49f2b1332464189dbfc1e0655b0969e334418ac1"}
    found: 0x49f2b1332464189dbfc1e0655b0969e334418ac1
- [ok] signereoa: the signer account has no code today
    {"code": "0x49f2b1332464189dbfc1e0655b0969e334418ac1", "is": "empty"}
    found: empty, 0 bytes
- [ok] paused: minting is not paused
    {"call": "0x2da7cab8a268613b3ee133dbba907ce62ae01630", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] count: no token has been minted
    {"call": "0x2da7cab8a268613b3ee133dbba907ce62ae01630", "fn": "mintCount()(uint256)", "is": 0}
    found: 0
- [ok] max: the sale is capped at 21 tokens
    {"call": "0x2da7cab8a268613b3ee133dbba907ce62ae01630", "fn": "maxSupply()(uint256)", "is": 21}
    found: 21

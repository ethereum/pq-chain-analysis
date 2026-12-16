---
id: kegarionchainv2-a6fd6411-rotate-signer-before-migrating
format: 2
title: Kegari mint signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer account takes real code; its owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  name: KegariOnChainV2
  code: verified
  code_url: https://etherscan.io/address/0xa6fd6411745f528484762afa0d6985fa1fbe85fa#code
  copies: 2
  family: 0ea1790084e0464c6cd67242f5ca5bb1
  upgradeable: 'no'
  admin: '0xa262d68e71555457227f8e50d110235d71bd6e04'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before moving the owner account to real code.
evidence_level: source
checks:
- id: mint-verify
  source: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  file: src/KegariOnChainV2.sol
  line: 136
  has: require(_verifySignature(hash, sig), "!sig");
  says: minting requires the signature check to pass
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  file: src/KegariOnChainV2.sol
  lines:
  - 165
  - 178
  has: address recovered = ecrecover(hash, v, r, s);
  says: recovery uses ecrecover and the result is compared with signer
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  file: src/KegariOnChainV2.sol
  line: 177
  has: return recovered == signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: set-signer
  source: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  file: src/KegariOnChainV2.sol
  line: 182
  has: function setSigner(address _signer) external onlyOwner { signer = _signer; }
  says: setSigner lets the owner replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  file: src/KegariOnChainV2.sol
  line: 76
  has: modifier onlyOwner() { require(msg.sender == owner, "!owner"); _; }
  says: owner-only functions require msg.sender to be the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  fn: signer()(address)
  is: '0xa262d68e71555457227f8e50d110235d71bd6e04'
  says: the stored signer at the block is 0xa262d68e71555457227f8e50d110235d71bd6e04
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  fn: owner()(address)
  is: '0xa262d68e71555457227f8e50d110235d71bd6e04'
  says: the owner at the block is the same address as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegation
  code: '0xa262d68e71555457227f8e50d110235d71bd6e04'
  is: delegation
  target: '0x3ae1f70cf6da80955936f5599d103fcf62162d10'
  says: the signer account holds an EIP-7702 delegation at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-open
  call: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  fn: mintOpen()(bool)
  is: false
  says: public minting is closed at the block
  for:
  - evidence-3
  - what
- id: open-line
  source: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  file: src/KegariOnChainV2.sol
  line: 115
  has: require(mintOpen, "!open");
  says: public mint reverts while mintOpen is false
  for:
  - what
- id: reopen
  source: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  file: src/KegariOnChainV2.sol
  line: 184
  has: function openMint() external onlyOwner { mintOpen = true; }
  says: the owner can reopen public minting
  for:
  - evidence-3
  - what
- id: owner-mint
  source: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  file: src/KegariOnChainV2.sol
  lines:
  - 89
  - 104
  has: _mint(tokenIds[i], to, svgData[i], signatures[i], to);
  says: ownerMint is owner-only and mints through the same signature check
  for:
  - what
- id: supply
  call: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  fn: totalSupply()(uint256)
  is: 1
  says: one token is minted at the block
  for:
  - notes
- id: token-owner
  call: '0xa6fd6411745f528484762afa0d6985fa1fbe85fa'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xa262d68e71555457227f8e50d110235d71bd6e04'
  says: token 1 is owned by the owner account
  for:
  - notes
- id: owner-nonce
  nonce: '0xa262d68e71555457227f8e50d110235d71bd6e04'
  is: 70
  says: the owner account has sent transactions and is active
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a6fd6411, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): KegariOnChainV2''s mint and ownerMint both
    reach _mintCore, which requires _verifySignature: ecrecover of the hash against the stored signer, with no ERC-1271
    path. At block 26,438,999 signer and owner are the same account 0xa262d68e..., an EIP-7702 delegation (nonce
    70) that still recovers under EIP-8151; public mint is closed but the owner can call openMint, and ownerMint
    is callable now (supply 1, one owner mint used). setSigner is onlyOwner and replaces the signer. A signer account
    taking real code stops recovering until replaced; the fix is to replace the signer key before that account migrates.
    Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show ecrecover compared with signer, setSigner onlyOwner, owner/signer one 7702 account; path open via ownerMint and openMint."
  claims: "103a8ffd668981e2dcf7addab8bd9ec58a469915903461eb4db5e59db9af5190"
related: []
---

## What happens

Minting checks an ECDSA signature against the stored key. The signer is the owner, an EIP-7702 account; public mint is closed, but the owner can reopen it and call ownerMint. The owner can replace the key. If it takes real code, recovery returns nothing and minting stops until the key is replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0xa6fd6411745f528484762afa0d6985fa1fbe85fa#code) recovers mint signatures with ECDSA and requires the recovered address to equal the stored signer.
- [setSigner](https://etherscan.io/address/0xa6fd6411745f528484762afa0d6985fa1fbe85fa#code) lets the owner replace the signer key; owner and signer are the same account at the block.
- The signer account holds an [EIP-7702 delegation](https://etherscan.io/address/0xa262d68e71555457227f8e50d110235d71bd6e04) that keeps working; public mint is closed and the owner can reopen it.

## Reviewer notes

### Mechanism

`_mintCore` (src/KegariOnChainV2.sol, lines 129-144) hashes tokenId, svgData and minter and requires `_verifySignature(hash, sig)` (line 136). `_verifySignature` (lines 165-178) parses a 65-byte signature, calls `ecrecover(hash, v, r, s)` (line 176) and returns `recovered == signer` (line 177). `mint` (line 121) and `ownerMint` (line 102) both reach it through `_mint` (line 126); the constructor also mints token 1 when logoSVG is given a signature. `signer` is storage, set in the constructor (line 65) and replaced by `setSigner`, which is `onlyOwner` (line 182; modifier line 76). At block 26,438,999 `signer()` and `owner()` both return 0xa262d68e71555457227f8e50d110235d71bd6e04, an EIP-7702 delegation to 0x3ae1f70cf6da80955936f5599d103fcf62162d10; its nonce is 70. Public mint is closed (`mintOpen` false) and `openMint` (line 184) can reopen it; `ownerMint` is callable by the owner now. Under EIP-8151 `ecrecover` returns nothing when the recovered account has real code (a 7702 delegation still recovers), so a signature from this key stops matching; the owner rotates `signer` with `setSigner` before migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The signer account holds an EIP-7702 delegation at the block (code 0xef0100...), which EIP-8151 still recovers, so nothing fails with nobody migrating.
- Ruled out: The signed path is not closed: public mint is closed at the block (mintOpen false), but the owner can call openMint and can call ownerMint now.
- Ruled out: No ERC-1271 path and no second signer check: the verified source recovers with ecrecover and compares with signer (lines 165-178).
- Ruled out: No direct mint path: mint and ownerMint both reach _mintCore, which requires _verifySignature (lines 121, 102, 136).
- Ruled out: The signature is used in the same call that mints; no other party re-checks it later.
- Ruled out: This address is in use: totalSupply is 1, token 1 is owned by the owner, and the owner account has nonce 70.
- Ruled out: No replay or trace data exists for this row (dossier scan and use are empty); the finding rests on verified source and state reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

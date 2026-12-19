---
id: upgradeablenft-230152b8-rotate-signer-before-migrating
format: 2
title: NFT minting stops if its signer's account moves to real code unrotated
status: confirmed
severity: INFORMATIONAL
justification: Minting breaks only if the signer's account moves to real code; the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x230152b86eefe4417b625db907e8d5020f55ad4f'
  name: UpgradeableNFT
  code: verified
  code_url: https://etherscan.io/address/0x6539958b984281c583ddad1c3c36de8115f5b18e#code
  proxy_of: '0x6539958b984281c583ddad1c3c36de8115f5b18e'
  copies: 2
  family: 55f865153b7761d1befd0f3b533aaf1c
  upgradeable: 'yes'
  admin: '0xe632ba715a8b6f394691aaa8a9f88192faf425f2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6539958b984281c583ddad1c3c36de8115f5b18e'
  file: src/UpgradeableNFT.sol
  lines:
  - 211
  - 212
  has: require(recovered == _signer, "invalid signature");
  says: the mint signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x6539958b984281c583ddad1c3c36de8115f5b18e'
  file: src/UpgradeableNFT.sol
  lines:
  - 130
  - 133
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x230152b86eefe4417b625db907e8d5020f55ad4f'
  fn: signer()(address)
  is: '0xc8801aca0d2c58ed10ac12e1e33e7bb75db09cb1'
  says: the stored mint signer at the block
  for:
  - action
  - evidence-1
  - what
- id: signer-slot
  code: '0xc8801aca0d2c58ed10ac12e1e33e7bb75db09cb1'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x230152b86eefe4417b625db907e8d5020f55ad4f'
  fn: owner()(address)
  is: '0x56fa7e6ad2fa235fe72be34f1a4e10afe59695a4'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x56fa7e6ad2fa235fe72be34f1a4e10afe59695a4'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x56fa7e6ad2fa235fe72be34f1a4e10afe59695a4'
  is: 14
  says: the owner has sent 14 transactions, so it is a live key
  for:
  - evidence-2
  - justification
- id: nextid
  storage: '0x230152b86eefe4417b625db907e8d5020f55ad4f'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000000b'
  says: '_nextId, the first state variable, is 11: ten tokens have been minted'
  for:
  - what
- id: token10
  call: '0x230152b86eefe4417b625db907e8d5020f55ad4f'
  fn: ownerOf(uint256)(address)
  args:
  - 10
  is: '0x8cb4991b1d2e1aab906682e0706a5ba4c533afe3'
  says: token 10 exists
  for:
  - what
- id: token11
  call: '0x230152b86eefe4417b625db907e8d5020f55ad4f'
  fn: ownerOf(uint256)(address)
  args:
  - 11
  reverts: true
  says: token 11 does not exist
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
- who: r-230152b8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UpgradeableNFT proxy (Ecoin): mint takes only an ECDSA signature that recovers to the one stored
    signer, with no ERC-1271 path and no other mint path; the owner (a live account without code) replaces the signer
    with setSigner. Ten tokens are minted. PQ-17 migration notice, re-rated LOW to INFORMATIONAL. The refuter agreed
    on every part; no corrections. A second issue at this address (transferWithSig) has its own added row.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint accepts only an ECDSA signature equal to _signer (src/UpgradeableNFT.sol:211-212), with no ERC-1271 branch; setSigner (lines 130-133) lets the live owner replace it."
  claims: "564a6341d60feb1bc248f79a967e4fad0a540d13dfcc6b9d6c88db5d2130e3e8"
related: []
---

## What happens

This NFT contract mints a token only with an EIP-712 signature that recovers with ECDSA to one signer key it stores; it has minted ten tokens. If the signer's account moves to real code, minting stops until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x6539958b984281c583ddad1c3c36de8115f5b18e#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x6539958b984281c583ddad1c3c36de8115f5b18e#code) lets the owner, an account that has sent transactions, replace the signer.

## Reviewer notes

### Mechanism

mint (lines 100-121) calls _consumeMintAuth (lines 185-216): it requires a non-zero _signer, an unused nonce and a timestamp within 30 minutes, builds the EIP-712 Mint struct hash, recovers the signer with ECDSA.recover (line 211) and requires it to equal _signer (line 212). There is no ERC-1271 or code-size branch. setSigner (lines 130-133, onlyOwner) replaces _signer. At the block the proxy's signer is 0xc8801aca0d2c58ed10ac12e1e33e7bb75db09cb1, an account with no code and nonce 0 (it signs off chain); the owner is 0x56fa7e6ad2fa235fe72be34f1a4e10afe59695a4, an account with no code and nonce 14, which also owns the ProxyAdmin at the EIP-1967 admin slot. _nextId (slot 0) is 11: tokens 1 to 10 exist and token 11 does not.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _consumeMintAuth uses ECDSA.recover only (lines 210-212).
- Ruled out: an unused implementation: this address is the proxy in use; its signer and owner are set and ten tokens exist. The implementation 0x6539958b984281c583ddad1c3c36de8115f5b18e has signer and owner zero at the block and is not used alone. No other copy is listed in copies_at_block.tsv.gz.
- Ruled out: a key that is unset or already a contract: the signer has no code at the block.
- Ruled out: a direct mint without a signature: the contract has no other mint path; only mint calls _safeMint.
- Ruled out: transferWithSig (lines 172-183) lets a token holder transfer by its own ECDSA signature; a holder whose account takes real code still transfers directly through the ERC-721 functions. That is a separate signed-shortcut notice, not folded in here.
- Ruled out: something that breaks under EIP-8151 with nobody migrating: ECDSA.recover forwards all gas to the precompile (no fixed gas amount), and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

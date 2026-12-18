---
id: cozybears-5c408c32-rotate-signer-before-migrating
format: 2
title: Cozy Bears allowlist signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Allowlist mints stop if the signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c408c32f8d2ae8897673c788dfcf9e11114eb26'
  name: CozyBears
  code: verified
  code_url: https://etherscan.io/address/0x5c408c32f8d2ae8897673c788dfcf9e11114eb26#code
  copies: 1
  upgradeable: 'no'
  admin: '0x604667fc8f9df40e2808abe167a20362b1e79b23'
value:
  usd: 108
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the allowlist signer with setAllowListSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: cmp
  source: '0x5c408c32f8d2ae8897673c788dfcf9e11114eb26'
  file: CozyBears.sol
  line: 1632
  has: allowListSigningAddress ==
  says: allowlistMint compares the recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x5c408c32f8d2ae8897673c788dfcf9e11114eb26'
  file: CozyBears.sol
  line: 1638
  has: ).recover(_signature),
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x5c408c32f8d2ae8897673c788dfcf9e11114eb26'
  file: CozyBears.sol
  lines:
  - 1603
  - 1605
  has: function setAllowListSigner(address _signingAddress) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  source: '0x5c408c32f8d2ae8897673c788dfcf9e11114eb26'
  file: CozyBears.sol
  line: 1624
  has: require(mintIsActive, "Minting is paused");
  says: the public mint needs mintIsActive
  for:
  - what
- id: owner
  call: '0x5c408c32f8d2ae8897673c788dfcf9e11114eb26'
  fn: owner()(address)
  args: []
  is: '0x604667fc8f9df40e2808abe167a20362b1e79b23'
  says: the owner is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5c408c32f8d2ae8897673c788dfcf9e11114eb26'
  fn: allowListSigningAddress()(address)
  args: []
  is: '0x5c0a83276d1f4953d985243559683f68ca9b7790'
  says: the stored signer is set
  for:
  - what
- id: signercode
  code: '0x5c0a83276d1f4953d985243559683f68ca9b7790'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: active
  call: '0x5c408c32f8d2ae8897673c788dfcf9e11114eb26'
  fn: mintIsActive()(bool)
  args: []
  is: 'false'
  says: the public mint is paused
  for:
  - what
- id: supply
  call: '0x5c408c32f8d2ae8897673c788dfcf9e11114eb26'
  fn: totalSupply()(uint256)
  args: []
  is: '171'
  says: 171 minted
  for:
  - notes
- id: max
  call: '0x5c408c32f8d2ae8897673c788dfcf9e11114eb26'
  fn: MAX_SUPPLY()(uint256)
  args: []
  is: '8888'
  says: cap 8,888
  for:
  - notes
- id: ownernonce
  nonce: '0x604667fc8f9df40e2808abe167a20362b1e79b23'
  is: 96
  says: the owner has sent transactions
  for:
  - notes
- id: signernonce
  nonce: '0x5c0a83276d1f4953d985243559683f68ca9b7790'
  is: 0
  says: the signer never sent a transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5c408c32-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: allowlistMint (lines 1630-1647) hashes the caller''s address as an eth_sign message, recovers
    the signature with OpenZeppelin ECDSA (ecrecover, all gas) and requires the result to equal allowListSigningAddress.
    setAllowListSigner (1603-1605, onlyOwner) replaces it. At the block the signer is an account with no code and
    nonce 0, the owner is an account with nonce 96, the public mint is paused (mintIsActive false), and 171 of 8,888
    are minted, so the allowlist path is open. INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter
    agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes and the source matches: allowlistMint compares an ECDSA recovery with a stored signer that the owner can replace through setAllowListSigner, and the owner is live (nonce 96). That makes it an INFORMATIONAL PQ-17 migration notice, impact liveness, with a correct action."
  claims: "a0ccbee16066c10cfd098211ca8d2eb5e23ff1c827dfd6b9195e35e1ffe6aa65"
related: []
---

## What happens

Cozy Bears lets an address mint from the allowlist when it sends a signature from one stored signer key. If that key's account takes real code, allowlist mints fail; an EIP-7702 delegation keeps working. The public mint is paused at the block, and the owner can replace the signer.

## Evidence

- [allowlistMint](https://etherscan.io/address/0x5c408c32f8d2ae8897673c788dfcf9e11114eb26#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- [setAllowListSigner](https://etherscan.io/address/0x5c408c32f8d2ae8897673c788dfcf9e11114eb26#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

allowlistMint (lines 1630-1647) hashes the caller's address as an eth_sign message, recovers the signature with OpenZeppelin ECDSA (ecrecover, all gas) and requires the result to equal allowListSigningAddress. setAllowListSigner (1603-1605, onlyOwner) replaces it. At the block the signer is an account with no code and nonce 0, the owner is an account with nonce 96, the public mint is paused (mintIsActive false), and 171 of 8,888 are minted, so the allowlist path is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: allowlistMint has none (lines 1630-1639).
- Ruled out: a direct path doing the same: mint needs mintIsActive, which is false at the block and only the owner toggles.
- Ruled out: a closed path: allowlistMint has no pause check and supply is 171 of 8,888.
- Ruled out: fixed gas: the recovery uses the ecrecover builtin with all gas (line 245).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

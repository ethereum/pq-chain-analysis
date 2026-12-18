---
id: healthydicks-4b22b621-rotate-signer-before-migrating
format: 2
title: HealthyDicks owner must set a new mint signer before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Allow-list mints fail once the signer account takes real code; the owner can set a new signer key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b22b62161ee54f12f57985bbf6367a50daf5dba'
  name: HealthyDicks
  code: verified
  code_url: https://etherscan.io/address/0x4b22b62161ee54f12f57985bbf6367a50daf5dba#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9c76610760ceac4b376cf3d65be7954ae01003ba'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Call setWhitelistSigningAddress with a plain key before moving the owner account, which is the signer, to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x4b22b62161ee54f12f57985bbf6367a50daf5dba'
  file: contracts/HealthyDicks.sol
  lines:
  - 55
  - 56
  has: require(recoveredAddress == whitelistSigningKey, "Invalid Signature");
  says: the recovered signer must equal the stored signing key
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x4b22b62161ee54f12f57985bbf6367a50daf5dba'
  file: contracts/HealthyDicks.sol
  line: 69
  has: checkClaim(_signature, _maxAmount, _token)
  says: mint, called by the minting user, runs the signature check
  for:
  - what
  - whose
- id: setter
  source: '0x4b22b62161ee54f12f57985bbf6367a50daf5dba'
  file: contracts/HealthyDicks.sol
  lines:
  - 113
  - 115
  has: function setWhitelistSigningAddress(address _newSigningKey) external onlyOwner {
  says: the owner can replace the signing key
  for:
  - action
  - evidence-2
  - justification
- id: setsale
  source: '0x4b22b62161ee54f12f57985bbf6367a50daf5dba'
  file: contracts/HealthyDicks.sol
  lines:
  - 109
  - 111
  has: function setSale(Sale _sale) external onlyOwner {
  says: the owner can switch the sale phase back to an allow-list phase
  for:
  - what
- id: setmax
  source: '0x4b22b62161ee54f12f57985bbf6367a50daf5dba'
  file: contracts/HealthyDicks.sol
  lines:
  - 125
  - 127
  has: function setMaxSupply(uint256 _maxSupply) external onlyOwner {
  says: the owner can raise the supply cap
  for:
  - what
- id: signer
  storage: '0x4b22b62161ee54f12f57985bbf6367a50daf5dba'
  slot: '0x10'
  is: '0x0000000000000000000000009c76610760ceac4b376cf3d65be7954ae01003ba'
  says: the stored signing key is the owner's account
  for:
  - action
  - what
- id: owner
  call: '0x4b22b62161ee54f12f57985bbf6367a50daf5dba'
  fn: owner()(address)
  is: '0x9c76610760ceac4b376cf3d65be7954ae01003ba'
  says: the owner is the same account as the signing key
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0x9c76610760ceac4b376cf3d65be7954ae01003ba'
  is: 14
  says: the owner account has sent transactions and is live
  for:
  - justification
- id: owner-code
  code: '0x9c76610760ceac4b376cf3d65be7954ae01003ba'
  is: empty
  says: the owner account has no code yet
  for:
  - justification
- id: sale
  call: '0x4b22b62161ee54f12f57985bbf6367a50daf5dba'
  fn: sale()(uint8)
  is: '3'
  says: the sale is in public mode, where the signed mint reverts
  for:
  - what
- id: supply
  call: '0x4b22b62161ee54f12f57985bbf6367a50daf5dba'
  fn: totalSupply()(uint256)
  is: '3500'
  says: 3,500 tokens exist
  for:
  - what
- id: maxsupply
  call: '0x4b22b62161ee54f12f57985bbf6367a50daf5dba'
  fn: maxSupply()(uint256)
  is: '3500'
  says: the supply cap is reached
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4b22b621, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: checkClaim requires the ECDSA-recovered address to equal the stored key (55-56), slot 0x10 and owner() are the same live account without code, setWhitelistSigningAddress is owner-only (113-115), and sale()=3 with totalSupply=maxSupply=3500 shows the mint idle while setSale and setMaxSupply can reopen it."
  claims: "53a1dce4f345e7e668882f2489de95a87e5f2dfd61af4ee30e73bfc3a2cdadf8"
related: []
---

## What happens

This NFT's allow-list mint accepts only signatures of one stored key, which is the owner's own account. If that account takes real code, allow-list mints fail; an EIP-7702 delegation keeps working. The mint is idle: the sale is public and all 3,500 tokens exist, but the owner can reopen it.

## Evidence

- [checkClaim](https://etherscan.io/address/0x4b22b62161ee54f12f57985bbf6367a50daf5dba#code) recovers the signer with ECDSA and requires it to equal the stored signing key.
- [setWhitelistSigningAddress](https://etherscan.io/address/0x4b22b62161ee54f12f57985bbf6367a50daf5dba#code) lets the owner replace the signing key.

## Reviewer notes

### Mechanism

mint (HealthyDicks.sol, lines 69-82) runs the checkClaim modifier (lines 47-58): it builds an EIP-712 digest over the caller, the max amount and a token string, recovers the signer with OpenZeppelin ECDSA (plain ecrecover, line 169 of ECDSA.sol) and requires it to equal whitelistSigningKey (storage slot 16). At the block slot 16 holds 0x9c76...03ba, which is also owner() (slot 8), an account without code (nonce 14). mint also requires sale to be CODE or WHITELIST; sale is SALE (3), and totalSupply equals maxSupply (3,500), so the signed path is idle. The owner can reopen it with setSale (lines 109-111) and setMaxSupply (lines 125-127), and can replace the key with setWhitelistSigningAddress (lines 113-115). publicMint (lines 60-67) and airdrop (owner only, lines 94-98) mint without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: checkClaim has none (lines 47-58).
- Ruled out: a path closed for good: the owner is a live account without code and can call setSale and setMaxSupply.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all remaining gas; the scan found no constant.
- Ruled out: locked funds: the contract held 0 ETH at the block and the owner's withdraw (lines 100-103) needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

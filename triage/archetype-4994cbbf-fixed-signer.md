---
id: archetype-4994cbbf-fixed-signer
format: 2
title: Referral mints fail if the collection's fixed affiliate key gets real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key's account takes real code; nothing replaces the key, and affiliates cannot make it
  vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x4994cbbfdc181622887a7282aae2aad8e0f33051"
  name: "Archetype"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4994cbbfdc181622887a7282aae2aad8e0f33051#code
  proxy_of: "0xf657758befd6d8c054ccb824ecd74f39cc96f042"
  copies: 1
  family:
  upgradeable:
  admin: "0xd4cb760c3684707c7c458506fc83cf793134a7c4"
value:
  usd: 18
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the affiliate signer's account free of real code, or deploy a new collection with another signer before it
  migrates.
evidence_level: source
checks:
- id: recover
  source: '0xf657758befd6d8c054ccb824ecd74f39cc96f042'
  file: contracts/Archetype.sol
  lines:
  - 728
  - 731
  has: address signer = ECDSA.recover(signedMessagehash, signature);
  says: the affiliate signature is recovered with ECDSA and must equal the stored affiliate signer
  for:
  - evidence-1
  - justification
  - what
- id: optional
  source: '0xf657758befd6d8c054ccb824ecd74f39cc96f042'
  file: contracts/Archetype.sol
  lines:
  - 659
  - 664
  has: validateAffiliate(affiliate, signature, config.affiliateSigner);
  says: the signature is checked only when a mint names an affiliate
  for:
  - what
- id: init
  source: '0xf657758befd6d8c054ccb824ecd74f39cc96f042'
  file: contracts/Archetype.sol
  line: 181
  has: config = config_;
  says: initialize writes the whole config, the affiliate signer included
  for:
  - evidence-2
  - justification
  - what
- id: who-sends
  source: '0xf657758befd6d8c054ccb824ecd74f39cc96f042'
  file: contracts/Archetype.sol
  lines:
  - 194
  - 199
  has: ) external payable {
  says: 'mint is external: the buyer sends it with the affiliate signature'
  for:
  - what
  - justification
  - notes
- id: clone
  bytecode: '0x4994cbbfdc181622887a7282aae2aad8e0f33051'
  has: 363d3d373d3d3d363d73f657758befd6d8c054ccb824ecd74f39cc96f0425af4
  says: the address is an EIP-1167 clone of 0xf657758befd6d8c054ccb824ecd74f39cc96f042
  for:
  - evidence-2
  - what
  - action
- id: cfg
  call: '0x4994cbbfdc181622887a7282aae2aad8e0f33051'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000001400000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa93830000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001f40000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000043697066733a2f2f626166796265696861357972336f616e653374326d636e6a79703234736775346433657161656a697a326c756f62796b677565626c7236736176692f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000bb8000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000007d0000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000003e8'
  says: config() names the affiliate signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383
  for:
  - evidence-2
  - what
  - justification
- id: signercode
  code: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: empty
  says: the affiliate signer account has no code at the block
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383'
  is: 1
  says: the affiliate signer account has sent 1 transactions
  for:
  - notes
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- archetype-1629da08-fixed-signer
---

## What happens

This NFT collection clones Archetype code. A mint that names an affiliate needs that affiliate's address signed by a key written once at setup. If that key's account takes real code, such mints revert: affiliates lose the referral and cannot make it vouch. Mints without an affiliate still work.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0xf657758befd6d8c054ccb824ecd74f39cc96f042#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [This clone](https://etherscan.io/address/0x4994cbbfdc181622887a7282aae2aad8e0f33051#code) delegates to that code; its stored affiliate signer, [0x1f28...9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0xf657758befd6d8c054ccb824ecd74f39cc96f042 (verified), the code of the card archetype-1629da08-fixed-signer. Mints that name an affiliate call validateAffiliate, which recovers the signer of the affiliate address with ECDSA.recover and reverts unless it equals config.affiliateSigner. The config, signer included, is written only by the one-time initialize; no setter writes affiliateSigner and the clone has no upgrade path. At the block config() names signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code, nonce 1). Affiliates send the key's signature and lose the referral when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0xf657758befd6d8c054ccb824ecd74f39cc96f042 (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,690,000: 0xd4cb760c3684707c7c458506fc83cf793134a7c4
- Routescan for 0x4994cbbfdc181622887a7282aae2aad8e0f33051: verified, name Archetype
- Sourcify for 0xf657758befd6d8c054ccb824ecd74f39cc96f042: verified, name Archetype
- value at block 26,690,000: 0.01 ETH + 0 priced tokens = $18
- Ruled out: an ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: a setter for the signer: only initialize writes the config, and it runs once.
- Not read: whether a sale is open at the block, or whose ETH the clone holds.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of archetype-1629da08-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).

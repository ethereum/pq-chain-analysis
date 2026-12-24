---
id: archetype-84c8e905-fixed-signer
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
  address: "0x84c8e905e9fb88223f7639d7287ec4d21acb340f"
  name: "Archetype"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x84c8e905e9fb88223f7639d7287ec4d21acb340f#code
  proxy_of: "0x4a92f3f55e1eb33c01f04d98457297fc161621f6"
  copies: 1
  family:
  upgradeable:
  admin: "0xca75f9d1f6a5fd53c20bb0899e5f7a44b3a8e811"
value:
  usd: 0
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
- id: aff
  source: '0x4a92f3f55e1eb33c01f04d98457297fc161621f6'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 388
  - 401
  has: if (signer != affiliateSigner) {
  says: the recovered signer must be the stored affiliate signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: call
  source: '0x4a92f3f55e1eb33c01f04d98457297fc161621f6'
  file: contracts/ArchetypeLogic.sol
  lines:
  - 191
  - 198
  has: if (args.affiliate != address(0)) {
  says: the check runs only when an affiliate is named
  for:
  - justification
  - what
- id: init
  source: '0x4a92f3f55e1eb33c01f04d98457297fc161621f6'
  file: contracts/Archetype.sol
  lines:
  - 61
  - 99
  has: config = config_;
  says: the one-time setup writes the configuration, the signer included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same transaction
  for:
  - justification
  - what
- id: clone
  bytecode: '0x84c8e905e9fb88223f7639d7287ec4d21acb340f'
  has: 363d3d373d3d3d363d734a92f3f55e1eb33c01f04d98457297fc161621f65af4
  says: the address is an EIP-1167 clone of 0x4a92f3f55e1eb33c01f04d98457297fc161621f6
  for:
  - evidence-2
  - what
  - action
- id: cfg
  call: '0x84c8e905e9fb88223f7639d7287ec4d21acb340f'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000001200000000000000000000000001f285dd528cf4cde3081c6d48d9df7a4f8fa9383000000000000000000000000ca75f9d1f6a5fd53c20bb0899e5f7a44b3a8e811000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000043697066733a2f2f6261667962656965746461377378766f6972673368776b697a757777707475747863693632737664783270633670696c6d78756862356a337165792f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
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
- archetype-d9b02d64-fixed-signer
---

## What happens

This NFT collection clones Archetype code. A mint that names an affiliate needs that affiliate's address signed by a key written once at setup. If that key's account takes real code, such mints revert: affiliates lose the referral and cannot make it vouch. Mints without an affiliate still work.

## Evidence

- [validateAffiliate](https://etherscan.io/address/0x4a92f3f55e1eb33c01f04d98457297fc161621f6#code) recovers the signature with ECDSA and reverts unless it is the stored affiliate signer.
- [This clone](https://etherscan.io/address/0x84c8e905e9fb88223f7639d7287ec4d21acb340f#code) delegates to that code; its stored affiliate signer, [0x1f28...9383](https://etherscan.io/address/0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383), has no code.

## Reviewer notes

### Mechanism

EIP-1167 clone of 0x4a92f3f55e1eb33c01f04d98457297fc161621f6 (verified), the code of the card archetype-d9b02d64-fixed-signer. Mints that name an affiliate call validateAffiliate, which recovers the signer of the affiliate address with ECDSA.recover and reverts unless it equals config.affiliateSigner. The config, signer included, is written only by the one-time initialize; no setter writes affiliateSigner and the clone has no upgrade path. At the block config() names signer 0x1f285dd528cf4cde3081c6d48d9df7a4f8fa9383 (no code, nonce 1). Affiliates send the key's signature and lose the referral when it is refused; they cannot make it vouch and no function called directly replaces it: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0x4a92f3f55e1eb33c01f04d98457297fc161621f6 (fixed in the code)
- the clone's target: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,690,000: 0xca75f9d1f6a5fd53c20bb0899e5f7a44b3a8e811
- Sourcify and Routescan for 0x84c8e905e9fb88223f7639d7287ec4d21acb340f: not verified
- Sourcify for 0x4a92f3f55e1eb33c01f04d98457297fc161621f6: verified, name Archetype
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 or code-first path: validateAffiliate uses plain ECDSA.recover and compares the address.
- Ruled out: a setter for the signer: only initialize writes the config, and it runs once.
- Not read: whether a sale is open at the block, or whose ETH the clone holds.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of archetype-d9b02d64-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).

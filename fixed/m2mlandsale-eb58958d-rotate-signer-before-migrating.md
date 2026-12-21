---
id: m2mlandsale-eb58958d-rotate-signer-before-migrating
format: 2
title: Land sale's signed mints stop if its mint signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xeb58958de101de186d5b3f18245875f8cccd5629"
  name: "M2MLandSale"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeb58958de101de186d5b3f18245875f8cccd5629#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5b7a0575f99c131f47b3a387c69269576ecc3f24"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh mint signer with setMintSigner before the current signer key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0xeb58958de101de186d5b3f18245875f8cccd5629"
  file: "M2MlandSle/M2MLandSale.sol"
  line: 338
  has: "if (ECDSA.recover(_hashTypedDataV4(structHash), signature) != mintSigner) revert InvalidSignature();"
  says: every mint recovers the mint signer's signature with ECDSA
  for: [what, evidence-1, notes]
- id: signed-other-key
  call: "0xeb58958de101de186d5b3f18245875f8cccd5629"
  data: "0x3d268c6100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041937c8bdccd6711f9b10968beb454057bc73e7b2bc1601dc13052078370e657be359672546d141730ddbc4b6b52483f52b8fa723d2197285e55e059eefcc8daf91b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8baa579f"
  says: a mint signed by another key is refused (InvalidSignature)
  for: [what, evidence-1]
- id: signer
  call: "0xeb58958de101de186d5b3f18245875f8cccd5629"
  fn: "mintSigner()(address)"
  is: "0xcf3c64501e1235defa76ca9fb55e45fcf86e71d3"
  says: the signer is 0xcf3c...71d3
  for: [evidence-2]
- id: signer-code
  code: "0xcf3c64501e1235defa76ca9fb55e45fcf86e71d3"
  is: "empty"
  says: the signer is a plain key
  for: [justification]
- id: setter
  source: "0xeb58958de101de186d5b3f18245875f8cccd5629"
  file: "M2MlandSle/M2MLandSale.sol"
  line: 715
  has: "function setMintSigner(address signer) external onlyOwner {"
  says: the owner replaces the signer
  for: [justification, action, notes]
- id: setter-other
  call: "0xeb58958de101de186d5b3f18245875f8cccd5629"
  data: "0xe84a9728000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: anyone but the owner is refused
  for: [evidence-2]
- id: setter-owner
  call: "0xeb58958de101de186d5b3f18245875f8cccd5629"
  data: "0xe84a9728000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x5b7a0575f99c131f47b3a387c69269576ecc3f24"
  is: "0x"
  says: the owner's call is accepted
  for: [evidence-2, action]
- id: owner
  call: "0xeb58958de101de186d5b3f18245875f8cccd5629"
  fn: "owner()(address)"
  is: "0x5b7a0575f99c131f47b3a387c69269576ecc3f24"
  says: the owner is 0x5b7a...3f24
  for: [evidence-2]
- id: no-1271
  bytecode: "0xeb58958de101de186d5b3f18245875f8cccd5629"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: sale-active
  call: "0xeb58958de101de186d5b3f18245875f8cccd5629"
  fn: "saleActive()(bool)"
  is: true
  says: the sale is active
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint, mintBatch and exemptMint all call _verifySigner (ECDSA.recover == mintSigner, line 338); setMintSigner is the owner's (715), accepted on chain."
  claims: "1a4cdeba98b582e231e2ac6f2d458a6145397f0400f9f5743a34dc2242f725bf"
related: []
---

## What happens

This land sale mints only with a signature from its mint signer key, recovered with ECDSA. If that key's account
takes real code, mints stop until the owner sets another signer with setMintSigner.

## Evidence

- [_verifySigner](https://etherscan.io/address/0xeb58958de101de186d5b3f18245875f8cccd5629#code) recovers the mint signature with ECDSA and refuses any other
  signer.
- [The sale](https://etherscan.io/address/0xeb58958de101de186d5b3f18245875f8cccd5629#readContract) is active and names its mint signer, a plain key, and an
  owner who alone can replace it.

## Reviewer notes

### Mechanism

mint, mintBatch and exemptMint call _verifySigner (lines 337-339), which requires ECDSA.recover to return the stored
mintSigner. setMintSigner (line 715) is the owner's. Under EIP-8151 a signer whose account has real code is not
recovered, so mints stop.

### Checks

- Header facts at block 26,590,000; row 263 of the post-snapshot rows (#465, task #534), family `0x0616c26d`.
- The mint signer has nonce 0; the owner, also the treasury, is a plain key with nonce 14.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #534).

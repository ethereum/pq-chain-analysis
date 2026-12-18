---
id: cryptrippoolv6-8e7e6e54-rotate-signer-before-migrating
format: 2
title: NFT pool's signed deposits stop if its quote signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the quote signer's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8e7e6e5404df8bc69552323e42fb1628f2c97f99"
  name: "CryptRipPoolV6"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8e7e6e5404df8bc69552323e42fb1628f2c97f99#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3303c4350259c2b8f3c560b2ec70ad3ed87a5e72"
value:
  usd: 6
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh quote signer with setQuoteSigner before the current signer key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: "0x8e7e6e5404df8bc69552323e42fb1628f2c97f99"
  file: src/CryptRipPoolV6.sol
  line: 141
  has: "if (ECDSA.recover(digest, signature) != quoteSigner) revert InvalidQuote();"
  says: a deposit recovers its quote's signer with ECDSA and requires the stored quote signer
  for: [what, evidence-1]
- id: deposit-foreign
  call: "0x8e7e6e5404df8bc69552323e42fb1628f2c97f99"
  data: "0x88f9f24c0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000006b18cd90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xf8618030"
  says: a deposit with a quote signed by anyone else is refused (InvalidQuote)
  for: [what, evidence-1]
- id: set-signer
  source: "0x8e7e6e5404df8bc69552323e42fb1628f2c97f99"
  file: src/CryptRipPoolV6.sol
  lines: [131, 132]
  has: "function setQuoteSigner(address next) external { if (msg.sender != owner) revert Unauthorized();"
  says: the owner replaces the quote signer
  for: [justification, action]
- id: set-signer-owner
  call: "0x8e7e6e5404df8bc69552323e42fb1628f2c97f99"
  data: "0x56ce180a000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x3303c4350259c2b8f3c560b2ec70ad3ed87a5e72"
  is: "0x"
  says: the owner's call is accepted
  for: [evidence-2]
- id: quote-signer
  call: "0x8e7e6e5404df8bc69552323e42fb1628f2c97f99"
  fn: quoteSigner()(address)
  is: "0x0aaecb86850103fd655765f80bf5e815e19fcd5d"
  says: the quote signer is 0x0aae...cd5d
  for: [evidence-2]
- id: signer-code
  code: "0x0aaecb86850103fd655765f80bf5e815e19fcd5d"
  is: empty
  says: the quote signer is a plain key
  for: [justification]
- id: owner
  call: "0x8e7e6e5404df8bc69552323e42fb1628f2c97f99"
  fn: owner()(address)
  is: "0x3303c4350259c2b8f3c560b2ec70ad3ed87a5e72"
  says: the owner is 0x3303...5e72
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
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchDepositNFTs requires ECDSA.recover to equal quoteSigner (line 141); setQuoteSigner is the owner's (131-132); the signer is a plain key; ownerBatchSeed is the owner's own path."
  claims: "2fbb43f0b32bd21aeb5cf3098d06f12b77f8dab92d6b748617a8c3db2225548b"
related: []
---

## What happens

This NFT pack pool takes NFT deposits only with a quote signed by its quote signer key, recovered with ECDSA. If the
signer key's account takes real code, deposits stop until the owner sets another signer with setQuoteSigner.

## Evidence

- [batchDepositNFTs](https://etherscan.io/address/0x8e7e6e5404df8bc69552323e42fb1628f2c97f99#code) recovers the quote's signer with ECDSA and refuses any
  other signer.
- [The pool](https://etherscan.io/address/0x8e7e6e5404df8bc69552323e42fb1628f2c97f99#readContract) names its quote signer, a plain key, and an owner who can
  replace it.

## Reviewer notes

### Mechanism

batchDepositNFTs (lines 138-144) builds an EIP-712 digest over the depositor, items, deadline and nonce and requires
ECDSA.recover to return the stored quote signer (line 141). setQuoteSigner (lines 131-136) is the owner's. Under
EIP-8151 a signer whose account has real code is not recovered, so signed deposits stop; buying packs, claims and the
owner's own seeding take no signature.

### Checks

- Header facts at block 26,590,000; row 519 of the post-snapshot rows (#465, task #604), family `0x8cef999b`.
- The quote signer has nonce 0; the owner is an EIP-7702 delegated account (nonce 2,151). No NFT is active in the pool.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).

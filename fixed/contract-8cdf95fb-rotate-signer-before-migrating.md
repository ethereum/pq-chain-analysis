---
id: contract-8cdf95fb-rotate-signer-before-migrating
format: 2
title: Mint signer key of an ERC-1155 drop must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Mint signatures stop counting if the signer takes real code; the owner can swap the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8cdf95fbd7cff3400ab2eced32848df32ae1f5cd'
  code: bytecode
  code_url: https://etherscan.io/address/0x8cdf95fbd7cff3400ab2eced32848df32ae1f5cd#code
  proxy_of: '0xe03d2229138f3cfb84067d51dcb85dc8c72a4483'
  copies: 2
  family: cef46c7065b642555826d7ac45b6adc0
  upgradeable: 'no'
  admin: '0x32b98ee16e64c9b9cebc38eac912409e9591f0cc'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with the owner's setter before the key holder moves that account to real code.
evidence_level: bytecode
checks:
- id: mintsel
  bytecode: '0xe03d2229138f3cfb84067d51dcb85dc8c72a4483'
  has: 63c4cc93a314610f5f57
  says: the implementation dispatches selector 0xc4cc93a3, the signed mint function
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0xe03d2229138f3cfb84067d51dcb85dc8c72a4483'
  has: 600093849182805260015afa156144ec5781516001600160a01b038116156144e6579190565b5060019056
  says: a static call to precompile 1 (ecrecover) with all gas, returning the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xe03d2229138f3cfb84067d51dcb85dc8c72a4483'
  has: 60115460601c6001600160a01b03909116036110c257
  says: the recovered address is compared with the upper 20 bytes of slot 0x11 and a mismatch jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: signerread
  call: '0x8cdf95fbd7cff3400ab2eced32848df32ae1f5cd'
  data: '0xdc61223b'
  is: '0x000000000000000000000000f06858ed798b084bc69e88a87e6730df7d015638'
  says: the stored signer getter returns 0xf06858ed798b084bc69e88a87e6730df7d015638
  for:
  - evidence-2
  - what
- id: signercode
  code: '0xf06858ed798b084bc69e88a87e6730df7d015638'
  is: empty
  says: the signer has no code
  for:
  - evidence-2
- id: signernonce
  nonce: '0xf06858ed798b084bc69e88a87e6730df7d015638'
  is: 0
  says: the signer has never sent a transaction
  for:
  - evidence-2
- id: setter
  bytecode: '0xe03d2229138f3cfb84067d51dcb85dc8c72a4483'
  has: 6114706134d3565b611478613789565b6001600160a01b0381169081156114c9576001600160601b036011549181199060601b169116176011557f
  says: selector 0x9572a86c runs the owner check, rejects the zero address and rewrites the upper 20 bytes of slot
    0x11
  for:
  - action
  - evidence-3
  - justification
  - what
- id: onlyowner
  bytecode: '0xe03d2229138f3cfb84067d51dcb85dc8c72a4483'
  has: 6006546001600160a01b0316330361379d57
  says: the owner check compares the caller with the address in slot 6
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x8cdf95fbd7cff3400ab2eced32848df32ae1f5cd'
  fn: owner()(address)
  is: '0x32B98eE16E64c9B9cebC38Eac912409e9591F0cC'
  says: the owner is 0x32b98ee16e64c9b9cebc38eac912409e9591f0cc
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0x32b98ee16e64c9b9cebc38eac912409e9591f0cc'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8cdf95fb, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Thirdweb-style ERC-1155 drop (a 45-byte clone of unverified implementation 0xe03d2229; this row stands
    for 2 clones, this card is this address only; holds about 0.00035 ETH): the signed mint recovers with ECDSA
    and compares with the stored signer, which has never sent a transaction and has no code; the owner, an account
    without code, replaces it with the setter; no ERC-1271 path: INFORMATIONAL PQ-17 notice, candidate (unverified,
    bytecode). Refuter agreed, no objections; it did not trace the Merkle-allowlist mint paths and the card claims
    only the signed one. whose null; the action names the owner''s setter.'
related: []
---

## What happens

This ERC-1155 mint drop mints to a caller whose request is signed by a stored signer key. It recovers the signature with ECDSA and reverts if it is not that key. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- The mint function in the [implementation](https://etherscan.io/address/0xe03d2229138f3cfb84067d51dcb85dc8c72a4483#code) recovers the signature and compares it with the stored signer (unverified, read as bytecode).
- The [stored signer](https://etherscan.io/address/0xf06858ed798b084bc69e88a87e6730df7d015638) is an account that has never sent a transaction and holds no code.
- The [owner](https://etherscan.io/address/0x32b98ee16e64c9b9cebc38eac912409e9591f0cc), an account without code, is the only caller of the setter that replaces the key.

## Reviewer notes

### Mechanism

The address is a clone of an unverified ERC-1155 drop (implementation 0xe03d...4483). The mint function (selector 0xc4cc93a3) hashes the request with the caller, recovers the signature with the ecrecover precompile (OpenZeppelin-style tryRecover, all gas forwarded, 65-byte signatures only), and compares the result with the upper 20 bytes of storage slot 0x11; a mismatch reverts. No ERC-1271 call sits on that path. Setter 0x9572a86c first runs the owner check (slot 6 holds the owner), rejects the zero address and rewrites the upper 20 bytes of slot 0x11. Read from bytecode only; no source or decompiled text was used.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the signature path goes straight from tryRecover to the slot compare.
- Ruled out: a dead owner: owner() is an account without code that has sent 9 transactions, so the setter can be called.
- Ruled out: a second mint path that skips the signature: not read; other mint selectors (Merkle allowlist roots exist) were not traced.
- Ruled out: use: nobody called the contract in the 90 days before the block; it holds 0.00035 ETH and mintActive() is true.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.

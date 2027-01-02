---
id: contract-62b3aa5a-trust-wallet-barz-passkey
format: 2
title: Barz wallet signs with a P-256 passkey a quantum attacker could recover
status: confirmed
severity: MEDIUM
justification: 'The fix needs a post-quantum verification facet and the owner swapping to it: MEDIUM.'
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62b3aa5a0b99074b5d8a983c130845cef930057e'
  code: decompiled
  code_url: code/0xe152e0d0626438840037db419d2e66fa32002f1ee719b1dbe2892314bc67b6de.sol
  copies: 32505
  family: '0xe152e0d0626438840037db419d2e66fa32002f1ee719b1dbe2892314bc67b6de'
  admin: '0x0000000000000000000000000000000000000020'
value:
  usd: 151
  whose: users
  basis: held
activity:
  txs_90d: 287
impact: funds-loss
action: Offer a post-quantum verification facet that Barz owners can install with diamondCut, then ask owners to
  switch.
evidence_level: bytecode
checks:
- id: ownerkey
  call: '0x62b3aa5a0b99074b5d8a983c130845cef930057e'
  fn: owner()(bytes)
  is: '0x795b08bc1217d197f6fcf156414374252377f2e92ec89cfb8eda399844176d81f54fe57d36d739dc606acf4b3cce258497c9b7bf919e48e740b9cfaa43872307'
  says: the wallet's owner is a 64-byte P-256 public key
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: vfacet
  call: '0x62b3aa5a0b99074b5d8a983c130845cef930057e'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x8dd50121'
  is: '0xee1af8e967ec04c84711842796a5e714d2fd33e6'
  says: validateOwnerSignature runs in facet 0xee1a…33e6
  for:
  - evidence-1
  - justification
  - what
- id: isvfacet
  call: '0x62b3aa5a0b99074b5d8a983c130845cef930057e'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1626ba7e'
  is: '0xee1af8e967ec04c84711842796a5e714d2fd33e6'
  says: isValidSignature runs in the same facet
  for:
  - evidence-1
- id: uofacet
  call: '0x62b3aa5a0b99074b5d8a983c130845cef930057e'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x3a871cdd'
  is: '0xfde53272dcd7938d16e031a6989753c321728332'
  says: validateUserOp is installed
  for:
  - what
- id: cutfacet
  call: '0x62b3aa5a0b99074b5d8a983c130845cef930057e'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0x0b9504140771c3688ff041917192277d2f52e1e0'
  says: diamondCut is installed, so facets can be replaced
  for:
  - action
  - justification
- id: p256
  bytecode: '0xee1af8e967ec04c84711842796a5e714d2fd33e6'
  has: ffffffff00000001000000000000000000000000ffffffffffffffffffffffff
  says: the verification facet holds the P-256 field prime
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x62b3aa5a0b99074b5d8a983c130845cef930057e'
  is: '83818229081683072'
  says: the wallet holds about 0.084 ETH
  for:
  - what
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review14 (facet source, facet sample, family balances)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-62b3aa5a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'moved: Quantum exposure: a Barz account holding 0.084 ETH under a P-256 passkey owner; installing a post-quantum
    facet needs the owner''s own signature and none exists today: MEDIUM. Pattern PQ-9 to PQ-12 (owner keys of a
    wallet that holds its own assets), as PR #81''s verifier read patterns.md. Refuter agreed with the facts.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: re-run: a real operation of this wallet passes, and is refused once another P-256 key is stored as owner; the owner's own diamondCut swaps the verification facet."
  claims: "21c4d0e24bf633576414ea694fe24e8580254f70515aaadbbe262091ba298bf2"
related: []
---

## What happens

This Barz wallet routes its signature checks for operations and ERC-1271 to a verification facet that checks a stored P-256 passkey. A quantum attacker who recovers that key from its public key signs operations and takes the wallet's funds.

## Evidence

- [Wallet code](https://etherscan.io/address/0x62b3aa5a0b99074b5d8a983c130845cef930057e#code) delegates validateOwnerSignature and isValidSignature to facet 0xee1a…33e6.
- [Facet 0xee1a…33e6](https://etherscan.io/address/0xee1af8e967ec04c84711842796a5e714d2fd33e6#code) holds the P-256 field prime; owner() returns a 64-byte public key.

## Reviewer notes

### Mechanism

The 573-byte diamond proxy looks up the facet for msg.sig and delegatecalls it, reverting with 'Barz: Function does not exist' for unknown selectors. validateOwnerSignature (0x8dd50121) and isValidSignature (0x1626ba7e) both resolve to facet 0xee1a…33e6, whose code holds the secp256r1 field prime. owner() on the wallet returns a 64-byte uncompressed P-256 public key. diamondCut (0x1f931c1c) resolves to facet 0x0b95…e1e0, so the verification facet can be replaced by a call to the wallet itself; a post-quantum replacement needs a new facet first and then this owner's switch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a LOW rating: no setting held by one operator removes the exposure; rotating the passkey swaps one P-256 key for another.
- Ruled out: an empty wallet: it holds about 0.084 ETH at the block and was called 287 times in the 90 days before it.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).

---
id: hoppicarrot-7b1a1bd0-rotate-signer-before-migrating
format: 2
title: HoppiCarrot free-mint signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Free mints stop working if the signer moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b1a1bd0dfaea532b90e3906d0bd930996c8b209'
  name: HoppiCarrot
  code: verified
  code_url: https://etherscan.io/address/0xa801896242e6f7ccbe3736b0cea8dd7a3a62f549#code
  proxy_of: '0xa801896242e6f7ccbe3736b0cea8dd7a3a62f549'
  copies: 2
  family: 133ede4ecd8d566081f99ab3d7f57284
  upgradeable: 'yes'
  admin: '0xc54a14635eb2d33c590bb84a5fe55281f69ede49'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 42
impact: liveness
action: Replace the free-mint signer with setFreeMintValidator before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa801896242e6f7ccbe3736b0cea8dd7a3a62f549'
  file: contracts/HoppiCarrot.sol
  line: 476
  has: ECDSAUpgradeable.recover(digest, signature);
  says: the signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xa801896242e6f7ccbe3736b0cea8dd7a3a62f549'
  file: contracts/HoppiCarrot.sol
  lines:
  - 479
  - 481
  has: function setFreeMintValidator
  says: setFreeMintValidator replaces the signer and is owner-only
  for:
  - action
  - justification
- id: toggle
  source: '0xa801896242e6f7ccbe3736b0cea8dd7a3a62f549'
  file: contracts/HoppiCarrot.sol
  line: 490
  has: function toggleFreeMintEnabled(uint256 typeId) external onlyOwner
  says: the owner toggles free mint per type
  for:
  - what
- id: owner
  call: '0x7b1a1bd0dfaea532b90e3906d0bd930996c8b209'
  fn: owner()(address)
  is: '0x274851D66ea94d3E888133Ab00F98526B1772743'
  says: the owner at the block
  for:
  - action
  - justification
- id: off0
  call: '0x7b1a1bd0dfaea532b90e3906d0bd930996c8b209'
  fn: isFreeMintEnabled(uint256)(bool)
  args:
  - '0'
  is: false
  says: free mint is off for type 0
  for:
  - what
- id: off1
  call: '0x7b1a1bd0dfaea532b90e3906d0bd930996c8b209'
  fn: isFreeMintEnabled(uint256)(bool)
  args:
  - '1'
  is: false
  says: free mint is off for type 1
  for:
  - what
- id: off2
  call: '0x7b1a1bd0dfaea532b90e3906d0bd930996c8b209'
  fn: isFreeMintEnabled(uint256)(bool)
  args:
  - '2'
  is: false
  says: free mint is off for type 2
  for:
  - what
- id: off3
  call: '0x7b1a1bd0dfaea532b90e3906d0bd930996c8b209'
  fn: isFreeMintEnabled(uint256)(bool)
  args:
  - '3'
  is: false
  says: free mint is off for type 3
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7b1a1bd0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyFreeMint compares freeMintSignerAddress with ECDSA recover (HoppiCarrot.sol:476); setFreeMintValidator is onlyOwner; no ERC-1271 path; free mint off for types 0-3, as the card says."
  claims: "931d457e3d7f57e4649e80cbbd2d39dfe58c42a4a4e8c65141294d720f037de0"
related: []
---

## What happens

HoppiCarrot grants a free mint when a stored signer key signs the claim with ECDSA. A signer that moves its account to real code stops counting; an EIP-7702 delegation keeps working. Free mint is switched off for types 0 to 3 now; the owner can switch it on.

## Evidence

- [_verifyFreeMint](https://etherscan.io/address/0x7b1a1bd0dfaea532b90e3906d0bd930996c8b209#code) compares the stored signer with the ECDSA recovery of the signature.

## Reviewer notes

### Mechanism

freeMint (line 408) requires _verifyFreeMint, which compares freeMintSignerAddress with ECDSAUpgradeable.recover of the signature (lines 469-477). No ERC-1271 path. setFreeMintValidator (onlyOwner, line 479) replaces the key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: _verifyFreeMint has none (lines 469-477).
- Ruled out: a direct owner call doing the same act for users: devMint mints for the owner only, the user's claim needs the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

---
id: smartwallet-00000000-rotate-signer-before-migrating
format: 2
title: Wallet owner must hand over ownership before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures for the wallet stop counting once the owner takes real code; ownership can be handed over
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000000001b6ce5744c85c1756959a5deb163'
  name: SmartWallet
  code: verified
  code_url: https://etherscan.io/address/0x0000000000001b6ce5744c85c1756959a5deb163#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0734d56da60852a03e2aafae8a36ffd8c12b32f1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x0000000000001b6ce5744c85c1756959a5deb163'
  file: SmartWallet.sol
  line: 530
  has: contract SmartWallet is
  says: the contract is named SmartWallet
  for:
  - name
- id: isvalid
  source: '0x0000000000001b6ce5744c85c1756959a5deb163'
  file: SmartWallet.sol
  lines:
  - 1089
  - 1096
  has: ECDSA.recover(digest, signature) == owner()
  says: isValidSignature returns its magic value when the recovered address equals owner()
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x0000000000001b6ce5744c85c1756959a5deb163'
  file: SmartWallet.sol
  lines:
  - 231
  - 235
  has: function transferOwnership(address newPotentialOwner)
  says: the owner can name a new potential owner (onlyOwner)
  for:
  - action
  - justification
  - what
- id: accept
  source: '0x0000000000001b6ce5744c85c1756959a5deb163'
  file: SmartWallet.sol
  lines:
  - 265
  - 280
  has: function acceptOwnership() external override
  says: the named account takes ownership by calling acceptOwnership
  for:
  - action
  - what
- id: exec
  source: '0x0000000000001b6ce5744c85c1756959a5deb163'
  file: SmartWallet.sol
  lines:
  - 547
  - 549
  has: function execute(
  says: execute is guarded by onlyOwner
  for:
  - notes
- id: owner
  call: '0x0000000000001b6ce5744c85c1756959a5deb163'
  fn: owner()(address)
  is: '0x0734d56DA60852A03e2Aafae8a36FFd8c12B32f1'
  says: the owner at the block
  for:
  - what
- id: ocode
  code: '0x0734d56da60852a03e2aafae8a36ffd8c12b32f1'
  is: empty
  says: the owner address holds no code
  for:
  - what
- id: onc
  nonce: '0x0734d56da60852a03e2aafae8a36ffd8c12b32f1'
  is: 864
  says: the owner has sent 864 transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x00000000, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures for the wallet stop counting once the owner takes real code;
    ownership can be handed over first.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (SmartWallet.sol 1089-1096) returns magic only if ECDSA.recover == owner(); owner has no code; transferOwnership/acceptOwnership read as two-step."
  claims: "951b7ec1ea1cefd157e32e935a1fc196f17837568343f598219676d08a2734ac"
related: []
---

## What happens

isValidSignature answers yes when an ECDSA signature recovers to the stored owner. The owner reads an address with no code, and can hand ownership over in two steps. An owner whose account took real code could no longer sign for the wallet.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x0000000000001b6ce5744c85c1756959a5deb163#code) recovers the signature with ECDSA and compares it with the owner.

## Reviewer notes

### Mechanism

isvalid shows the whole body of the signature check: ECDSA recovery compared with owner(). transfer and accept show the two-step handover. owner reads the current owner; ocode and onc read that account's code and transaction count.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: exec shows execute is called by the owner directly, so the owner's own calls do not depend on a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

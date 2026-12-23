---
id: offchainresolver-59dc96e5-rotate-signer-before-migrating
format: 2
title: Signed responses need their signer rotated before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer takes real code; the owner can then replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59dc96e5925b70f88bf1031c70e030779c619bf0'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x59dc96e5925b70f88bf1031c70e030779c619bf0#code
  copies: 1
  admin: '0x85cdfbc4d0f672ffb7d13a78f374330bb560fce4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigners before moving its account to real code.
evidence_level: source
checks:
- id: name
  source: '0x59dc96e5925b70f88bf1031c70e030779c619bf0'
  file: project/contracts/OffchainResolver.sol
  line: 18
  has: contract OffchainResolver is
  says: the contract is named OffchainResolver
  for:
  - name
- id: ecdsa
  source: '0x59dc96e5925b70f88bf1031c70e030779c619bf0'
  file: project/contracts/SignatureVerifier.sol
  lines:
  - 37
  - 40
  has: ECDSA.recover(
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: listed
  source: '0x59dc96e5925b70f88bf1031c70e030779c619bf0'
  file: project/contracts/OffchainResolver.sol
  line: 111
  has: require(signers[signer]
  says: the recovered signer must be marked true in signers
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x59dc96e5925b70f88bf1031c70e030779c619bf0'
  file: project/contracts/OffchainResolver.sol
  line: 60
  has: function setSigners(address[] calldata _signers, bool[] calldata _enabled) external onlyOwner
  says: setSigners changes the list and is restricted to onlyOwner
  for:
  - action
  - justification
  - what
- id: ownerguard
  source: '0x59dc96e5925b70f88bf1031c70e030779c619bf0'
  file: project/contracts/OffchainResolver.sol
  line: 36
  has: require(msg.sender == owner
  says: onlyOwner requires the caller to be owner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x59dc96e5925b70f88bf1031c70e030779c619bf0'
  fn: owner()(address)
  is: '0x85cdfbc4d0f672ffb7d13a78f374330bb560fce4'
  says: owner reads this address
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x85cdfbc4d0f672ffb7d13a78f374330bb560fce4'
  is: empty
  says: the owner has no code
  for:
  - what
- id: logs
  logs: '0x59dc96e5925b70f88bf1031c70e030779c619bf0'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 24808329
  to: 24808329
  has: 32051601c3f8280f75712926340b9dcce6734d19
  says: the constructor's NewSigners event lists this signer
  for:
  - notes
- id: signer-true
  call: '0x59dc96e5925b70f88bf1031c70e030779c619bf0'
  fn: signers(address)(bool)
  args:
  - '0x32051601c3f8280f75712926340b9dcce6734d19'
  is: true
  says: this address is marked true in the signers list
  for:
  - what
- id: signer-code
  code: '0x32051601c3f8280f75712926340b9dcce6734d19'
  is: empty
  says: the signer has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x32051601c3f8280f75712926340b9dcce6734d19'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x59dc96e5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the signer takes real code; the owner can then replace the signer.;
    the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof (OffchainResolver.sol:111) requires ECDSA-recovered signer true in signers; setSigners onlyOwner (line 60, 36); signer true, no code, nonce 0 read."
  claims: "4972fdbc3e0b51b81267da7f8e03c4c1ab69aa5b48049a27e73034be080a451f"
related: []
---

## What happens

A response is accepted when its signature recovers, with ECDSA, to an address marked true in the signers list. The owner can change that list. The signer read at the block has no code and has sent no transaction.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x59dc96e5925b70f88bf1031c70e030779c619bf0#code) requires the recovered signer to be marked true in the signers list.

## Reviewer notes

### Mechanism

ecdsa shows the recovery; listed shows the list lookup that follows it; setter and ownerguard show who may change the list; signer-true, signer-code and signer-nonce read the signer set in the constructor's logged list (logs).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-code shows the signer has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

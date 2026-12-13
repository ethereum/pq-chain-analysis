---
id: olympexv2-d4b3bb21-rotate-signer-before-migrating
format: 2
title: Swap signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed swaps stop when the stored signer takes real code, unless the owner replaces the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4b3bb210eab0a1db1b3c04b18e069b067047b4f'
  name: OlympexV2
  code: verified
  code_url: https://etherscan.io/address/0x30062a64b9457a923098cbd868e23f7ac31dc582#code
  proxy_of: '0x30062a64b9457a923098cbd868e23f7ac31dc582'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2df5aa83802dc9a4ea450180e7b5aaabbc4f35ea'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setSignerAddress before the signer's account moves to real code.
evidence_level: source
checks:
- id: swapfn
  source: '0x30062a64b9457a923098cbd868e23f7ac31dc582'
  file: contracts/Olympex.sol
  line: 152
  has: whenNotPaused nonReentrant returns (uint256 returnAmount)
  says: the swap function runs only while unpaused
  for:
  - what
- id: recover
  source: '0x30062a64b9457a923098cbd868e23f7ac31dc582'
  file: contracts/Olympex.sol
  line: 280
  has: swapHash.toEthSignedMessageHash().recover(params_.description.signature) ==
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x30062a64b9457a923098cbd868e23f7ac31dc582'
  file: contracts/Olympex.sol
  line: 281
  has: _signerAddress
  says: the recovered address is compared with the stored signer address
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x30062a64b9457a923098cbd868e23f7ac31dc582'
  file: contracts/Olympex.sol
  line: 127
  has: function setSignerAddress(address signerAddress_) external onlyOwner whenNotPaused
  says: the owner can replace the stored signer while unpaused
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xd4b3bb210eab0a1db1b3c04b18e069b067047b4f'
  fn: owner()(address)
  is: '0x2df5aa83802dc9a4ea450180e7b5aaabbc4f35ea'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: unpaused
  call: '0xd4b3bb210eab0a1db1b3c04b18e069b067047b4f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - action
  - what
- id: router
  call: '0xd4b3bb210eab0a1db1b3c04b18e069b067047b4f'
  fn: router()(address)
  is: '0x8cdaf73db99362c3722918ef2bd000b1508e2c60'
  says: a router is set
  for:
  - what
- id: layout-router
  storage: '0xd4b3bb210eab0a1db1b3c04b18e069b067047b4f'
  slot: '0x3'
  is: '0x0000000000000000000000008cdaf73db99362c3722918ef2bd000b1508e2c60'
  says: storage slot 3 holds the router, so slot 2 (the variable declared before it) holds the signer
  for:
  - notes
- id: signer-slot
  storage: '0xd4b3bb210eab0a1db1b3c04b18e069b067047b4f'
  slot: '0x2'
  is: '0x00000000000000000000000012b69ef32fac5321b7d2c915c111bfb3db997596'
  says: the stored signer is not zero
  for:
  - what
- id: signer-code
  code: '0x12b69ef32fac5321b7d2c915c111bfb3db997596'
  is: empty
  says: the stored signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x12b69ef32fac5321b7d2c915c111bfb3db997596'
  is: 0
  says: the stored signer account has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xd4b3bb21, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a proxy''s stored signer checked by bare ecrecover (no ERC-1271 branch)
    that its owner can replace; refuter agreed; a reviewer''s rejection of an unread crossSwap claim fixed by narrowing
    the sentence to the swap function.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Swap signature is ECDSA-recovered and compared to _signerAddress (Olympex.sol:280-281), no ERC-1271 branch in source; owner setSignerAddress (127); unpaused, signer EOA-empty, all read."
  claims: "89d34ca3ddb5c9417471b7244161ce92dc91738355b7d3aa4e77ff8f2afd235b"
related: []
---

## What happens

Each swap must carry a signature that recovers to one stored signer address. A signer account that takes real code stops matching; the owner can replace the signer. Swaps are unpaused, a router is set and the signer account has no code and has sent nothing.

## Evidence

- [the signature check](https://etherscan.io/address/0x30062a64b9457a923098cbd868e23f7ac31dc582#code) recovers the signer with ECDSA and compares it with the stored address.

## Reviewer notes

### Mechanism

Checks recover and compare: the signature is recovered with ECDSA and compared with the stored signer, with no other branch. Check setter: the owner can replace the signer. Checks unpaused, router, signer-slot, signer-code and signer-nonce read the state at the block; check layout-router ties the storage order to the source's variable order.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: checks recover and compare show the recovered address is compared directly.
- Ruled out: a closed path: check unpaused reads the pause state and check router reads that a router is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

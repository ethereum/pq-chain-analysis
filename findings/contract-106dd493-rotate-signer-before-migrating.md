---
id: contract-106dd493-rotate-signer-before-migrating
format: 2
title: Offering stops accepting claims if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x106dd49336f91722c4212e68c0743b6d88a1b3d0'
  code: bytecode
  code_url: https://etherscan.io/address/0x106dd49336f91722c4212e68c0743b6d88a1b3d0#code
  proxy_of: '0x4aa5428ae4dab5051479fe9bcf7f6e943bc28077'
  copies: 11
  family: d39d5f0c6e961a1e329be3e5e51a126b
  upgradeable: 'yes'
  admin: '0xa1c41562c52489e89a7c7d2f077ea04cc7e1cfdf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x4aa5428ae4dab5051479fe9bcf7f6e943bc28077'
  has: 6001546001600160a01b0390811691160361068e57
  says: the runtime code holds a load of slot 1 as an address, a compare, and a jump to the revert at 0x068e
  for:
  - what
- id: no1271
  selector: '0x4aa5428ae4dab5051479fe9bcf7f6e943bc28077'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's runtime code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-1
  - what
- id: slot1
  storage: '0x106dd49336f91722c4212e68c0743b6d88a1b3d0'
  slot: 1
  is: '0xb940ea52f85bbbb5177a8b3f643745f415142c75'
  says: storage slot 1 of the proxy holds 0xb940ea52f85bbbb5177a8b3f643745f415142c75
  for:
  - evidence-1
- id: claimbad
  call: '0x106dd49336f91722c4212e68c0743b6d88a1b3d0'
  data: '0x8127bcf200000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410ea9124fd296a0f201b7f5e734c7b7eb5c6766e3b0b61e2c6b64f5aa05890bec3de1e6880c9275a68731bb6823a0ae0756b351a627479a945c162bd3664a499c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x8baa579f'
  says: a claim from 0x000000000000000000000000000000000000dead signed by 0x14791697260e4c9a71f18484c9f997b308e59325
    reverts with InvalidSignature()
  for:
  - evidence-1
  - what
- id: claimsig
  call: '0x106dd49336f91722c4212e68c0743b6d88a1b3d0'
  data: '0x8127bcf200000000000000000000000000000000000000000000000000000002540be3ff0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000410ea9124fd296a0f201b7f5e734c7b7eb5c6766e3b0b61e2c6b64f5aa05890bec3de1e6880c9275a68731bb6823a0ae0756b351a627479a945c162bd3664a499c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  override:
    '0x106dd49336f91722c4212e68c0743b6d88a1b3d0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the same claim succeeds when storage slot 1 is replaced with 0x14791697260e4c9a71f18484c9f997b308e59325
  for:
  - evidence-1
  - justification
  - what
- id: subclosed
  call: '0x106dd49336f91722c4212e68c0743b6d88a1b3d0'
  data: '0xe9430884000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e1a48a34de894de3d77ec2fd09f2f6d338be9df3d642b1deec1f3640e93aa1662f68a4b5e192c45b920e2dffc569365bdc082b9a8dc3ce8572829445453153c51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xefb74efe'
  says: a call to the signed subscribe function reverts with SubscriptionNotActive()
  for:
  - what
- id: refclosed
  call: '0x106dd49336f91722c4212e68c0743b6d88a1b3d0'
  data: '0x266021d400000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041e1a48a34de894de3d77ec2fd09f2f6d338be9df3d642b1deec1f3640e93aa1662f68a4b5e192c45b920e2dffc569365bdc082b9a8dc3ce8572829445453153c51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf211036c'
  says: a call to the signed refund function reverts with RefundNotActive()
  for:
  - what
- id: setwrite
  bytecode: '0x4aa5428ae4dab5051479fe9bcf7f6e943bc28077'
  has: 600180546001600160a01b0319811683179091556001600160a01b03167ffb61d1dc8e1db25322fd1c56e58d9f3850c013dfbb303b58109dda8221ec8c2b
  says: the runtime code holds an address write to slot 1 followed by the SetSignerAddress(address,address) topic
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setowner
  call: '0x106dd49336f91722c4212e68c0743b6d88a1b3d0'
  data: '0x046dc16600000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  from: '0xa1c41562c52489e89a7c7d2f077ea04cc7e1cfdf'
  is: 0x
  says: setSignerAddress(0x14791697260e4c9a71f18484c9f997b308e59325) called from 0xa1c41562c52489e89a7c7d2f077ea04cc7e1cfdf
    does not revert
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setother
  call: '0x106dd49336f91722c4212e68c0743b6d88a1b3d0'
  data: '0x046dc16600000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: the same call from 0x000000000000000000000000000000000000dead reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x106dd49336f91722c4212e68c0743b6d88a1b3d0'
  fn: owner()(address)
  is: '0xa1c41562c52489e89a7c7d2f077ea04cc7e1cfdf'
  says: owner() returns 0xa1c41562c52489e89a7c7d2f077ea04cc7e1cfdf
  for:
  - evidence-2
- id: signercode
  code: '0xb940ea52f85bbbb5177a8b3f643745f415142c75'
  is: empty
  says: 0xb940ea52f85bbbb5177a8b3f643745f415142c75 has no code
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-106dd493, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: sale claims need one stored ECDSA key; the owner
    can replace it with setSignerAddress. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "a5799805cffab5cb9676ab4cae5b4cf72f4a4c30203cd818f19f1c96fc1e9abf"
related: []
---

## What happens

Subscribing, claiming and refunding here each need an ECDSA signature from one stored signer key, which the owner can replace. Of these three signed paths, only claims are open at the block. If the signer's account takes real code, claims stop until the owner sets a new signer.

## Evidence

- The [code](https://etherscan.io/address/0x4aa5428ae4dab5051479fe9bcf7f6e943bc28077#code) checks claims against the signer 0xb940ea52f85bbbb5177a8b3f643745f415142c75 and has no ERC-1271 check.
- setSignerAddress replaces that signer; the [owner](https://etherscan.io/address/0xa1c41562c52489e89a7c7d2f077ea04cc7e1cfdf) can call it at the block.

## Reviewer notes

### Mechanism

The proxy (EIP-1967, UUPS) runs unverified code at 0x4aa5428ae4dab5051479fe9bcf7f6e943bc28077 (EIP-712 domain SettlementOffering, version 1). subscribe (0xe9430884), claim (0x8127bcf2) and refund (0x266021d4) build an EIP-712 struct hash with their typehash and msg.sender, recover it with OpenZeppelin ECDSA (staticcall to precompile 1 with all gas), and compare the result with the address in storage slot 1; a mismatch reverts with InvalidSignature(). The request id is then marked used. One key, the slot-1 signer, gates every signed path. setSignerAddress (0x046dc166) is onlyOwner, refuses zero and writes slot 1. A simulated claim signed by a test key reverts with InvalidSignature() at the block and succeeds when slot 1 is overridden with that key's address, so slot 1 is the key the claim path checks. At the block subscribe reverts with SubscriptionNotActive() and refund with RefundNotActive(); claim reaches the signature check.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: the implementation has no isValidSignature selector; recovery is ECDSA only.
- Ruled out: Fixed gas: the precompile staticcall forwards GAS, so the 6,100-gas price breaks nothing by itself.
- Ruled out: Signature rechecked later: claim, subscribe and refund signatures carry a deadline and a single-use request id and are spent by the user in the same call; the owner can install a new signer and reissue them.
- Ruled out: Rotation blocked: setSignerAddress from the owner does not revert at the block and needs no payout first.
- Ruled out: Other addresses run the same code (11 in the family); this card covers 0x106dd49336f91722c4212e68c0743b6d88a1b3d0 only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

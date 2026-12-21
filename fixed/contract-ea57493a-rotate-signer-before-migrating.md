---
id: contract-ea57493a-rotate-signer-before-migrating
format: 2
title: Token claims fail once the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims trust a stored signer key; it stops working when that account takes real code, and the owner
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  code: bytecode
  code_url: https://etherscan.io/address/0xea57493a08100a749dc97bb49aedf01265a02e14#code
  copies: 1
  admin: '0x2bde30a81c7706325fac20a1028fb9c4f5648eb6'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Replace the enabled signer key with the owner-only setter before that signer's account takes real code.
evidence_level: executed
checks:
- id: claim-code
  code: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  is: contract
  bytes: 13444
  says: this address holds 13,444 bytes of contract code
  for:
  - what
- id: claim-tx
  tx: '0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd'
  to: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  ok: true
  says: a real claim call to this contract succeeded
  for:
  - evidence-1
  - what
  - whose
- id: claim-sel
  bytecode: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  has: '0xaa184adf'
  says: the claim function's selector is in the runtime code
  for:
  - notes
- id: ecdsa-code
  bytecode: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  has: '0x45434453413a20696e76616c6964207369676e6174757265206c656e677468'
  says: the code holds the 65-byte signature length check of an ECDSA recovery
  for:
  - what
- id: signer-flag
  storage: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  slot: '0x858e1f6c7d775260145be40ccdbefd91e7e718ddaf4533a0386f16f4335eb092'
  is: 1
  says: the enabled flag for the signer of the real claim is 1 at the block
  for:
  - notes
- id: flag-on
  call: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  data: '0x736c0d5b00000000000000000000000007d1ef355eb2c394743c2e57c8f11f252f5341e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the stored list enables the signer the real claim recovered
  for:
  - evidence-3
  - justification
  - what
- id: flag-off
  call: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  data: '0x736c0d5b000000000000000000000000000000000000000000000000000000000000dead'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: an arbitrary address is not enabled in that list
  for:
  - evidence-3
  - what
- id: setter-owner
  call: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  data: '0x31cb610500000000000000000000000007d1ef355eb2c394743c2e57c8f11f252f5341e00000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2bde30a81c7706325fac20a1028fb9c4f5648eb6'
  is: ''
  says: the owner can call the stored list's write function
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-gated
  call: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  data: '0x31cb610500000000000000000000000007d1ef355eb2c394743c2e57c8f11f252f5341e00000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can call the stored list's write function
  for:
  - action
  - evidence-3
- id: owner-live
  call: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  fn: owner()(address)
  is: '0x2bde30a81c7706325fac20a1028fb9c4f5648eb6'
  says: the contract's owner at the block
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x2bde30a81c7706325fac20a1028fb9c4f5648eb6'
  min: 1
  says: the owner has sent transactions and can act
  for:
  - action
  - what
- id: signer-eoa
  code: '0x07d1ef355eb2c394743c2e57c8f11f252f5341e0'
  is: empty
  says: the signer's account holds no code today
  for:
  - what
- id: replay-today
  replay: '0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd'
  run: today
  ok: true
  says: the real claim succeeds as sent today
  for:
  - evidence-2
  - what
- id: replay-signer-code
  replay: '0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer's account, the claim reverts under the change
  for:
  - evidence-2
  - justification
  - what
- id: replay-gas
  replay: '0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd'
  run: eip8151
  ok: false
  says: as sent, the claim fails under the change on the sender's gas limit
  for:
  - notes
- id: replay-delegated
  replay: '0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd'
  run: eip8151_signer_delegated
  ok: false
  says: with a delegation at the signer, the claim fails on the gas limit, not on the signer check
  for:
  - notes
- id: erc1271-absent
  bytecode: '0xea57493a08100a749dc97bb49aedf01265a02e14'
  has: '0x1626ba7e'
  absent: true
  says: no ERC-1271 path for a signer with code, in either compiled form
  for:
  - notes
- id: claim-paid
  logs: '0x6e7f11641c1ec71591828e531334192d622703f7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26433489
  to: 26433489
  has: '0x0000000000000000000000005ef7fc3f64ddd1f88d7b3eb15d85c913dbf78c16'
  says: the claim's block holds a token transfer to the caller
  for:
  - evidence-1
  - whose
- id: claim-amount
  logs: '0x6e7f11641c1ec71591828e531334192d622703f7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26433489
  to: 26433489
  has: '0x000000000000000000000000000000000000000000007f0e10af47c1c7000000'
  says: the transfer in that block is the 600,000-token claim
  for:
  - evidence-1
- id: token-decimals
  call: '0x6e7f11641c1ec71591828e531334192d622703f7'
  fn: decimals()(uint8)
  is: 18
  says: the token has 18 decimals
  for:
  - evidence-1
- id: allowance
  call: '0x6e7f11641c1ec71591828e531334192d622703f7'
  fn: allowance(address,address)(uint256)
  args:
  - '0x36fb921386c0e7c503757e337374dc9654d35457'
  - '0xea57493a08100a749dc97bb49aedf01265a02e14'
  is: '143615000000000000000000000'
  says: the treasury's approved allowance to this contract at the block
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ea57493a, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL: PQ-17 migration notice. The claim contract recovers its signer
    with ECDSA against a stored, owner-written enabled list (plain storage at keccak(signer, 8), one owner-gated
    writer, no ERC-1271 path in either compile shape), so claims signed by any enabled key stop once that account
    takes real code; a 7702 delegation keeps the recovery working. The owner alone can write the list — the action
    reads as: replace every enabled signer key before its account takes real code (eight distinct keys recovered
    historically; the mapping cannot be enumerated). Code is unverified, mechanism read from a decompilation; the
    separate sender-gas-limit row on this address is already settled and this card claims nothing about it. Both
    readers agree.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settle at block 26438999: the real claim paid via the enabled signer, the signer-code replay reverts as PQ-17 states, and the owner-gated setter with a live owner backs the rotate action."
  claims: "c4fd3b7bc8f4ef635580886f34f8f643196e2562d72c713daea0dbe998abf262"
related: []
---

## What happens

Users claim tokens with a signature from a signer in a stored list the owner can write. The claim recovers the signer with ECDSA and requires it to be in that enabled list. If a signer's account takes real code, the recovery finds nothing and claims fail until the owner enables another key.

## Evidence

- A [claim](https://etherscan.io/tx/0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd) to this contract succeeded and paid the caller 600,000 tokens from an approved treasury.
- Replaying that claim with real code at the signer's account reverts under the change ([code](https://etherscan.io/address/0xea57493a08100a749dc97bb49aedf01265a02e14#code)).
- The signer that claim used is enabled in stored state only the owner writes; an arbitrary address is not ([code](https://etherscan.io/address/0xea57493a08100a749dc97bb49aedf01265a02e14#code)).

## Reviewer notes

### Mechanism

The code is unverified; this reading is from a decompilation checked against the bytecode and the state at block 26,438,999. Users call the claim function (selector 0xaa184adf) with a kind, a number and a 65-byte signature. It checks the signature length, recovers the signer with ECDSA and requires the recovered address to be enabled in a stored mapping keyed by address (getter 0x736c0d5b). At the block that flag is 1 for the signer the real claim recovered and 0 for other addresses. The claim then pulls tokens from a treasury address that has approved this contract: the real claim moved 600,000 tokens (18 decimals) from the treasury to the caller, against a 143,615,000-token allowance. A second function (0x31cb6105) writes that flag and is gated to the owner; the owner is a live externally owned account at the block. Under EIP-8151 the recovery returns nothing when the signer's account holds real code, so the check fails and the claim reverts; an EIP-7702 delegation still recovers. The replay of the real claim with real code at the signer reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Under the change the same claim already fails on the sender's own gas limit before any signer moves: the record's run as sent ran out of gas at the sender's limit. That is the sender-gas-limits finding for this address, a rated row beside this notice, not part of this card.
- Ruled out: An ERC-1271 path for a signer whose account holds real code: the final selector is absent from this code in both compiled forms.
- Ruled out: An EIP-7702 delegation at the signer keeps the recovery working: the record's run with a delegation at the signer failed on the sender's gas limit, not on the signer check.
- Ruled out: The signature is checked in the same call that spends it, so no other party holds and later re-presents it; this is not a signature checked after the fact.
- Ruled out: A single-slot storage override cannot isolate the signer flag on this node: overriding any slot replaces the account's whole storage (a control override of the owner slot with its own value reverted like the rest), so the flag's effect is read from the code and its state, and from the record's runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.

---
id: contract-a1a46554-fixed-gas-recovery
format: 2
title: A donation-round game's fixed 3,000-gas recovery stops every draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a literal with no proxy or setter; the only exit, a 2,300-gas sweep, never clears
  its 0.01 ETH floor.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  code: decompiled
  code_url: code/0xd8b6d7d426bc1252baeadc1d0731af6fc8d2a736437ca5a875400d14e2b467d9.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x3baadba0da3f22e5b86581d686a2bde9a54aa0b4'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Warn that the 0.002 ETH fee reserve has no exit: the sweep needs over 0.01 ETH and the contract refuses
  plain ETH.'
evidence_level: bytecode
checks:
- id: gasbc
  bytecode: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: cbgate
  bytecode: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  has: 5b600080610635610d02565b600160a060020a031633600160a060020a031614151561065457600080fd5b
  says: the __callback body requires CALLER equal the address returned by the inlined oraclize_cbAddress() lookup
  for:
  - what
- id: sweepsel
  bytecode: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  has: 633ccfd60b14
  says: the owner-only sweep selector 0x3ccfd60b is in the dispatcher
  for:
  - notes
- id: sweepreq
  bytecode: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  has: 5b6000805433600160a060020a039081169116146108e257600080fd5b662386f26fc10000600160a060020a03301631116108ff57600080fd5b5060005430600160a060020a0390811631662386f26fc0ffff190191166108fc82150282604051600060405180830381858888f1935050505015156108c357600080fd5b
  says: sweep requires CALLER==owner and balance>0.01 ETH, then sends the excess by a 2,300-gas transfer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerslot
  storage: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  slot: '0x0'
  is: '0x0000000000000000000000003baadba0da3f22e5b86581d686a2bde9a54aa0b4'
  says: slot 0 holds the owner 0x3baa...aa0b4
  for:
  - notes
- id: resolverslot
  storage: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  slot: '0x1'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 1 holds the mainnet Provable resolver 0x1d3b...06ed
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  is: '2000000000000000'
  says: the contract holds 0.002 ETH, below the sweep's 0.01 ETH floor
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: noreceive
  bytecode: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  has: 63fa9f117f146105c7575b600080fd
  says: the dispatcher reverts on any unmatched call and on plain ETH
  for:
  - action
  - what
- id: donors
  storage: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: two donors in the round
  for:
  - whose
- id: fee
  storage: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  slot: '0xe'
  is: '0x00000000000000000000000000000000000000000000000000038d7ea4c68000'
  says: 0.001 ETH of each donation is kept as a fee
  for:
  - whose
- id: pot
  storage: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  slot: '0xf'
  is: '0x000000000000000000000000000000000000000000000000003ff2e795f50000'
  says: 0.018 ETH recorded as the two donors' net donations
  for:
  - whose
- id: benef
  storage: '0xa1a465548fe36dcab13cd3150e45037460d425e8'
  slot: '0x6'
  is: '0x0000000000000000000000003baadba0da3f22e5b86581d686a2bde9a54aa0b4'
  says: the donations' recipient (slot 6) is the owner's address
  for:
  - whose
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is a live account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-a1a46554-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: ''funds-locked'' misattributes a pre-existing, unrelated condition to EIP-8151. The sweep''s
    0.01 ETH floor and the no-plain-ETH dispatcher (sweepreq, noreceive) have nothing to do with ecrecover/precompile-1
    (gasbc is a separate call site, in the proof callback); the 0.002 ETH is already exit-less today, with or without
    the change. EIP-8151''s actual, caused effect here is liveness: the draw/proof check dies for good. Impact should
    read ''liveness'', and the fee reserve''s unrelated lack of ex (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified donation-round doubler: its Provable callback''s proof recovers with a literal 3,000
    gas, no proxy or setter, so under EIP-8151 no round is ever drawn (liveness). Already today, independent of
    the change, its 0.002 ETH has no exit: the owner''s sweep needs more than 0.01 ETH and plain ETH is refused.
    Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). The first refuter''s objections were applied by the
    author; the second round''s (impact is liveness, not funds-locked: the lock predates EIP-8151) by the reader.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 60208160808360006001610bb8f1 call address 1 with 3,000 gas behind the cbAddress gate; the owner sweep (sweepreq bytes) needs over 0.01 ETH; no proxy or setter."
  claims: "75a4f2f46f8350d88765bcbf279bc80ad9bc22bca1350487cdc2ac3e35bc1a60"
related: []
---

## What happens

This donation-round game verifies a Provable proof with a 3,000-gas ecrecover before picking a winner. EIP-8151 breaks that for good; the 0.002 ETH fee reserve has no exit since the sweep needs over 0.01 ETH. Provable's known senders are unregistered, silent since 2022; the admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0xa1a465548fe36dcab13cd3150e45037460d425e8#code) calls address 1 with a constant 3,000 gas.
- [Runtime code](https://etherscan.io/address/0xa1a465548fe36dcab13cd3150e45037460d425e8#code): the owner-only sweep reverts below 0.01 ETH and pays only the excess, by a 2,300-gas transfer.

## Reviewer notes

### Mechanism

Unverified code (disassembly, a lead). Slot 0 holds owner 0x3baa...aa0b4, slot 1 the mainnet Provable resolver 0x1d3b...06ed (shared by the sweep), slot 6 the beneficiary. The __callback overloads (0x27dc297e, 0x38bbfa50) jump to a shared body (0x62a) requiring CALLER == the inlined oraclize_cbAddress() lookup (0x635-0x654: resolver.getAddress() then connector.cbAddress()), then verify the proof via safer_ecrecover (0x253e), a constant 3,000 gas to address 1 (0x255d-0x256a), the same Oraclize idiom as the sweep cards. Under EIP-8151 that call fails for every proof: a callback can never verify and the round-ending winner selection cannot complete. The 3,000 is a literal, not a proxy, no setter changes it. Separately, Unresolved_3ccfd60b (0x3ccfd60b, offset 0x8c6) requires CALLER == owner (slot 0) and balance > 0.01 ETH, then pays the excess by a 2,300-gas transfer (gas 0x8fc); it reverts at the block, since balance (0.002 ETH, two donors net 0.001 ETH fees forwarded to slot 6) is below that floor. The dispatcher reverts on any unmatched call, including plain ETH with empty data, so the owner cannot top up the balance: the 0.002 ETH has no exit at the block, and the sweep always leaves 0.01 ETH behind even past the floor. The round needs 1,000 donors (slot 11), has had only 2 (slot 7) since ~2017 timestamps (slots 9-10): already stalled, independent of EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path for the gas: no proxy, the 3,000 is a literal in the bytecode, and no setter changes it.
- Ruled out: An owner top-up to clear the sweep's floor: the dispatcher reverts on any call with no matching selector, including plain ETH with empty data (checked live).
- Ruled out: Not-affected (path closed for good): the connector's admin can still register a callback sender (addCbAddress), so the oracle path is dormant, not closed.
- Ruled out: A specific answered callback for this address: the dossier's recovery read did not cover this address, and only 2 of the 1,000 donors needed to trigger a round-ending query have joined, so no proof-checked callback is known to have been answered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.

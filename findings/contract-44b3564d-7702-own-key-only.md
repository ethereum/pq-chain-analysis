---
id: contract-44b3564d-7702-own-key-only
format: 2
title: Smart account accepts only its own key, which fails once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder gives the account real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44b3564df03e4e46d4f0f4f113c6c31e253266fa'
  code: decompiled
  code_url: code/0x0b6aa46b9a4d3b5e894200df5303e0e23442acc667af2dc44a4ad66911b9e2e6.sol
  copies: 12
  family: '0xefbec6536fc2f12f5aed8478065e0f9bb6f826fca6bc9fc83baa36248f58b68a'
value:
  usd: 48
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds out before giving this account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x44b3564df03e4e46d4f0f4f113c6c31e253266fa'
  is: delegation
  target: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  says: the account delegates to this logic
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  has: 60015afa
  says: the ecrecover precompile is called with all remaining gas
  for:
  - justification
  - what
- id: self1
  bytecode: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  has: 163003610f7157
  says: a recovered address is compared with the account's own address
  for:
  - evidence-1
  - justification
  - what
- id: self2
  bytecode: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  has: 16300361109e5760207f1626ba7e
  says: isValidSignature returns its magic value only when the signer is the account itself
  for:
  - evidence-1
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x44b3564df03e4e46d4f0f4f113c6c31e253266fa'
  is: '21000685959207917'
  says: the account holds about 0.021 ETH
  for:
  - action
  - what
  - whose
- id: modcall
  bytecode: '0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0'
  has: f362080ff1c17bc9f7a00acc3c091806e0cb98e11633036102be57
  says: the delegate's execute paths also accept a call from the fixed inheritance module 0xf362080f
  for:
  - notes
- id: prefix
  bytecode: '0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1'
  has: 6017813b036121e8575f806003923c7fef0100
  says: the module refuses unless the account's code is a 23-byte EIP-7702 delegation starting 0xef0100
  for:
  - notes
- id: heirwait
  bytecode: '0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1'
  has: 7f0000000000000000000000000000000000000000000000000000000000278d00
  says: the module's heir waits out a fixed minimum of 30 days of inactivity
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-44b3564d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (delegate 0x8da00456, unverified): both signature paths (validateUserOp''s helper
    and isValidSignature) accept only a signature that recovers to the account itself; the inheritance module 0xf362
    (heir set) and the DelegationManager work only while the account keeps its delegation or need its own signature.
    INFORMATIONAL PQ-20 (re-rated from LOW): if it takes this logic as real code, its about 0.021 ETH and two tokens
    are locked. Stays a candidate (bytecode only). The refuter agreed and traced the module.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The re-run checks confirm a live EIP-7702 delegation to logic that recovers with all remaining gas and compares the signer only with ADDRESS, and a held balance; PQ-20 migration-notice at INFORMATIONAL with funds-locked impact and its keep-or-exit action follow the rules."
  claims: "9f66cfe879cd824597f74dbaaf51cefd0974d062421a858c9b7b1ea40770e026"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account holds an EIP-7702 delegation to unverified logic that compares the recovered signer with its own address. All 5 checks re-ran ok on the node at block 26,438,999."
  claims: "6f6be710581138f9936d1768a393f9406fccda14c5598a00d4f3ee1bd05ed2d5"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate 0x8da00456 recovers only to ADDRESS; its inheritance module 0xf362080f acts only while the account's code is a 0xef0100 delegation, so the heir path ends with real code."
  claims: "eb74b73b7224c18c2107937937536d6334082f55703ed591824077a3492bbeb7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 12, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "b9c1da5c30dff85be14766a01b651738e4bcf79a3781de7656e27e32af32049e"
related: []
---

## What happens

This account runs delegated smart-account logic that accepts a signature only when it recovers to the account's own address. If the account takes real code, its signatures stop counting and what it holds is locked.

## Evidence

- The [account](https://etherscan.io/address/0x44b3564df03e4e46d4f0f4f113c6c31e253266fa#code) holds an EIP-7702 delegation to [unverified logic](https://etherscan.io/address/0x8da00456ffc3a0ba1a69d359ad1447b88a4285b0#code) that compares the recovered signer with its own address.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation indicator to 0x8da0...85b0 (unverified, 6,922 bytes). That logic exposes isValidSignature (0x1626ba7e) and validateUserOp (0x19822f7c, callable only by EntryPoint v0.8 0x4337...f108). Both recover a signature through the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL) and compare the result with ADDRESS (AND ADDRESS SUB JUMPI at 0x0f1f and 0x104b). Execute functions accept only the account itself or the EntryPoint, plus, as the heir path, calls from the fixed inheritance module 0xf362080ff1c17bc9f7a00acc3c091806e0cb98e1 (delegate 0x02b0, 0x0d0d), which moves the account's value when its stored heir calls (module 0x0e85, 0x18cf) after at least 30 days of the account's inactivity and a claim delay of at least 7 days; the module first requires the account's code to be a 23-byte EIP-7702 delegation starting 0xef0100 (module 0x2190), so the heir path ends when the account takes real code and does not reach the locked value. The DelegationManager path needs a delegation the account signed, checked by its own isValidSignature.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 accounts delegate to this code.
- Ruled out: a fixed gas for the recovery: the call passes GAS (60015afa).
- Ruled out: another signer: no stored owner key is compared; the only comparisons are with ADDRESS.
- Ruled out: a direct call by the key holder: it works today, but an account with real code cannot send transactions (EIP-3607).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: #3864: the heir path of the inheritance module 0xf362080f named, with bytecode checks: it needs the account's EIP-7702 delegation prefix (the module checks the account, not its caller), so it ends with real code (lead's ruling on #3864, 05:39 UTC).
- 2026-12-24: copies 17 -> 12, every account on the delegate at block 26,438,999 (#3670).

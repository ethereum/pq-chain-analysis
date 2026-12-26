---
id: contract-01106f44-7702-own-key-only
format: 2
title: Rescue logic on this account stops accepting its key once it has real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder gives the account real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01106f447fba8f4a34e99555da0f10cabef60656'
  code: bytecode
  code_url: https://etherscan.io/address/0x01106f447fba8f4a34e99555da0f10cabef60656#code
  copies: 25
  family: '0x05bb47e1577c83bd4ef6e795dca1a5c02b9911abf3bb672328f8b85dc316dc87'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move assets out and switch to logic with another key, before giving this
  account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x01106f447fba8f4a34e99555da0f10cabef60656'
  is: delegation
  target: '0x0e980bc81314178679618c97f982a29999999999'
  says: the account's code is an EIP-7702 delegation to the rescue logic
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x01106f447fba8f4a34e99555da0f10cabef60656'
  is: 76
  says: the account has sent 76 transactions of its own, so it is a user's key-held account
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01106f447fba8f4a34e99555da0f10cabef60656'
  is: 0
  says: the account holds no ETH at the block
  for:
  - evidence-2
  - what
- id: name
  call: '0x0e980bc81314178679618c97f982a29999999999'
  fn: NAME()(string)
  is: UniversalRescuer
  says: the delegate code names itself UniversalRescuer
  for:
  - what
- id: ecrec
  bytecode: '0x0e980bc81314178679618c97f982a29999999999'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x0e980bc81314178679618c97f982a29999999999'
  has: 309460018060a01b039451902061151856
  says: the shared signature block pushes the account's own address and jumps to the recovery routine
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x0e980bc81314178679618c97f982a29999999999'
  has: 611518565b160361098f57
  says: after the recovery the result is compared with that address and a mismatch jumps to the revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0x0e980bc81314178679618c97f982a29999999999'
  has: 638baa579f
  says: the code reverts with InvalidSignature() (0x8baa579f)
  for:
  - evidence-1
- id: no1271
  bytecode: '0x0e980bc81314178679618c97f982a29999999999'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - what
- id: noexec
  selector: '0x0e980bc81314178679618c97f982a29999999999'
  fn: execute(address,uint256,bytes)
  absent: true
  says: the code has no execute function the account could call without a signature
  for:
  - what
- id: paused
  call: '0x0e980bc81314178679618c97f982a29999999999'
  fn: paused()(bool)
  is: false
  says: the rescue logic is not paused at the block
  for:
  - notes
- id: blocked
  call: '0x0e980bc81314178679618c97f982a29999999999'
  fn: blocked(address)(bool)
  args:
  - '0x01106f447fba8f4a34e99555da0f10cabef60656'
  is: false
  says: this account is not blocked at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01106f44, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x01106f44 is an account delegated by EIP-7702 to unverified UniversalRescuer
    code whose three signed functions (0x00000000, 0x11111111, 0x22222222) move the account''s tokens and ETH only
    when ecrecover returns the account''s own address, with no ERC-1271 and no execute: an account that takes this
    code as real code loses that path while the delegation keeps working, so PQ-20, INFORMATIONAL; impact liveness
    because the account holds nothing at the block. The rescuer is not paused and this account is not blocked. Bytecode
    evidence only, so it stays a candidate. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate bytecode pushes ADDRESS, recovers via ecrecover, and on mismatch jumps to 0x098f, which reverts InvalidSignature; no 1271 or execute path; node confirms delegation and 0 ETH"
  claims: "0b5d59fa5968c9b36a85c1d8d15cc28c83e2b75f2edf564f8161ea5c29dffebb"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate compares the recovery with ADDRESS and reverts InvalidSignature; no ERC-1271 or execute; paused and blocked read false so the path is live; nonce 76 shows a user key."
  claims: "649971d3cd3710c67b7b7643a1f5db90acba1cffe7a1ecaa594968c2cb7630d6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 25, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "a3936990a284f05893e2762bc58fe9fd9c91cdb09e696a26cc3507c0c2e2f719"
related: []
---

## What happens

This account delegates to rescue logic that moves its tokens and ETH only on a signature that recovers to the account itself. If the account takes this logic as real code, its own signatures stop counting; the delegation keeps working. It holds no ETH.

## Evidence

- The [delegate code](https://etherscan.io/address/0x0e980bc81314178679618c97f982a29999999999#code) compares the recovered signer with the account's own address and reverts with InvalidSignature otherwise.
- The [account](https://etherscan.io/address/0x01106f447fba8f4a34e99555da0f10cabef60656) is an EIP-7702 delegation to that code and holds no ETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x0e98…9999 (unverified; NAME() returns UniversalRescuer). Three signed entry points (selectors 0x00000000: an arbitrary call plus an ETH sweep with a 20% fee; 0x11111111: a batch of up to 50 tokens; 0x22222222: one token) build an EIP-712 digest that includes the caller and a nonce held by the implementation, then all reach the block at 0x0822, which pushes ADDRESS and jumps to the recovery at 0x1518 (PUSH1 0x01 GAS STATICCALL, all gas forwarded). On return each path does AND SUB and jumps to a revert with InvalidSignature (0x8baa579f) when the recovered address is not the account. There is no ERC-1271 call, no msg.sender == address(this) path and no execute function, so with real code at the account nothing it holds can be moved through this logic, and EIP-3607 stops the account sending transactions itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 25 accounts delegate to this code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (60015afa), so EIP-8151 does not break it by itself
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code
- Ruled out: a direct path for the account: no execute(address,uint256,bytes) or ERC-7821 execute selector, and no CALLER-equals-ADDRESS comparison in the code
- Ruled out: a closed path: paused() is false on the implementation and blocked(account) is false at the block; the implementation's owner 0x0001706a…0000 can pause or block, which is a reopening condition, not a closure
- Ruled out: value: the account holds no ETH at the block; its 26 copies are other accounts with their own state
- Ruled out: the decompiled file was used only as a lead for names; the judgment rests on the disassembled runtime code

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 27 -> 25, every account on the delegate at block 26,438,999 (#3670).

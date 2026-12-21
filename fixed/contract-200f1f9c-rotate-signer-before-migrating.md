---
id: contract-200f1f9c-rotate-signer-before-migrating
format: 2
title: A price feed's oracle signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an oracle signer moves to real code; the owner can replace the signer set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x200f1f9c34a6e643c14a5826301b83db7ff93d0f'
  code: bytecode
  code_url: https://etherscan.io/address/0x200f1f9c34a6e643c14a5826301b83db7ff93d0f#code
  copies: 2
  family: a6dd03f18a90e27818d18fda46cae2ae
  upgradeable: 'no'
  admin: '0xe4ddb4233513498b5aa79b98bea473b01b101a67'
value:
  usd: 917
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any oracle signer with setConfig before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: desc
  call: '0x200f1f9c34a6e643c14a5826301b83db7ff93d0f'
  fn: description()(string)
  is: ETH / USD
  says: the feed describes itself as ETH / USD
  for:
  - what
- id: transmit
  selector: '0x200f1f9c34a6e643c14a5826301b83db7ff93d0f'
  fn: transmit(bytes,bytes32[],bytes32[],bytes32)
  says: the code has the signed report function transmit
  for:
  - evidence-1
  - what
- id: setconfig
  selector: '0x200f1f9c34a6e643c14a5826301b83db7ff93d0f'
  fn: setConfig(address[],address[],uint8,uint64,bytes)
  says: the code has setConfig, which replaces the signer set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x200f1f9c34a6e643c14a5826301b83db7ff93d0f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
- id: owner
  call: '0x200f1f9c34a6e643c14a5826301b83db7ff93d0f'
  fn: owner()(address)
  is: '0xe4ddb4233513498b5aa79b98bea473b01b101a67'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
- id: owner-live
  nonce: '0xe4ddb4233513498b5aa79b98bea473b01b101a67'
  is: 160
  says: the owner is an account that has sent 160 transactions
  for:
  - action
  - evidence-1
  - justification
- id: last
  call: '0x200f1f9c34a6e643c14a5826301b83db7ff93d0f'
  fn: latestTimestamp()(uint256)
  is: '1603712412'
  says: the last report is dated 2020-10-26
  for:
  - what
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x200f1f9c34a6e643c14a5826301b83db7ff93d0f'
  is: '100002810000000000000'
  says: the feed holds 100.00281 LINK
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-200f1f9c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified OCR-style price feed: transmit recovers each signature (all gas, no ERC-1271) and
    rejects one not in the stored oracle set (''oracle was not present!''); the owner (live EOA, nonce 160) rewrites
    the set with setConfig. Dormant: last report 2020-10-26; holds about 100 LINK. Re-rated from LOW to INFORMATIONAL
    PQ-17. Stays a candidate (decompiled). The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The code's revert strings (signatures out of registration, non-unique signature) show the OCR aggregator's signer check, and a setConfig call from a non-owner reverts 'Only callable by owner', so the mechanism matches PQ-17 and INFORMATIONAL with a live owner fits the rules."
  claims: "6252d3271c423e5f47df58256d03a458a42c438bf9deef88a0d2feaaef8da58a"
related: []
---

## What happens

This ETH / USD feed accepts price reports through transmit, checked against oracle signer keys that the owner sets with setConfig. Its last report dates from October 2020. It holds 100 LINK.

## Evidence

- The [bytecode](https://etherscan.io/address/0x200f1f9c34a6e643c14a5826301b83db7ff93d0f#code) has transmit and setConfig and no ERC-1271 call; its owner is an account that has sent 160 transactions.

## Reviewer notes

### Mechanism

Unverified code with the selectors of an off-chain reporting aggregator: transmit(bytes,bytes32[],bytes32[],bytes32) takes a report with r and s arrays, recovers each signature and counts only the configured oracle signers; setConfig(address[],address[],uint8,uint64,bytes), owner-only in that design, replaces the signers and transmitters. latestConfigDetails shows a config set at block 11,053,191; the last round (107) is dated 1603712412 (2020-10-26).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas for the recovery: the study's scan records no constant gas for it.
- Ruled out: the copy of this code: one more address runs it; this card covers this address only.

### Questions

- Unverified code: that transmit recovers each signature and checks it against the configured signers, and that setConfig is owner-only, rests on the selectors and the known design; a decompilation or a second review should confirm it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

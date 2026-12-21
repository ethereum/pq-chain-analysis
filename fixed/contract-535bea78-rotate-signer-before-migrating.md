---
id: contract-535bea78-rotate-signer-before-migrating
format: 2
title: Token sale's purchase signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Purchases work until the stored signer's account takes real code; the owner, a live account, can
  replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x535bea78329785d7ebb307b1a2bc762197f4f764'
  code: bytecode
  code_url: https://etherscan.io/address/0x535bea78329785d7ebb307b1a2bc762197f4f764#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3a8f6808ca615c38ffbb4350df416ec23445d911'
value:
  usd: 1998
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with serVerifyAddress before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0x535bea78329785d7ebb307b1a2bc762197f4f764'
  has: 6001549091506001600160a01b0316611a3f82898686611ad4565b6001600160a01b03161415
  says: a purchase path loads slot 1, recovers the signer and compares the two
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x535bea78329785d7ebb307b1a2bc762197f4f764'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: signer
  call: '0x535bea78329785d7ebb307b1a2bc762197f4f764'
  fn: verifyAddress()(address)
  is: '0x3a8f6808ca615c38ffbb4350df416ec23445d911'
  says: the stored signer is 0x3a8f…d911
  for:
  - justification
  - what
- id: sel-set
  selector: '0x535bea78329785d7ebb307b1a2bc762197f4f764'
  fn: serVerifyAddress(address)
  says: the code has the signer setter
  for:
  - action
- id: set-other
  call: '0x535bea78329785d7ebb307b1a2bc762197f4f764'
  data: '0xd15e90b6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: another address cannot replace the signer
  for:
  - evidence-1
  - justification
- id: set-owner
  call: '0x535bea78329785d7ebb307b1a2bc762197f4f764'
  data: '0xd15e90b6000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3a8f6808ca615c38ffbb4350df416ec23445d911'
  is: 0x
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x535bea78329785d7ebb307b1a2bc762197f4f764'
  fn: owner()(address)
  is: '0x3a8f6808ca615c38ffbb4350df416ec23445d911'
  says: the owner is the same account as the signer
  for:
  - notes
- id: owner-nonce
  nonce: '0x3a8f6808ca615c38ffbb4350df416ec23445d911'
  min: 284
  says: the owner is a live account that has sent transactions
  for:
  - justification
- id: owner-code
  code: '0x3a8f6808ca615c38ffbb4350df416ec23445d911'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x535bea78329785d7ebb307b1a2bc762197f4f764'
  is: 2000000000
  says: the sale holds 2,000 USDT
  for:
  - what
- id: buy-tx
  tx: '0x42a3d55f7decdaf05a1569388e5610f3e7c5002dd0c3bc6651698403f66028d6'
  to: '0x535bea78329785d7ebb307b1a2bc762197f4f764'
  ok: true
  says: a buyer's signed purchase succeeded in June 2022
  for:
  - evidence-2
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-535bea78, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified sale: a purchase (0xacf6d756) needs a signature recovering to the signer in slot 1;
    the owner (the same live account, nonce 284) can replace it. Re-rated LOW -> INFORMATIONAL PQ-17 (migration
    notice). The owner has no direct purchase: its functions configure, withdraw or hand over ownership, and a purchase
    without a valid signature reverts INVALID_SIG even from the owner. No call in 90 days. Candidate on bytecode
    evidence. Refuter agreed; no correction by the reader.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: compare check: purchase paths require recover == slot 1 signer 0x3a8f\u2026d911; serVerifyAddress owner-only (set-other/set-owner); no 1271, no PUSH20 keys"
  claims: "2b98b9d3d45ddef375a0bc2bff4edeb63f7748a94cc4f0c449876c99666ad772"
related: []
---

## What happens

This token sale accepts a buyer's purchase only with a signature that recovers to the stored signer address. If that signer's account takes real code, recovery fails and purchases stop; an EIP-7702 delegation keeps working. The sale holds 2,000 USDT; its last signed purchase was June 2022.

## Evidence

- [Bytecode](https://etherscan.io/address/0x535bea78329785d7ebb307b1a2bc762197f4f764#code) compares the recovered address with the signer in slot 1, which only the owner can replace.
- [A purchase](https://etherscan.io/tx/0x42a3d55f7decdaf05a1569388e5610f3e7c5002dd0c3bc6651698403f66028d6) signed by the stored signer succeeded in June 2022.

## Reviewer notes

### Mechanism

Unverified bytecode. Two signed purchase paths (at 0x1973 and 0x1a25) hash the order, SLOAD slot 1 (verifyAddress), call the internal recover (0x1ad4, a STATICCALL to precompile 0x01 forwarding all gas) and require recovered == slot 1. Slot 1 is written at 0x1568 by serVerifyAddress(address) (0xd15e90b6), guarded by Ownable: an eth_call from another address reverts with 'Ownable: caller is not the owner', from the owner it succeeds. Owner and signer are the same EOA 0x3a8f…d911 (no code, nonce 284). PUSH20 constants: none. PUSH32 constants: event topics 0x3c6430b2…, 0x3b9056c6…, 0x8be0079c… (OwnershipTransferred) and revert strings; no key is a code constant. The only key the signature path compares against is the stored slot 1 value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the bytecode holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas budget for the recovery: the STATICCALL at 0x1b19 forwards GAS, so the higher EIP-8151 cost does not break it.
- Ruled out: a direct-call alternative for the signer: purchases are the buyer's act, and the signer has no function that buys for a buyer, so this is a stored-key notice, not a lost shortcut.

### Questions

- Is the sale still open at the block? No call reached the address in the 90 days before the block (dossier lead); the sale-state functions are unnamed selectors I did not decode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

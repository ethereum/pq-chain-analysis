---
id: contract-cfa5259e-wallets-fixed-signers
format: 2
title: Single-owner wallet locks once its owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its own account to real code; before that, the owner can sign the
  funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  code: decompiled
  code_url: code/0xe440cf8805cc46d6d579304e160ad03150f56f03366f0d10c1efdb3cb81eddf6.sol
  copies: 2
  family: 83181953bd1272fe165b260398318003
  upgradeable: 'no'
value:
  usd: 6
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before the owner's account takes real code, have the owner sign a spend moving the wallet's tokens to a
  wallet whose owner can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  has: 8063a38d190d146101af578063a8fcc417146101d9578063c6a2a9f114610203578063d74f8edd1461022d576100c7565b80631398a5f61461010b578063354d728d146101355780637c99df4a1461015d578063a0e67e2b14610185
  says: the wallet's eight functions
  for:
  - what
- id: ecrec
  bytecode: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  has: 5f5b875181101561098e57600183601b
  says: each signature is recovered in a loop by precompile 1 (v plus 27)
  for:
  - evidence-1
  - justification
  - what
- id: gas
  bytecode: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  has: 6020604051602081039080840390855afa
  says: the recovery forwards all remaining gas
  for:
  - notes
- id: isown
  bytecode: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  has: 61099881610a2c565b6109a0575f80fd
  says: the recovered addresses must pass the owner check or the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: reqc
  bytecode: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  has: 60025485511015610828575f80fd
  says: fewer signatures than the stored threshold revert
  for:
  - evidence-1
  - what
- id: spend
  bytecode: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  has: 6107ec565b61063a57
  says: the spend function calls the signature check before it pays
  for:
  - what
- id: pay
  bytecode: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  has: 60016003546106499190611552565b6003819055505f8773ffffffffffffffffffffffffffffffffffffffff16878484
  says: after the check it bumps the nonce and calls the destination with value and data
  for:
  - what
- id: no1271a
  selector: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: owners
  call: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  fn: getOwners()(address[])
  is:
  - '0x11c2f5012f97cc9ec126040b2cd3eadd4e575113'
  says: the wallet has one owner
  for:
  - action
  - justification
  - what
- id: req
  call: '0xcfa5259e112862ed986dea483d6b1ac530fd0b7b'
  fn: getRequired()(uint256)
  is: 1
  says: one owner signature is needed
  for:
  - action
  - justification
  - what
- id: c0
  code: '0x11c2f5012f97cc9ec126040b2cd3eadd4e575113'
  is: empty
  says: the owner has no code
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-cfa5259e, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Single-owner wallet (6.16 USDC, no ETH): spends need the one owner''s ECDSA signature (no ERC-1271,
    no code check); the owner is fixed (the code writes storage only to count spends). It locks once the owner''s
    account takes real code. Re-rated HIGH to INFORMATIONAL, PQ-17, funds-locked. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owner''s signature submits the spend after calling the owner''s account first, whose code vouches for the spend signature; the spend is a general call, so nothing else locks'
related: []
---

## What happens

This wallet spends only on the ECDSA signature of its single owner, fixed in its code. If the owner's account takes real code its signature no longer recovers and what the wallet holds is locked; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xcfa5259e112862ed986dea483d6b1ac530fd0b7b#code) recovers each signature with ecrecover and requires it to be a stored owner.

## Reviewer notes

### Mechanism

Unverified Ownbit-style code, read from the disassembly (the decompiler output is unusable). The dispatcher has eight functions. 0x7c99df4a (jump 0x053c) calls the validation routine 0x07ec, reverts if it fails, increments the nonce in slot 3 and calls the destination with value and data, forwarding all gas. The validation requires equal v, r, s lengths, a count no larger than the owners array (slot 1) and no smaller than the threshold (slot 2), recovers each signature by STATICCALL to precompile 1 with all remaining gas, and requires routine 0x0a2c (owner check) to pass. The runtime holds one SSTORE (slot 3, the nonce), so the owner and the threshold are fixed; no delegatecall. getOwners returns one owner and getRequired 1 at the block. The other state-changing function, 0x354d728d, is owner-only (msg.sender looked up in the owner flags) and is not a payout path per the filed card's fork trace; not re-run here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace the owner or the threshold: the runtime's only SSTORE writes the nonce (slot 3).
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas.
- Ruled out: the owner already with code: the owner account is empty at the block.
- Ruled out: the other address running this code: this card covers this address only.

### Questions

- Which token does this address hold at block 26,438,999, and how much (the tool counts one token)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.

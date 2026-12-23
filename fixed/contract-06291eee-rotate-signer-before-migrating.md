---
id: contract-06291eee-rotate-signer-before-migrating
format: 2
title: Paused bridge pool's signer keys must be rotated before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the live owner can replace signers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  code: decompiled
  code_url: code/0x534aa140680d4fc72905b32d9b8a85b8dcb43c7a1fc32f44986623cea0aee048.sol
  copies: 8
  family: f05f7d83c18f642335d15c0184e4f298
  admin: '0xd79ee932cae422adb5df10ac5590d8205de63395'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 86
impact: liveness
action: Replace a signer with updateSigner from the owner before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: relayer-gate
  bytecode: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  has: 336000908152600a60205260409020549094915060ff16156118f757
  says: 0x7ae07c7f first requires the caller to hold the relayer flag (mapping slot 10)
  for:
  - what
- id: pause-gate
  bytecode: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  has: 60ff6010541661090f57
  says: it then reverts with EnforcedPause while the pause flag in slot 16 is set
  for:
  - notes
- id: thresh-gate
  bytecode: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  has: 6116b393898988612b4f565b6006541161188257
  says: it counts valid signatures and reverts when slot 6, the threshold, exceeds the count
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  has: 60015afa15610e17576000516001600160a01b0316801561331857
  says: each signature is recovered by a call to address 1 given all remaining gas; a zero result jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: zero-revert
  bytecode: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  has: 5b638baa579f60e01b60005260046000fd
  says: that jump target reverts with InvalidSignature, failing the whole call
  for:
  - evidence-1
  - what
- id: signer-map
  bytecode: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  has: 60ff6040600083815260086020522054161561330f57
  says: a recovered address counts only if it holds the signer flag in mapping slot 8
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: sel-release
  bytecode: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  has: 637ae07c7f
  says: the dispatcher routes selector 0x7ae07c7f, the signed payout
  for:
  - evidence-1
- id: signers
  call: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  data: '0x94cf795e'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000ef9ca24badc9f1d47a97485c2e77637fd2dd6a2000000000000000000000000f9dd704b12701f93f6411c52faaef1367ce7c395000000000000000000000000d69249093b55c45c2dfb5ad52640d757e2b1d291'
  says: getSigners lists three signers at the block
  for:
  - what
- id: threshold
  call: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  fn: signatureThreshold()(uint256)
  is: '2'
  says: the signature threshold is 2
  for:
  - evidence-1
  - what
- id: slot6
  storage: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: slot 6, read by the release, holds the threshold 2
  for:
  - what
- id: paused
  call: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  fn: paused()(bool)
  is: 'true'
  says: the pool is paused at the block
  for:
  - evidence-3
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  is: '0'
  says: the pool holds no USDC
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  is: '0'
  says: the pool holds no ETH
  for:
  - evidence-3
  - what
- id: token
  call: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  data: '0x7c66d1420000000000000000000000000000000000000000000000000000000000000001'
  is: 000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
  says: the pool's token on this chain is USDC
  for:
  - notes
- id: owner
  call: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  fn: owner()(address)
  is: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  says: the owner is 0xd79ee932...3395
  for:
  - action
- id: owner-code
  code: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  is: empty
  says: the owner is a key without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  is: 426
  says: the owner has nonce 426, a live key
  for:
  - action
  - justification
- id: upd-owner
  call: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  data: '0xf460590b00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  is: 0x
  says: the owner can add a signer with updateSigner
  for:
  - action
  - justification
- id: upd-other
  call: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  data: '0xf460590b00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused as not the owner
  for:
  - action
- id: unpause-owner
  call: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  data: '0x3f4ba83a'
  from: '0xd79ee932cae422adb5df10ac5590d8205de63395'
  is: 0x
  says: the owner can unpause the pool
  for:
  - evidence-3
- id: tx-release
  tx: '0x46430c6382611830377f3e0d22c3356ad46d8bc8fd93bc3138cce646eb9e830c'
  to: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  ok: true
  says: a real signed release sent to this pool by a relayer succeeded
  for:
  - evidence-2
- id: relayer
  call: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  fn: isRelayer(address)(bool)
  args:
  - '0xd8d979ccfebe7af14e0f5f0ff9e2e2183b3bef95'
  is: 'true'
  says: that sender 0xd8d979cc...ef95 is a relayer
  for:
  - evidence-2
- id: tx-rebal
  tx: '0x1b9f6f97d122ac285fb6b0ba121a41428daeeb26666c129ed9929d57d5d64b9e'
  to: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  ok: true
  says: the owner's rebalanceWithdraw of 2026-08-20 succeeded
  for:
  - what
- id: tx-pause
  tx: '0xee89e886cb8d7bb37a545060f84d5ec873bd1e3ef681086cc3bb9babd9dec5b1'
  to: '0x06291eee038e94e8dec2b3bfb6e030c0b5615506'
  ok: true
  says: the owner's pause of 2026-08-20 succeeded
  for:
  - evidence-3
  - what
- id: code-0ef9ca
  code: '0x0ef9ca24badc9f1d47a97485c2e77637fd2dd6a2'
  is: empty
  says: signer 0x0ef9ca24 has no code
  for:
  - evidence-2
  - what
- id: code-f9dd70
  code: '0xf9dd704b12701f93f6411c52faaef1367ce7c395'
  is: empty
  says: signer 0xf9dd704b has no code
  for:
  - evidence-2
  - what
- id: code-d69249
  code: '0xd69249093b55c45c2dfb5ad52640d757e2b1d291'
  is: empty
  says: signer 0xd6924909 has no code
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06291eee, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action (and what-2): this is a bridge release that users lock for and that the signer set or
    the owner can re-sign or replace without migrating. The ruling in force requires the card to say that a migrated
    co-signer''s pending releases need re-signing. Fix: add to What the team can do, "a release signed by a signer
    whose account has taken code reverts and needs re-signing by the other signers", or put that clause in what-2.
    (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bridge pool: relayer-only payouts need ECDSA signatures of two of three stored signers
    (all plain); owner can updateSigner and unpause; paused and emptied on 2026-08-20 but called in the window,
    so a dormant notice. LOW -> INFORMATIONAL PQ-17, liveness, candidate. Refuter''s re-signing clause applied to
    what-2 by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

This bridge pool pays out when a relayer brings ECDSA signatures from two of three stored signers; the owner emptied and paused it on 2026-08-20. A signer with real code stops counting; a release it signed reverts and needs re-signing by the other signers; an EIP-7702 delegation still works.

## Evidence

- [Runtime code](https://etherscan.io/address/0x06291eee038e94e8dec2b3bfb6e030c0b5615506#code) recovers each signature, reverts on an empty recovery, counts stored signers and needs the threshold, 2.
- [A payout](https://etherscan.io/tx/0x46430c6382611830377f3e0d22c3356ad46d8bc8fd93bc3138cce646eb9e830c) sent by a relayer succeeded; none of the three signers has code.
- [The owner paused the pool](https://etherscan.io/tx/0xee89e886cb8d7bb37a545060f84d5ec873bd1e3ef681086cc3bb9babd9dec5b1) on 2026-08-20; it holds nothing at the block, and the owner can unpause it.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. 0x7ae07c7f (pc 0x1597) requires the caller's relayer flag (mapping slot 10, pc 0x1605), reverts with EnforcedPause while slot 16's flag is set (pc 0x1621), then builds a digest and calls the signature routine (pc 0x2b4f -> 0x0c68 -> 0x31d1). The routine walks the 65-byte signatures, recovers each by STATICCALL to address 1 with all remaining gas (pc 0x3275), reverts with InvalidSignature (0x8baa579f) when the result is zero (pc 0x3318), skips addresses without the signer flag (mapping slot 8, pc 0x328d) and counts distinct signers. Back at pc 0x16b3 the call reverts when slot 6 (the threshold, 2) exceeds the count; then it marks the swap id used and pays the recipient in the pool's token, USDC. Under EIP-8151 a signer whose account has real code recovers to zero, so including its signature reverts the payout; the relayer must leave it out and the two other signers still meet the threshold. updateSigner (0xf460590b) and setSignatureThreshold are owner-only; the owner 0xd79e...3395 has no code and nonce 426. On 2026-08-20 the owner called rebalanceWithdraw (0x771f7c19) and pause; at the block the pool is paused and holds no USDC or ETH; the owner can unpause it.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the routine compares only the ecrecover result, and 0x1626ba7e is not in the code.
- Ruled out: a path closed for good: the pause is the owner's, and a simulated unpause from the owner succeeds.
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas; the real payout 0x46430c63 used 120,571 gas of its 151,069 limit, and the pool is paused now.
- Ruled out: a dead owner: 0xd79e...3395 has nonce 426; updateSigner succeeds from it and reverts for another caller.
- Ruled out: the old LOW rating: a signer must move its own account to real code before anything breaks, so this is a migration notice.
- Ruled out: the last call found, 0x1257e736 on 2026-10-20 (0xed81cfdf, not a signed function), reverted while the pool was paused.
- Ruled out: the seven other addresses with this code are not described here; this address's own state was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.

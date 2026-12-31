---
id: guard-61b6b8c7-rotate-signer-before-migrating
format: 2
title: "Guard's claims must wait three days once its guard's account takes real code"
status: candidate
severity: INFORMATIONAL
justification: "Only a guard's signature pays a claim early; after three days anyone can pay it out without one."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  name: Guard
  code: verified
  code_url: https://etherscan.io/address/0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Swap the guard with swapGuard before its account takes real code.
evidence_level: source
checks:
- id: decl
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 1069
  has: contract Guard is GuardRegistry, Pausable {
  says: the contract's declaration
  for:
  - name
- id: claim-hdr
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 1160
  has: function claim(
  says: claim header
  for:
  - what
- id: claim-verify
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 1168
  has: verifyGuardSignaturesWithoutNonce(msg.sig
  says: claim verifies guard signatures
  for:
  - what
- id: verify-no-nonce
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 546
  has: checkGuardSignatures(structHash, signatures);
  says: that function calls checkGuardSignatures
  for:
  - notes
- id: nsig-call
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 564
  has: checkNSignatures(dataHash, signatures, _threshold);
  says: checkGuardSignatures calls checkNSignatures
  for:
  - notes
- id: nsig-hdr
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 574
  has: function checkNSignatures(
  says: checkNSignatures header
  for:
  - evidence-1
- id: recover
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 585
  has: currentGuard = ECDSA.recover(dataHash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 586
  has: guards[currentGuard] != address(0)
  says: the recovered address must be in the guard mapping
  for:
  - evidence-1
  - what
- id: swap-hdr
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 449
  has: function swapGuard(
  says: swapGuard header
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swap-verify
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 462
  has: verifyGuardSignatures(msg.sig, abi.encode(prevGuard, oldGuard, newGuard), signatures);
  says: swapGuard verifies guard signatures
  for:
  - action
  - evidence-2
  - justification
- id: swap-set
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 464
  has: guards[prevGuard] = newGuard;
  says: swapGuard writes the new guard into the list
  for:
  - action
  - evidence-2
  - what
- id: paused-hdr
  source: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  file: Guard.sol
  line: 707
  has: function paused()
  says: paused header
  for:
  - what
- id: paused
  call: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  fn: paused()(bool)
  is: false
  says: paused reads false
  for:
  - what
- id: thr
  call: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  fn: getThreshold()(uint256)
  is: 1
  says: the threshold reads 1
  for:
  - what
- id: is-guard
  call: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  fn: isGuard(address)(bool)
  args:
  - '0x3b9e571adecb0c277486036d6097e9c2cccfa9d9'
  is: true
  says: this address is a guard
  for:
  - what
- id: guard-code
  code: '0x3b9e571adecb0c277486036d6097e9c2cccfa9d9'
  is: empty
  says: that guard account holds no code
  for:
  - action
  - justification
  - what
- id: guard-nonce
  nonce: '0x3b9e571adecb0c277486036d6097e9c2cccfa9d9'
  min: 1
  says: that guard account has sent transactions
  for:
  - what
- id: no-1271
  selector: '0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no isValidSignature selector in the runtime code
  for:
  - notes
- id: claim-wait
  call: "0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1"
  fn: "maxUnclaimableTime()(uint256)"
  is: 259200
  says: "three days after a deposit nobody needs a guard any more"
  for: [what, justification, evidence-3, notes]
- id: pending-1
  call: "0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1"
  data: "0x3b76d35100000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000063b53eef0000000000000000000000009469d013805bffb7d3debe5e7839237e535ec483000000000000000000000000c7912465c55be41bd09325b393f4fbea73f26d4700000000000000000000000000000000000000000000009aa52a4fbf64d600000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  is: "0x"
  says: "any account can pay out the open deposit of 2,852.7 RING to its recorded recipient, with no signature"
  for: [what, justification, evidence-3, notes]
- id: deposit-1
  tx: "0x1af684d5723b75506c0e334835657cf82bd8e03b4cc17d4cce8e84ae3f97f8b9"
  ok: true
  says: "the deposit of 2,852.7 RING"
  for: [notes]
- id: pending-2
  call: "0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1"
  data: "0x3b76d351000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000063701afb0000000000000000000000009469d013805bffb7d3debe5e7839237e535ec4830000000000000000000000004a8ee216a0ee4245b3250a5b8a4d100141ba50f9000000000000000000000000000000000000000000000006c6b935b8bbd400000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  is: "0x"
  says: "any account can pay out the open deposit of 125 RING to its recorded recipient, with no signature"
  for: [what, justification, evidence-3, notes]
- id: deposit-2
  tx: "0x61e5acd53e668123c63bad5e9e9b0e2a4b8199dce07d5dab0c0eea44a2fbb9ec"
  ok: true
  says: "the deposit of 125 RING"
  for: [notes]
- id: pending-3
  call: "0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1"
  data: "0x3b76d351000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000634258c70000000000000000000000009f284e1337a815fe77d2ff4ae46544645b20c5ff00000000000000000000000088a39b052d477cfde47600a7c9950a441ce61cb4000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  is: "0x"
  says: "any account can pay out the open deposit of 0.01 KTON to its recorded recipient, with no signature"
  for: [what, justification, evidence-3, notes]
- id: deposit-3
  tx: "0xf864d5c1f29aef1bcba699a39865569bdef5c58c2caa8599308276bb2ff6fc65"
  ok: true
  says: "the deposit of 0.01 KTON"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x61b6b8c7, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: card does not say the contract looks dormant (0 txs in 90 days, $0), minor'
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A guard whose account takes real code stops recovering; swapGuard replaces
    a guard on the guards'' signatures. (candidate); the refuter was agree, with these remarks the reader accepted
    as wording or stated limits: wording: card does not say the contract looks dormant (0 txs in 90 days, $0), minor.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is settled: recover/compare and swap-hdr/verify/set back the signed path, paused/thr/guard-code/guard-nonce show the guard live with no code (rule 6)."
  claims: "e257b39d652f0b0e3917e4e0a23ac9338b87d64eef8ca3744a2c442464a28129"
related: []
---

## What happens

A deposit here is paid out on the signature of one guard. If the guard's account takes real code, its signature stops counting, and only a guard's signature can replace it. No deposit is lost: three days after a deposit, anyone can have it paid to its recipient without a signature.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1#code) recovers each signature with ECDSA and requires the recovered address to be a guard.
- [swapGuard](https://etherscan.io/address/0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1#code) replaces a guard once the guards' signatures verify.
- [claimByTimeout](https://etherscan.io/address/0x61b6b8c7c00aa7f060a2bedee6b11927cc9c3ef1#code) pays a deposit without a signature after three days. All three open deposits, 2,977.7 RING and 0.01 KTON, could be paid that way at the block.

## Reviewer notes

### Mechanism

claim (claim-hdr) calls verifyGuardSignaturesWithoutNonce (claim-verify), which reaches checkGuardSignatures (verify-no-nonce) and then checkNSignatures (nsig-call, nsig-hdr). That recovers each signature (recover) and compares the recovered address against the guard list (compare). swapGuard (swap-hdr) verifies guard signatures (swap-verify) before it writes the new guard (swap-set).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Of 122 deposits recorded up to the block, 119 were claimed; the three open ones are pending-1 to pending-3.
- Who could still stop claimByTimeout: the operator 0x88a39b05, by pausing or by a longer wait. It can do either today, so the guard's account changes nothing there, and `claim` with a guard's signature works while paused.
- Rating, by "Categories of a protocol change": the card is a migration notice, which is INFORMATIONAL unless someone other than the holder "would lose funds or have them locked for good". Nobody does here. The LOW row ("the same act stays open to the affected party by another path") is for what breaks with nobody acting, or for a signature that a party already holds.
- Ruled out: An ERC-1271 selector in the runtime code: isValidSignature(bytes32,bytes) is absent (no-1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): only its own signers' quorum changes its signer set, which is no update path.
- 2026-12-28: re-read: INFORMATIONAL to CRITICAL: depositors' claims need the guards, and only the guards' signatures replace a guard.
- 2026-12-28: pay path read under the lead's rule on #6053 (8156445080): users send claim with the signatures themselves, so it stays out of fixed/.
- 2026-12-31: CRITICAL to INFORMATIONAL (#6858): claimByTimeout pays every open deposit without a guard (skylenet found it on #6782; re-run here).

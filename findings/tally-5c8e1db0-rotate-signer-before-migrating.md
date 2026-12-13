---
id: tally-5c8e1db0-rotate-signer-before-migrating
format: 2
title: Tally reporter must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the reporter moves to real code; the guardian can appoint a new reporter first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c8e1db0a5595f8f923bc8674229209c2cf01390'
  name: Tally
  code: verified
  code_url: https://etherscan.io/address/0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3#code
  proxy_of: '0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x37fc3a046861edeb72f7c4ae720ae6344db0c210'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the guardian halt, appoint a new reporter without code, and resume before the reporter's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3'
  file: src/Tally.sol
  line: 171
  has: (signer, err,) = ECDSA.tryRecover(digest, signature);
  says: the reporter's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3'
  file: src/Tally.sol
  line: 172
  has: if (err != ECDSA.RecoverError.NoError || signer != reporter) revert InvalidReporterSignature();
  says: the call reverts unless the recovered address is the stored reporter
  for:
  - evidence-1
  - justification
  - what
- id: call-recover
  source: '0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3'
  file: src/Tally.sol
  line: 241
  has: address signer = _recover(digest, signature, s.reporter);
  says: commit checks the signature against the stored reporter before recording rounds
  for:
  - evidence-1
- id: appoint
  source: '0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3'
  file: src/Tally.sol
  lines:
  - 273
  - 285
  has: s.reporter = newReporter;
  says: appointSigner replaces the stored reporter
  for:
  - action
  - evidence-2
  - justification
- id: onlywarden
  source: '0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3'
  file: src/Tally.sol
  line: 116
  has: if (msg.sender != _sheet().guardian) revert UnauthorizedGuardian();
  says: only the guardian can call the guarded functions
  for:
  - evidence-2
- id: nocode
  source: '0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3'
  file: src/Tally.sol
  line: 277
  has: if (newReporter == address(0) || newReporter.code.length != 0 || newReporter == s.reporter) {
  says: a new reporter must have no code
  for:
  - action
  - evidence-2
- id: halt
  source: '0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3'
  file: src/Tally.sol
  lines:
  - 259
  - 264
  has: _sheet().paused = true;
  says: the guardian can halt the tally
  for:
  - action
- id: resume
  source: '0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3'
  file: src/Tally.sol
  lines:
  - 266
  - 271
  has: _sheet().paused = false;
  says: the guardian can resume the tally
  for:
  - action
- id: no1271a
  bytecode: '0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no1271b
  bytecode: '0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - evidence-1
  - what
- id: guardian
  storage: '0x5c8e1db0a5595f8f923bc8674229209c2cf01390'
  slot: '0x2688944152f9cd05342e34119890a1d8edfcb0350272562a49449427b68e69fc'
  is: '0x0000000000000000000000004a50af9b6065f92e444681ed7a1f8b8c8248bd00'
  says: the guardian is 0x4a50af9b6065f92e444681ed7a1f8b8c8248bd00
  for:
  - action
  - justification
- id: reporter
  storage: '0x5c8e1db0a5595f8f923bc8674229209c2cf01390'
  slot: '0x2688944152f9cd05342e34119890a1d8edfcb0350272562a49449427b68e69fd'
  is: '0x000000000000000000000400bc5ee07ddbe40665d9b608b1bfb7d4df0550c243'
  says: the reporter is 0xbc5ee07ddbe40665d9b608b1bfb7d4df0550c243, the tally is not paused, and four rounds are
    settled
  for:
  - what
- id: reporter-code
  code: '0xbc5ee07ddbe40665d9b608b1bfb7d4df0550c243'
  is: empty
  says: the reporter's account has no code at the block
  for:
  - notes
- id: halted
  call: '0x5c8e1db0a5595f8f923bc8674229209c2cf01390'
  fn: halted()(bool)
  is: false
  says: the tally is running
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5c8e1db0a5595f8f923bc8674229209c2cf01390'
  is: 0
  says: the tally holds no ETH
  for:
  - what
- id: master
  call: '0x4a50af9b6065f92e444681ed7a1f8b8c8248bd00'
  fn: master()(address)
  is: '0x8902cc7b6476852a419cce43fbe4f84c2ea37198'
  says: the guardian contract is controlled by a Safe
  for:
  - action
- id: owners
  call: '0x8902cc7b6476852a419cce43fbe4f84c2ea37198'
  fn: getOwners()(address[])
  is:
  - '0xbc5ee07ddbe40665d9b608b1bfb7d4df0550c243'
  says: the Safe's sole owner is the reporter's address
  for:
  - action
- id: threshold
  call: '0x8902cc7b6476852a419cce43fbe4f84c2ea37198'
  fn: getThreshold()(uint256)
  is: 1
  says: one owner signature runs the Safe
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-5c8e1db0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Tally proxy: work rounds are recorded only when the stored reporter signs them with ECDSA (no ERC-1271);
    the guardian, driven by a 1-of-1 Safe 1.4.1 whose owner is the reporter, can halt, appoint a new reporter without
    code and resume. A Safe owner with code can still approve without ecrecover (execTransaction from the owner,
    approveHash, ERC-1271), so an unprepared migration is recoverable if the new code can call. PQ-17, INFORMATIONAL,
    impact liveness; a candidate with the open question of which contracts read the tally. Kept; the refuter agreed.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: commit reverts unless tryRecover == stored reporter (Tally.sol:171-172, 241); guardian-only appointSigner (273-285) replaces it while halted; running, reporter has no code."
  claims: "c4c506f5e7ed1b221046ac5d69205f84f085a5ab47caa46b2dfa2a8db110763b"
related: []
---

## What happens

This tally records work rounds only when its stored reporter signs them with ECDSA; it is running and holds no ETH. If the reporter's account takes real code, its signatures stop counting and no round settles; an EIP-7702 delegation keeps working.

## Evidence

- [commit](https://etherscan.io/address/0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3#code) recovers the signature with ECDSA and reverts unless it is the stored reporter; no ERC-1271 path exists.
- [appointSigner](https://etherscan.io/address/0xba4961de8ba4a3754f3ed3fe8b05903dc794cde3#code) lets the guardian set a new reporter while halted, refusing an address with code or one used before.

## Reviewer notes

### Mechanism

The proxy runs Tally. commit (lines 228-257) checks the batch, builds an EIP-712 digest and calls _recover (lines 165-173), which uses ECDSA.tryRecover and reverts with InvalidReporterSignature unless the recovered address equals the stored reporter; only then are rounds absorbed and settledThroughRound advanced. The reporter at the block is 0xbc5ee07ddbe40665d9b608b1bfb7d4df0550c243, an account without code (nonce 103). appointSigner (lines 273-285) is guardian-only and needs the tally halted; it refuses the zero address, an address with code (so an EIP-7702-delegated account too), the current reporter and any former reporter. halt and resume (lines 259-271) are guardian-only. The guardian is 0x4a50af9b6065f92e444681ed7a1f8b8c8248bd00, a contract whose master() is a Safe 1.4.1 (0x8902cc7b6476852a419cce43fbe4f84c2ea37198) with threshold 1 and the reporter address as its sole owner; its pass functions forward calls and check CALLER against the master constant in its bytecode. The proxy admin is a ProxyAdmin owned by 0x91aa6db221e56a54233f4bea7b25eee84da50ed5 (a timelock-style contract), so the logic can also be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a reporter with code: _recover only calls ECDSA.tryRecover (lines 165-173), and the implementation's bytecode holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a paused or closed path: halted() is false at the block and settledThroughRound is 4 with authorization nonce 4, so commit is live.
- Ruled out: a rated issue: the recovery goes through Solidity's ecrecover with all gas forwarded, and the signature is checked once at submission, not rechecked later by another party.
- Ruled out: funds at stake: the address holds 0 ETH and nothing in the code moves tokens; it only records rounds.

### Questions

- Which contracts read this tally (the source's types name a mining contract configured with a core address), and so whose rewards depend on rounds settling here? Only logs or dependents can show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

---
id: robinhoodsequencerreporterl1-30adfaef-rotate-signer-before-migrating
format: 2
title: 'Sequencer reporter: replace observer keys before they move to real code'
status: confirmed
severity: INFORMATIONAL
justification: Works until an observer moves to real code; the owner can then replace the stored set of observer
  keys.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  name: RobinhoodSequencerReporterL1
  code: verified
  code_url: https://etherscan.io/address/0x30adfaef118acaa415d73a20d55dc7a8cd3381b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4cf8e4d37f561815f208565a5b6ca8a85b143205'
value:
  usd: 6
  whose: operator
  basis: held
activity:
  txs_90d: 87
impact: liveness
action: Replace an observer's key with rotateObserverSet before that observer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  file: src/RobinhoodSequencerReporterL1.sol
  line: 278
  has: ECDSA.tryRecoverCalldata(digest, signatures[i]);
  says: each signature is recovered with ECDSA, with no other way for a signer with code
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  file: src/RobinhoodSequencerReporterL1.sol
  line: 280
  has: if (!isObserver[signer]) revert UnauthorizedObserver(signer);
  says: the recovered address must be a stored observer
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  file: src/RobinhoodSequencerReporterL1.sol
  line: 273
  has: if (count < threshold) revert InsufficientSignatures(count, threshold);
  says: a report needs at least threshold signatures
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  fn: threshold()(uint8)
  is: 3
  says: the threshold is 3
  for:
  - evidence-1
  - what
- id: count
  call: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  fn: observerCount()(uint256)
  is: 5
  says: 5 observers are stored
  for:
  - what
- id: feed
  call: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  fn: l2Feed()(address)
  is: '0xece3f60de85705472292a44787123a8fc46cda54'
  says: the L2 feed is set, so reports are accepted
  for:
  - what
- id: recent-tx
  tx: '0x93bcc199994aec7aaa736bc8426e57e4e19ccac0da92c68e1fc7f5597e24bfec'
  to: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  ok: true
  says: a status report submitted to this contract at block 26,406,174 succeeded
  for:
  - evidence-3
  - what
- id: rotate
  source: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  file: src/RobinhoodSequencerReporterL1.sol
  lines:
  - 202
  - 212
  has: _replaceObserverSet(newObservers, newThreshold);
  says: rotateObserverSet installs a new observer set and threshold
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-sig
  source: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  file: src/RobinhoodSequencerReporterL1.sol
  line: 205
  has: external onlyOwner nonReentrant
  says: only the owner can call rotateObserverSet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  fn: owner()(address)
  is: '0x4cf8e4d37f561815f208565a5b6ca8a85b143205'
  says: the owner that can replace the observers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x4cf8e4d37f561815f208565a5b6ca8a85b143205'
  min: 375
  says: the owner key has sent 375 transactions, so it is live
  for:
  - evidence-2
  - justification
- id: withdraw
  source: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  file: src/RobinhoodSequencerReporterL1.sol
  lines:
  - 224
  - 230
  has: '(bool success,) = recipient.call{ value: amount }("");'
  says: withdraw sends the contract's ETH to a recipient
  for:
  - whose
- id: withdraw-sig
  source: '0x30adfaef118acaa415d73a20d55dc7a8cd3381b4'
  file: src/RobinhoodSequencerReporterL1.sol
  line: 227
  has: ) external onlyOwner nonReentrant {
  says: only the owner can withdraw the ETH that pays the retryable fees
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30adfaef, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RobinhoodSequencerReporterL1 (verified): status reports need at least 3 of the 5 stored observer
    keys, each checked with ECDSA only, no ERC-1271; all observers have no code. Live: a report succeeded at block
    26,406,174 and the L2 feed is set. The live owner (no code, cannot renounce) can swap the set with rotateObserverSet.
    PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. Refuter agrees. The gas failure is this address''s sender-gas-limits
    row.'
- who: "reader-68"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignatures (lines 268-284) only ECDSA-recovers stored observers, 3 of 5 needed, none with code; owner (nonce 375) can rotateObserverSet; submitStatusReport tx succeeded"
  claims: "39a37b50c054588307188f2f79788158809f979d1c32f3ef4867b0dd969be41b"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: a report needs 3 of 5 stored observers recovered by ECDSA only, and rotateObserverSet (owner-only) replaces the set"
  claims: "39a37b50c054588307188f2f79788158809f979d1c32f3ef4867b0dd969be41b"
related: []
---

## What happens

This contract relays Robinhood Chain sequencer status reports that at least 3 of 5 stored observer keys sign with ECDSA; it is in use. An observer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The owner can replace the set.

## Evidence

- [_validateSignatures](https://etherscan.io/address/0x30adfaef118acaa415d73a20d55dc7a8cd3381b4#code) recovers each signature with ECDSA and requires a stored observer, at least 3 of them.
- [rotateObserverSet](https://etherscan.io/address/0x30adfaef118acaa415d73a20d55dc7a8cd3381b4#code) lets the owner replace the observer set; the owner is a key that has sent transactions.
- A [status report](https://etherscan.io/tx/0x93bcc199994aec7aaa736bc8426e57e4e19ccac0da92c68e1fc7f5597e24bfec) signed by observers succeeded at block 26,406,174.

## Reviewer notes

### Mechanism

submitStatusReport (lines 185-200) checks the report fields, then _validateSignatures (lines 268-284): at least threshold signatures, each recovered with OpenZeppelin ECDSA.tryRecoverCalldata, each recovered address must be marked in isObserver, in strictly increasing order. There is no ERC-1271 or code-size branch, so an observer whose account takes real code recovers nothing under EIP-8151 and the report reverts unless enough other observers sign. rotateObserverSet (lines 202-212, onlyOwner) calls _replaceObserverSet (lines 303-334), which clears isObserver for the old set and marks the new one. At the block: 5 observers, all without code; threshold 3; observerSetVersion 2; l2Feed set; owner an account without code with nonce 375; pendingOwner zero; renounceOwnership reverts (lines 143-145). The path is live: the L2 feed is set and a report was accepted at block 26,406,174. The ETH the contract holds pays retryable fees and only the owner can withdraw it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for observers with code: _validateSignatures has none (lines 268-284).
- Ruled out: a closed or dormant path: l2Feed is set, healthy is true, statusSequence is 85 and a report was accepted at block 26,406,174; the contract holds about 0.0032 ETH against a quote of 0.00002 ETH per status ticket.
- Ruled out: an owner nobody can reach: owner() is an account with nonce 375 and renounceOwnership is disabled.
- Ruled out: the replay of the report at block 26,406,174 also fails under EIP-8151 alone, with nobody migrating; that is a separate sender-gas-limits issue on this address and is not folded into this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

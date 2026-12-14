---
id: reserveoracle-0996f6c0-rotate-signer-before-migrating
format: 2
title: ReserveOracle reports stop for attesters whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A report needs an attester's ECDSA signature; the owner can replace the attester before it migrates.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  name: ReserveOracle
  code: verified
  code_url: https://etherscan.io/address/0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e#code
  copies: 2
  family: 552079ca6bd5bc124aeab4c67b130992
  upgradeable: 'no'
  admin: '0x33fef7d4a004db13b0b98284466bb629bab2f202'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace each attester with setAttester before its account takes real code, or reports stop.
evidence_level: source
checks:
- id: name-line
  source: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  file: src/ReserveOracle.sol
  line: 13
  has: contract ReserveOracle is EIP712, Ownable {
  says: the verified source names the contract ReserveOracle
  for:
  - name
- id: code-here
  code: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  is: contract
  bytes: 4754
  says: the address runs its own 4,754 bytes of oracle code
  for:
  - notes
- id: post-body
  source: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  file: src/ReserveOracle.sol
  line: 92
  has: function postReserve(ReserveReport calldata r, bytes[] calldata sigs) external {
  says: postReserve is defined here
  for:
  - what
- id: enough
  source: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  file: src/ReserveOracle.sol
  line: 94
  has: if (sigs.length < threshold) revert InsufficientSigners();
  says: a report needs at least threshold signatures
  for:
  - notes
- id: recover
  source: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  file: src/ReserveOracle.sol
  line: 99
  has: address signer = ECDSA.recover(h, sigs[i]);
  says: each signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: attester-check
  source: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  file: src/ReserveOracle.sol
  line: 100
  has: if (!isAttester[signer]) revert UnknownSigner();
  says: the recovered address must be an attester
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  file: src/ReserveOracle.sol
  line: 53
  has: function setAttester(address a, bool enabled) external onlyOwner {
  says: the owner can add or remove an attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  fn: threshold()(uint256)
  is: '1'
  says: one signature is enough for a report
  for:
  - notes
- id: attester
  call: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  fn: isAttester(address)(bool)
  args:
  - '0x33fef7d4a004db13b0b98284466bb629bab2f202'
  is: true
  says: the owner is the attester at this block
  for:
  - evidence-2
- id: owner
  call: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  fn: owner()(address)
  is: '0x33fef7d4a004db13b0b98284466bb629bab2f202'
  says: the owner is set at this block
  for:
  - notes
- id: epoch
  call: '0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e'
  fn: latestEpoch()(uint256)
  is: '0'
  says: no report has ever been posted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0996f6c0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: contract.name: the header says ''unnamed'' but the tool reads ReserveOracle at the block (the
    code is verified at Routescan, the page the card links) and tools/verify.py fails it (''file empty, tool reserveoracle,
    and no check is marked for: [name]''); the card should carry name: ReserveOracle, backed by a source check of
    src/ReserveOracle.sol:13.; What happens: the card never says the state of the signed path: no report has ever
    been posted (latestEpoch and latestBalance are 0) and no contract in t (the card was edited after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ReserveOracle: postReserve (src/ReserveOracle.sol line 92) requires at least threshold signatures
    (line 94), recovers each with ECDSA.recover (line 99) and requires isAttester[signer] (line 100); setAttester
    (line 53) is owner-gated. PQ-17, INFORMATIONAL: an attester whose account takes real code stops counting, and
    the owner can replace it. Threshold is 1, the owner is the attester, and latestEpoch is 0, so no report has
    ever been posted. The refuter objected that the header name was empty (now ReserveOracle with a source check)
    and that the card did not state the dormancy (now stated); both fixed. The source is verified at Routescan,
    so the card is source evidence.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "4d22245f07d972946a5b988ce65312045bed444f51aebd4c3b52fb7006a14da1"
related: []
---

## What happens

ReserveOracle accepts a report only with ECDSA signatures from its attester set. A junk signature is refused; the owner sets the attesters with setAttester. An attester whose account takes real code stops counting; the owner can replace it. No report has ever been posted: the oracle is dormant.

## Evidence

- [postReserve](https://etherscan.io/address/0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e#code) recovers each signature with ECDSA and requires it to be an attester's.
- [setAttester](https://etherscan.io/address/0x0996f6c0fd5d06ca4239cc93c49dcf14b16d842e#code) is owner-gated and the owner is the attester set at this block.

## Reviewer notes

### Mechanism

postReserve (src/ReserveOracle.sol line 92) requires at least threshold signatures (line 94), recovers each with ECDSA.recover (line 99) and requires isAttester[signer] (line 100); setAttester (line 53) and setThreshold (line 61) are owner-gated. Threshold is 1 and the owner is the attester at this block; latestEpoch is 0, so no report has ever been posted.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount on the recovery: the ECDSA error comes from a Solidity recovery, which forwards all gas; the scan records no constant gas.
- Ruled out: A signature another party holds and the contract checks later: postReserve spends the signatures in the same call.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: A dead owner: owner() is set at this block and is the attester.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

---
id: proofofhumanity-c5e9ddeb-signed-shortcut-lost
format: 2
title: Proof of Humanity vouchers whose accounts take real code lose signed vouches
status: confirmed
severity: INFORMATIONAL
justification: Only a voucher that moves its account to real code loses the signed vouch; vouching by its own call
  still counts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  name: ProofOfHumanity
  label: Proof of Humanity
  code: verified
  code_url: https://etherscan.io/address/0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb#code
  copies: 1
value:
  usd: 75457
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell registered vouchers to vouch with addVouch, not by signature, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  file: ProofOfHumanity.sol
  line: 798
  has: voucherAddress = ecrecover(hash, v, r, s);
  says: a signed vouch is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: signed
  source: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  file: ProofOfHumanity.sol
  lines:
  - 801
  - 806
  has: request.vouches.push(voucherAddress);
  says: the recovered address counts as a vouch when it is a registered voucher
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  file: ProofOfHumanity.sol
  lines:
  - 726
  - 728
  has: vouches[msg.sender][_submissionID] = true;
  says: a voucher can vouch by its own call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  source: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  file: ProofOfHumanity.sol
  lines:
  - 813
  - 816
  has: vouches[_vouches[i]][_submissionID] && _submissionID != _vouches[i]) {
  says: stored vouches count toward the same requirement
  for:
  - action
  - evidence-1
  - justification
  - what
- id: required
  call: '0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb'
  fn: requiredNumberOfVouches()(uint64)
  is: '1'
  says: one vouch is required at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c5e9ddeb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proof of Humanity''s registry moves a profile to review once enough registered humans vouch;
    a vouch is either an EIP-712 signature recovered with ecrecover in changeStateToPending or a vouch the voucher
    stores itself with addVouch, both counted toward the same requirement (1 at the block). A voucher whose account
    takes real code loses only the signed vouch and can still vouch by its own call, so this is a migration notice
    (PQ-19), re-rated from the old LOW to INFORMATIONAL. No ERC-1271 path, no fixed gas. The refuter agreed on every
    part; whose money the 41.8 ETH held is stays not established. Read by the reader against the sheet; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: changeStateToPending counts an ecrecover'd IsHumanVoucher signer (ProofOfHumanity.sol:798-806) or a stored addVouch vouch (726-728, 809-818) under the same conditions; no ERC-1271 path"
  claims: "c09bdcd496eaae16da0221e33febb8b8bcc72eb163c81dd29ae0777b2cb44b07"
related: []
---

## What happens

Proof of Humanity moves a new profile to review once enough registered humans vouch for it. A vouch is either a signature checked with ECDSA or a call the voucher makes itself. A voucher whose account takes real code loses the signed vouch; an EIP-7702 delegation keeps working.

## Evidence

- [changeStateToPending](https://etherscan.io/address/0xc5e9ddebb09cd64dfacab4011a0d5cedaf7c9bdb#code) counts a signed vouch from the recovered address, or a vouch stored by addVouch.

## Reviewer notes

### Mechanism

changeStateToPending (lines 762-823) recovers each EIP-712 IsHumanVoucher signature with ecrecover (line 798) and counts the recovered address if it is a registered, unexpired, unused voucher (lines 801-807). A second loop (lines 809-818) counts addresses that set vouches[voucher][submission] themselves through addVouch (lines 726-729). requiredNumberOfVouches is 1 at the block. Under EIP-8151 the recovery returns nothing for a voucher with real code, so only its signed vouch is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for vouchers with code: changeStateToPending has none (lines 762-823).
- Ruled out: a rated signature finding: a lost signed vouch costs the submitter nothing locked; it can collect another vouch or withdraw while still vouching (withdrawSubmission, lines 741-750).
- Ruled out: fixed gas: ecrecover is called through the Solidity builtin, which forwards all gas (line 798).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

---
id: pilot-37c997b3-signed-shortcut-lost
format: 2
title: PILOT holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Only gasless permit and signed transfers stop for holders with real code; approve and transfer still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37c997b35c619c21323f3518b9357914e8b99525'
  name: Pilot
  label: 'Unipilot: PILOT Token'
  code: verified
  code_url: https://etherscan.io/address/0x37c997b35c619c21323f3518b9357914e8b99525#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4999
  whose: users
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Tell holders to use approve and transfer directly, not signed permits, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x37c997b35c619c21323f3518b9357914e8b99525'
  file: Pilot.sol
  line: 612
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x37c997b35c619c21323f3518b9357914e8b99525'
  file: Pilot.sol
  lines:
  - 619
  - 635
  has: _validateSignedData(owner, encodeData, v, r, s);
  says: permit approves only when the owner's signature recovers to the owner
  for:
  - evidence-1
  - what
  - whose
- id: twa
  source: '0x37c997b35c619c21323f3518b9357914e8b99525'
  file: Pilot.sol
  lines:
  - 650
  - 683
  has: _validateSignedData(from, encodeData, v, r, s);
  says: transferWithAuthorization moves tokens only on the sender's signature
  for:
  - evidence-1
  - what
  - whose
- id: approve
  source: '0x37c997b35c619c21323f3518b9357914e8b99525'
  file: Pilot.sol
  line: 269
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: a holder can approve by direct call
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0x37c997b35c619c21323f3518b9357914e8b99525'
  file: Pilot.sol
  line: 250
  has: function transfer(address recipient, uint256 amount) public virtual override returns (bool) {
  says: a holder can transfer by direct call
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-37c997b3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pilot (Unipilot PILOT, verified): permit and transferWithAuthorization accept only an ecrecover
    signature equal to the holder, no ERC-1271 path; transfer, approve and transferFrom stay direct calls. INFORMATIONAL
    PQ-19 confirmed. The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show that permit and transferWithAuthorization require ecrecover to equal the holder, with no ERC-1271 path, while direct approve and transfer stay open with no blocking hook; this is PQ-19, an INFORMATIONAL migration notice with liveness impact, as the rules say."
  claims: "9c4cdadf5acb6b6f0b2abd6c21eda8f7f72c3d1696a1f749d3af96864f61eff5"
related: []
---

## What happens

The PILOT token lets a holder approve a spender or send tokens with an ECDSA signature, checked against the holder's address. A holder whose account takes real code can no longer use these signed paths; an EIP-7702 delegation keeps working, and approve and transfer by direct call still work.

## Evidence

- [_validateSignedData](https://etherscan.io/address/0x37c997b35c619c21323f3518b9357914e8b99525#code) recovers the signer with ecrecover and requires it to equal the holder named in permit or transferWithAuthorization.

## Reviewer notes

### Mechanism

permit (lines 619-635) and transferWithAuthorization (lines 650-683) call _validateSignedData (lines 604-617), which recovers the EIP-712 digest with ecrecover and requires the result to equal the owner or from argument. No ERC-1271 path exists. The holder can do the same acts by calling approve (line 269) or transfer (line 250) from its own address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: _validateSignedData has none (lines 604-617).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover call forwards all gas.
- Ruled out: a pause or other switch: the contract has none; it is not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

---
id: snoutnosepartyslut-c3d6c6ce-signed-shortcut-lost
format: 2
title: Signed trading enable stops for an owner whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed function recovers its signer with ecrecover and compares it with owner().
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3d6c6ce74b504ee5813b06e6a7348f9f8bfb980'
  name: SnoutnosePartyslut
  code: verified
  code_url: https://etherscan.io/address/0xc3d6c6ce74b504ee5813b06e6a7348f9f8bfb980#code
  copies: 3
  family: 66e8469222adcea9799b9ee2c1dcd061
  upgradeable: 'no'
  admin: '0x99608b46ab431de20901cd5716f75dc6fa26e3cd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xc3d6c6ce74b504ee5813b06e6a7348f9f8bfb980'
  file: SnoutnosePartyslut.sol
  line: 540
  has: contract SnoutnosePartyslut is
  says: the contract is declared SnoutnosePartyslut
  for:
  - name
- id: permit
  source: '0xc3d6c6ce74b504ee5813b06e6a7348f9f8bfb980'
  file: SnoutnosePartyslut.sol
  line: 662
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: the signed function's header
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc3d6c6ce74b504ee5813b06e6a7348f9f8bfb980'
  file: SnoutnosePartyslut.sol
  lines:
  - 689
  - 690
  has: address sender = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover and compared with owner()
  for:
  - evidence-1
  - justification
  - what
- id: twin
  source: '0xc3d6c6ce74b504ee5813b06e6a7348f9f8bfb980'
  file: SnoutnosePartyslut.sol
  line: 657
  has: function enableTrading() external onlyOwner {
  says: the direct owner-only twin
  for:
  - what
- id: owner
  call: '0xc3d6c6ce74b504ee5813b06e6a7348f9f8bfb980'
  fn: owner()(address)
  is: '0x99608b46ab431de20901cd5716f75dc6fa26e3cd'
  says: owner at the block
  for:
  - what
- id: ownercode
  code: '0x99608b46ab431de20901cd5716f75dc6fa26e3cd'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: ownernonce
  nonce: '0x99608b46ab431de20901cd5716f75dc6fa26e3cd'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: active
  call: '0xc3d6c6ce74b504ee5813b06e6a7348f9f8bfb980'
  fn: tradingActive()(bool)
  is: false
  says: tradingActive reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc3d6c6ce, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signed function recovers its signer with ecrecover and compares it with
    owner().; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 662,689-690 show enableTradingWithPermit ecrecover==owner(); twin enableTrading onlyOwner at 657; tradingActive false and owner EOA read on node."
  claims: "365affe685a4a3db4da3424feece80a6479b32a56a0d05d2f3c05b43b10333f1"
related: []
---

## What happens

enableTradingWithPermit recovers its signer with ecrecover and requires it to equal owner(), so an owner whose account takes real code can no longer sign it. The owner's direct enableTrading call still works. tradingActive reads false; the owner account has no code.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0xc3d6c6ce74b504ee5813b06e6a7348f9f8bfb980#code) recovers the signer with ecrecover.

## Reviewer notes

### Mechanism

permit and recover show the signed function and its ecrecover compared with owner(); twin shows the owner-only direct call; owner, ownercode, ownernonce and active read the state.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: No claim is made about an ERC-1271 branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

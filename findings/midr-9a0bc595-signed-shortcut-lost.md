---
id: midr-9a0bc595-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit but the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a0bc595064f8e5578f65a641b6b4e5492bdfef0'
  name: MIDR
  code: verified
  code_url: https://etherscan.io/address/0x26851f87e950c9ffaefc8678eae5ea2ee530f984#code
  proxy_of: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7b9c7b4f6e9540ded803a092b92129276ea25712'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders who sign permits: approve the spender directly, or keep the account on a plain key or an EIP-7702
  delegation.'
evidence_level: source
checks:
- id: impl
  storage: '0x9a0bc595064f8e5578f65a641b6b4e5492bdfef0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000026851f87e950c9ffaefc8678eae5ea2ee530f984'
  says: the EIP-1967 implementation slot of the address holds the implementation whose source is cited
  for:
  - notes
- id: supply
  call: '0x9a0bc595064f8e5578f65a641b6b4e5492bdfef0'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: paused
  call: '0x9a0bc595064f8e5578f65a641b6b4e5492bdfef0'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: name
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  says: the contract name
  line: 658
  has: contract MIDR is
  for:
  - name
- id: permit
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  says: permit recovers with ecrecover, requires the result to equal owner, then approves
  lines:
  - 1141
  - 1185
  has: address recoveredAddress = ecrecover(
  for:
  - evidence-1
  - justification
  - what
- id: permit-head
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  says: the signed function is permit
  line: 1141
  has: function permit(
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  says: permit requires the recovered address to equal owner
  line: 1179
  has: recoveredAddress == owner, "INVALID_SIGNER"
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  says: permit then approves
  line: 1181
  has: _approve(recoveredAddress, spender, value);
  for:
  - what
- id: approve-head
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  says: approve is a direct function
  line: 860
  has: function approve(address spender, uint256 amount)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  says: approve approves for the caller
  line: 867
  has: _approve(_msgSender(), spender, amount);
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  has: 1626ba7e
  absent: true
  says: the implementation code does not contain the ERC-1271 selector
  for:
  - justification
  - what
- id: valid-permit
  call: '0x9a0bc595064f8e5578f65a641b6b4e5492bdfef0'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001bb20025c8783f7046fffa176c00e42eac48d2a7f0bd8c1874dbf87d5d5f9c9f893da774f4e464481d8b4af77124acd5baaa6d0b896541cd415df80a65c9f3b856'
  is: 0x
  says: permit with a valid signature by the owner key returns without reverting
  for:
  - what
- id: plain-permit
  call: '0x9a0bc595064f8e5578f65a641b6b4e5492bdfef0'
  data: '0xd505accf0000000000000000000000005555555555555555555555555555555555555555000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001c11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: INVALID_SIGNER
  says: permit with a bad signature for an owner address with no code reverts INVALID_SIGNER
  for:
  - what
- id: stub-permit
  call: '0x9a0bc595064f8e5578f65a641b6b4e5492bdfef0'
  data: '0xd505accf0000000000000000000000005555555555555555555555555555555555555555000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001c11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: INVALID_SIGNER
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same permit call with code at the owner address that returns the ERC-1271 magic value reverts the same
  for:
  - what
- id: approve-call
  call: '0x9a0bc595064f8e5578f65a641b6b4e5492bdfef0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x5555555555555555555555555555555555555555'
  is: true
  says: approve from an address returns true
  for:
  - action
  - what
- id: approve-guards
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  lines:
  - 860
  - 865
  has: whenNotPaused
  says: approve carries the whenNotPaused modifier and the notBlacklisted modifiers for the caller and the spender
  for:
  - what
- id: approve-bl
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  lines:
  - 860
  - 865
  has: notBlacklisted(spender)
  says: approve also carries notBlacklisted for the spender
  for:
  - what
- id: approve-caller
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  says: approve carries notBlacklisted for the caller
  lines:
  - 860
  - 865
  has: notBlacklisted(_msgSender())
  for:
  - what
- id: paused-body
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  says: the whenNotPaused modifier requires the contract not to be paused
  lines:
  - 465
  - 468
  has: 'require(!paused(), "Pausable: paused");'
  for:
  - what
- id: bl-body
  source: '0x26851f87e950c9ffaefc8678eae5ea2ee530f984'
  file: src/MIDR.flattened.sol
  says: the notBlacklisted modifier requires the account not to be blacklisted
  lines:
  - 614
  - 619
  has: '!blacklisted[_account],'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x9a0bc595, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit but the direct approve
    call still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ecrecover compared with owner (MIDR.flattened.sol:1141-1185, 1179); no 1271 selector plus stub differential; direct approve guards and bodies read; paused() false"
  claims: "22afd6ef49ce3c005ec2af5c5292276442d2e6c25d632410bed26c99f7980d8a"
related: []
---

## What happens

permit recovers with ecrecover, requires the result to equal owner, then approves. The code has no ERC-1271 selector; permit with an owner holding code that returns the magic value reverts the same. Direct approve reverts while paused or for a blacklisted caller or spender; paused reads false.

## Evidence

- [permit](https://etherscan.io/address/0x26851f87e950c9ffaefc8678eae5ea2ee530f984#code) recovers the signer with ecrecover and compares it with owner.
- [approve](https://etherscan.io/address/0x26851f87e950c9ffaefc8678eae5ea2ee530f984#code) sets the allowance by a direct call.

## Reviewer notes

### Mechanism

permit (permit, permit-head, compare, permit-act) recovers with ecrecover and requires the result to equal owner before approving. no1271, stub-permit and plain-permit show no ERC-1271 branch. approve-head and approve-act show the direct approval; impl ties the address to this source; valid-permit shows a valid signature is accepted. approve-guards and approve-bl show the modifiers on approve. paused-body and bl-body show the modifier bodies; approve-caller the caller guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no1271 reads the code without selector 1626ba7e; stub-permit and plain-permit give the same revert.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

---
id: itemmaininterface-915a22a1-signed-shortcut-lost
format: 2
title: Item permit stops for holders whose accounts take real code; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Signed approval breaks only if a holder moves its account to real code; the direct approve call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x915a22a152654714fceca3f4704fcf6bd314624c'
  name: ItemMainInterface
  code: verified
  code_url: https://etherscan.io/address/0x915a22a152654714fceca3f4704fcf6bd314624c#code
  copies: 2
  family: a6c592ef0d9ffd0515f7f40f262ec4ed
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve directly with approve instead of permit before moving an account to real code.
evidence_level: executed
checks:
- id: name
  source: '0x915a22a152654714fceca3f4704fcf6bd314624c'
  file: ItemMainInterface.sol
  line: 1026
  has: contract ItemMainInterface is
  says: the contract's name
  for:
  - name
- id: dl
  source: '0x915a22a152654714fceca3f4704fcf6bd314624c'
  file: ItemMainInterface.sol
  line: 1249
  has: require(block.timestamp <= deadline
  says: permit refuses an expired deadline
  for:
  - what
- id: ecr
  source: '0x915a22a152654714fceca3f4704fcf6bd314624c'
  file: ItemMainInterface.sol
  lines:
  - 1258
  - 1259
  has: recoveredAddress == owner
  says: the signer comes from ecrecover and must equal the owner, with no ERC-1271 call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: live
  call: '0x915a22a152654714fceca3f4704fcf6bd314624c'
  fn: permit(uint256,address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '487167212443634306067894944238761006551977514325'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xced76decf5453f0754ebe967a862333d94646c0fcb2679da33311caecc824b7d'
  - '0x5eb3a182940da7072ec7cdc5d3ed97288d4b1021735a9de433d033753c135944'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x00'
  says: a permit signed by the owner's key runs and sets the allowance
  is: []
  for:
  - justification
  - what
- id: stub
  call: '0x915a22a152654714fceca3f4704fcf6bd314624c'
  fn: permit(uint256,address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '487167212443634306067894944238761006551977514325'
  - '0x6666666666666666666666666666666666666666'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xced76decf5453f0754ebe967a862333d94646c0fcb2679da33311caecc824b7d'
  - '0x5eb3a182940da7072ec7cdc5d3ed97288d4b1021735a9de433d033753c135944'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x00'
    '0x6666666666666666666666666666666666666666':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'an owner with ERC-1271-answering code is refused: the signature recovers another address'
  reverts_with: INVALID_SIGNATURE
  for:
  - justification
  - what
- id: stub0
  call: '0x915a22a152654714fceca3f4704fcf6bd314624c'
  fn: permit(uint256,address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '487167212443634306067894944238761006551977514325'
  - '0x6666666666666666666666666666666666666666'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xced76decf5453f0754ebe967a862333d94646c0fcb2679da33311caecc824b7d'
  - '0x5eb3a182940da7072ec7cdc5d3ed97288d4b1021735a9de433d033753c135944'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x00'
  says: the same call with no code at the owner is refused the same way
  reverts_with: INVALID_SIGNATURE
  for:
  - what
- id: approve
  call: '0x915a22a152654714fceca3f4704fcf6bd314624c'
  fn: approve(address,address,uint256,uint256)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '487167212443634306067894944238761006551977514325'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x00'
  says: the holder's own approve call succeeds
  is: []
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
- who: r-0x915a22a1, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ItemMainInterface.sol:1258-1259) requires ecrecover == owner with no ERC-1271 branch; live/stub/stub0 and approve checks back both halves, and the permit is live at the block."
  claims: "3458fcb03d0619122df942a5a0df9cd1374cc023a806ea63957686a72551f137"
related: []
---

## What happens

The contract's permit sets an allowance when ecrecover returns the owner, with a deadline as the only other guard. It has no ERC-1271 branch, so a holder whose account takes real code can no longer approve by signature; its own approve call still works.

## Evidence

- [permit](https://etherscan.io/address/0x915a22a152654714fceca3f4704fcf6bd314624c#code) takes the signer from ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

ecr and dl cite permit's recovery and its deadline. live shows a signature by the owner key is accepted; stub and stub0 show an owner with ERC-1271-answering code, or none, is refused alike; approve shows the holder's direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: stub, with code answering the magic value at the owner, is refused as stub0 without code is.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

---
id: polygondatacommittee-9ccd2050-rotate-signer-before-migrating
format: 2
title: 'Astar zkEVM data committee: rotate a member before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once a member takes real code; the owner can set up a new committee first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0'
  name: PolygonDataCommittee
  code: verified
  code_url: https://etherscan.io/address/0xf4e87685e323818e0ae35dcdfc3b65106002e456#code
  proxy_of: '0xf4e87685e323818e0ae35dcdfc3b65106002e456'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1963d7b78e75a5edff9e5376e7a07a935fb3d50d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setupCommittee with a replacement member before that member's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf4e87685e323818e0ae35dcdfc3b65106002e456'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  line: 153
  has: address currentSigner = ECDSA.recover(
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xf4e87685e323818e0ae35dcdfc3b65106002e456'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  lines:
  - 169
  - 179
  has: revert CommitteeAddressDoesNotExist();
  says: a recovered address not on the committee list reverts
  for:
  - evidence-1
  - justification
  - what
- id: setup
  source: '0xf4e87685e323818e0ae35dcdfc3b65106002e456'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  lines:
  - 73
  - 77
  has: ) external onlyOwner {
  says: setupCommittee, owner only, installs a new member list
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0'
  fn: owner()(address)
  is: '0xf98ee8c46baea2b11e4f0450ad9d01861265f76e'
  says: the owner that can call setupCommittee
  for:
  - action
- id: req
  call: '0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0'
  fn: requiredAmountOfSignatures()(uint256)
  is: 3
  says: signatures required
  for:
  - what
- id: amt
  call: '0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0'
  fn: getAmountOfMembers()(uint256)
  is: 5
  says: committee size
  for:
  - what
- id: dap
  call: '0x1e163594e13030244dcaf4cdfc2cd0ba3206da80'
  fn: dataAvailabilityProtocol()(address)
  is: '0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0'
  says: the Astar zkEVM validium lists this committee as its data availability protocol
  for:
  - what
- id: seq
  call: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  fn: rollupIDToRollupData(uint32)((address,uint64,address,uint64,bytes32,uint64,uint64,uint64,uint64,uint64,uint64,uint8))
  args:
  - 2
  is:
  - '0x1e163594e13030244dcaf4cdfc2cd0ba3206da80'
  - 3776
  - '0x0775e11309d75aA6b0967917fB0213C5673eDf81'
  - 9
  - '0x5e5d1aa128d94a3c164b3f76cb54b02fec1387d247b4f500fc562272c717424d'
  - 111408
  - 111408
  - 0
  - 0
  - 17883
  - 4
  - 0
  says: the rollup manager's last sequenced and last verified batch for this validium is 111408, unchanged at the
    block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ccd2050-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ''Astar zkEVM data committee: rotate a member before it takes real code''. This committee confirms
    Astar zkEVM''s validium data when 3 of its 5 members sign with ECDSA. A member whose account takes real code
    no longer counts; an EIP-7702 delegation keeps working. The validium has sequenced no batch since batch 111,408
    on 2025-04-09: it is dormant, not closed for good. Call setupCommittee with a replacement member before that
    member''s account takes real code. INFORMATIONAL PQ-17 (confirmed), kept from the old INFORMATIONAL entry. Refuter
    agreed.'
related: []
---

## What happens

This committee confirms Astar zkEVM's validium data when 3 of its 5 members sign with ECDSA. A member whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The validium has sequenced no batch since batch 111,408 on 2025-04-09: it is dormant, not closed for good.

## Evidence

- [verifyMessage](https://etherscan.io/address/0xf4e87685e323818e0ae35dcdfc3b65106002e456#code) recovers each signer with ECDSA.recover and checks it against the committee hash.
- [setupCommittee](https://etherscan.io/address/0xf4e87685e323818e0ae35dcdfc3b65106002e456#code), owner only, installs a new member list and hash.

## Reviewer notes

### Mechanism

verifyMessage recovers requiredAmountOfSignatures signatures with ECDSA.recover (line 153) and matches each recovered address against the address list, whose hash must equal the stored committeeHash (lines 169, 179). setupCommittee (lines 73-77, onlyOwner) deletes the old member list and installs a new one with a new committeeHash (line 113).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a member with code: verifyMessage has none.
- Ruled out: a per-member replace function: only setupCommittee (the whole list) exists.
- Ruled out: a working committee today: the validium it serves has sequenced nothing since batch 111,408 (2025-04-09).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

---
id: chateaudeschefsv1-f651d8e2-rotate-signer-before-migrating
format: 2
title: Round validator must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: A validator account that takes real code stops being recovered; the owner can set another validator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf651d8e2d24c7438f3d5b60288f0d8e7b3d0051e'
  name: ChateauDesChefsV1
  code: verified
  code_url: https://etherscan.io/address/0x5f89dfc07a2559e805873c91a7235c8ae9052ed0#code
  proxy_of: '0x5f89dfc07a2559e805873c91a7235c8ae9052ed0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcdcaf4cf75836905f19116459b34169eebc02f97'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new validator with setupRound before moving the validator's account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xf651d8e2d24c7438f3d5b60288f0d8e7b3d0051e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005f89dfc07a2559e805873c91a7235c8ae9052ed0'
  says: the address runs the code at the implementation address
  for:
  - notes
- id: pm
  source: '0x5f89dfc07a2559e805873c91a7235c8ae9052ed0'
  file: ChateauDesChefsV1.sol
  says: privateMint is the minting function that takes a signature
  has: function privateMint(
  line: 158
  for:
  - what
- id: ecdsa
  source: '0x5f89dfc07a2559e805873c91a7235c8ae9052ed0'
  file: ERC721RoundsUpgradeable.sol
  says: the signature check is one function; its lines 358-369 hold a recovery compared with the signer
  has: function _checkSignature(
  lines:
  - 358
  - 369
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x5f89dfc07a2559e805873c91a7235c8ae9052ed0'
  file: ERC721RoundsUpgradeable.sol
  says: the recovered address must equal the signer
  has: .recover(sig) == signer
  line: 366
  for:
  - evidence-1
  - justification
  - what
- id: pick
  source: '0x5f89dfc07a2559e805873c91a7235c8ae9052ed0'
  file: ERC721RoundsUpgradeable.sol
  says: the signer is the round's validator
  has: address validator = rounds[roundId].validator;
  lines:
  - 168
  - 169
  for:
  - what
- id: setfn
  source: '0x5f89dfc07a2559e805873c91a7235c8ae9052ed0'
  file: ChateauDesChefsV1.sol
  says: setupRound is the function that edits a round
  has: function setupRound(
  line: 191
  for:
  - action
  - evidence-2
- id: setown
  source: '0x5f89dfc07a2559e805873c91a7235c8ae9052ed0'
  file: ChateauDesChefsV1.sol
  says: setupRound is restricted to the owner
  has: ) external virtual onlyOwner {
  line: 199
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setval
  source: '0x5f89dfc07a2559e805873c91a7235c8ae9052ed0'
  file: ERC721RoundsUpgradeable.sol
  says: setupRound writes the round's validator
  has: round.validator = validator;
  line: 227
  for:
  - action
  - evidence-2
  - justification
  - what
- id: window
  source: '0x5f89dfc07a2559e805873c91a7235c8ae9052ed0'
  file: ERC721RoundsUpgradeable.sol
  says: a mint needs the block time before the round's start plus its duration
  has: block.timestamp < round.startTime + round.duration
  lines:
  - 255
  - 260
  for:
  - evidence-3
  - what
- id: owner
  call: '0xf651d8e2d24c7438f3d5b60288f0d8e7b3d0051e'
  fn: owner()(address)
  is: '0xcdcaf4cf75836905f19116459b34169eebc02f97'
  says: owner reads this address through the proxy
  for:
  - justification
  - what
- id: ocode
  code: '0xcdcaf4cf75836905f19116459b34169eebc02f97'
  is: empty
  says: the owner account holds no code
  for:
  - justification
  - what
- id: rlen
  call: '0xf651d8e2d24c7438f3d5b60288f0d8e7b3d0051e'
  fn: roundsLength()(uint256)
  is: 1
  says: one round exists
  for:
  - notes
- id: round1
  call: '0xf651d8e2d24c7438f3d5b60288f0d8e7b3d0051e'
  fn: rounds(uint256)(uint256,uint32,uint64,uint64,address,uint256,uint256)
  args:
  - 1
  is:
  - 1
  - 10
  - 1681163940
  - 691200
  - '0x04e61552d71b0b90025a3ea23d73c59a54d998a7'
  - 25000000000000000000
  - 0
  says: round 1 has supply 10, starts at 1681163940 for 691200 seconds, validator 0x04e6…98a7, nothing minted
  for:
  - what
- id: paused
  call: '0xf651d8e2d24c7438f3d5b60288f0d8e7b3d0051e'
  fn: paused()(bool)
  is: false
  says: paused reads false
  for:
  - notes
- id: ts
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time at the pinned block
  for:
  - what
- id: round2
  call: '0xf651d8e2d24c7438f3d5b60288f0d8e7b3d0051e'
  fn: privateMint(uint256,uint256,uint256,uint256,bytes)()
  args:
  - 2
  - 1
  - 1
  - 1
  - 0x
  reverts_with: No round validator
  says: 'a signed mint in round 2 reverts: it has no validator'
  for:
  - notes
- id: vcode
  code: '0x04e61552d71b0b90025a3ea23d73c59a54d998a7'
  is: empty
  says: the validator account holds no code
  for:
  - what
- id: vnonce
  nonce: '0x04e61552d71b0b90025a3ea23d73c59a54d998a7'
  is: 0
  says: the validator account has sent no transaction
  for:
  - what
- id: mintfn
  source: '0x5f89dfc07a2559e805873c91a7235c8ae9052ed0'
  file: ChateauDesChefsV1.sol
  line: 134
  has: function mint(
  says: mint is the unsigned mint function
  for:
  - notes
- id: needsig
  source: '0x5f89dfc07a2559e805873c91a7235c8ae9052ed0'
  file: ERC721RoundsUpgradeable.sol
  line: 139
  has: require(rounds[roundId].validator == address(0), "Need a sig");
  says: the unsigned mint requires a round with no validator
  for:
  - notes
- id: mint1
  call: '0xf651d8e2d24c7438f3d5b60288f0d8e7b3d0051e'
  fn: mint(uint256,uint256)()
  args:
  - 1
  - 1
  reverts_with: Need a sig
  says: an unsigned mint in round 1 reverts with Need a sig
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xf651d8e2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-3: state that round 1''s window ended in 2023 (starts 1681163940 + 691200 < block
    time 1794969479), so signed mints already fail; the contract is dormant and the owner can restart it via setupRound;
    the card must say so and not assume the mint path is live; direct-path: could not check whether mint() is open
    for round 1 (the card was edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL card: the signed mint recovers with ECDSA and compares against round 1''s
    validator, which the owner can replace with setupRound; the refuter objected only that the card did not state
    round 1''s timing, which the author added as read values; an unsigned mint for round 1 reverts with Need a sig.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a read: ECDSA recover==signer (366), validator from rounds (168-169), owner-only setupRound writing validator (199, 227), round 1 values and block time read."
  claims: "db9df5f2db9962719489dcc1576e3872fb94f8c66f2fac769e4f355d1e988c07"
related: []
---

## What happens

A signed mint recovers the signer with ECDSA and compares it with round 1's validator. Round 1 starts at 1681163940 and lasts 691200 seconds; the block time is 1794969479. The validator holds no code and sent no transaction; the owner can set another validator.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x5f89dfc07a2559e805873c91a7235c8ae9052ed0#code) requires the ECDSA-recovered address to equal the validator.
- [setupRound](https://etherscan.io/address/0x5f89dfc07a2559e805873c91a7235c8ae9052ed0#code) is owner-only and writes a round's validator.
- [_roundMint](https://etherscan.io/address/0x5f89dfc07a2559e805873c91a7235c8ae9052ed0#code) compares the block time with the round's start plus its duration.

## Reviewer notes

### Mechanism

ecdsa and cmp: the signature check recovers and compares with the signer; pick: that signer is the round's validator; round1, rlen: one round, validator read; vcode, vnonce: validator account state; setfn, setown, setval, owner, ocode: the owner, an account with no code, edits the validator; paused: reads false; window and ts: block time against the round's start plus duration.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: round2: a signed mint in round 2 reverts because that round has no validator.
- Ruled out: paused reads false.
- Ruled out: mintfn, needsig, mint1: the unsigned mint refuses round 1, which has a validator.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

---
id: mtb-d406dc86-rotate-signer-before-migrating
format: 2
title: Rarity signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer account takes real code; an operator can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  name: MTB
  code: verified
  code_url: https://etherscan.io/address/0xd406dc865e45e28c43dd791512b4d844745f314a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace a rarity signer with setSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: cmp
  source: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  file: src/MTB/MTB.sol
  line: 180
  has: if (raritySigner1 == recover_address) {
  says: the address recovered from the signature is compared with stored rarity signers
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  file: src/MTB/MTB.sol
  line: 175
  has: address recover_address = ECDSA.recover(
  says: getRarity recovers the signer with the ECDSA library
  for:
  - evidence-1
  - what
- id: ec
  source: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with the ecrecover precompile and has no ERC-1271 branch here
  for:
  - justification
  - what
- id: use
  source: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  file: src/MTB/MTB.sol
  line: 65
  has: uint8 rarity = getRarity(signature, msg.sender, tokenId);
  says: migrate reads the rarity from the signature
  for:
  - what
- id: req
  source: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  file: src/MTB/MTB.sol
  line: 66
  has: require(rarity != 0, "signature error");
  says: migrate reverts when the recovered address is not a stored signer
  for:
  - what
- id: set
  source: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  file: src/MTB/MTB.sol
  line: 125
  has: function setSigner(address[] memory _signerList) public onlyOperator {
  says: setSigner replaces the four signers and only operator-role accounts may call it
  for:
  - action
  - justification
- id: en
  source: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  file: src/MTB/MTB.sol
  line: 55
  has: require(migrateEnable, "migrate not enable");
  says: migrate needs migrateEnable
  for:
  - notes
- id: cap
  source: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  file: src/MTB/MTB.sol
  line: 70
  has: migratelCount < MigrateSupply,
  says: migrate needs the count below the supply limit
  for:
  - notes
- id: 'on'
  call: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  fn: migrateEnable()(bool)
  is: 'true'
  says: migrateEnable is true at the block
  for:
  - what
- id: cnt
  call: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  fn: migratelCount()(uint256)
  is: '1808'
  says: 1808 migrations counted
  for:
  - what
- id: lim
  call: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  fn: MigrateSupply()(uint256)
  is: '2997'
  says: the limit is 2997
  for:
  - what
- id: nm
  call: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  fn: name()(string)
  is: MetaCene Treasure Box
  says: the token's name
  for:
  - notes
- id: s1
  call: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  fn: raritySigner1()(address)
  is: '0xFE16A56DA7c0a8dB11E18ff424997d002C4d432e'
  says: stored rarity signer 1
  for:
  - notes
- id: c1
  code: '0xfe16a56da7c0a8db11e18ff424997d002c4d432e'
  is: empty
  says: signer 1 holds no code
  for:
  - notes
- id: n1
  nonce: '0xfe16a56da7c0a8db11e18ff424997d002c4d432e'
  is: 0
  says: signer 1 has sent no transaction
  for:
  - notes
- id: s2
  call: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  fn: raritySigner2()(address)
  is: '0xb66B0e8dAA7fC2e60CF1880E024bf90CB0E56fE2'
  says: stored rarity signer 2
  for:
  - notes
- id: c2
  code: '0xb66b0e8daa7fc2e60cf1880e024bf90cb0e56fe2'
  is: empty
  says: signer 2 holds no code
  for:
  - notes
- id: n2
  nonce: '0xb66b0e8daa7fc2e60cf1880e024bf90cb0e56fe2'
  is: 0
  says: signer 2 has sent no transaction
  for:
  - notes
- id: s3
  call: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  fn: raritySigner3()(address)
  is: '0x5B37cAFBe4bBD7A5cC55C34f229e890823580A0b'
  says: stored rarity signer 3
  for:
  - notes
- id: c3
  code: '0x5b37cafbe4bbd7a5cc55c34f229e890823580a0b'
  is: empty
  says: signer 3 holds no code
  for:
  - notes
- id: n3
  nonce: '0x5b37cafbe4bbd7a5cc55c34f229e890823580a0b'
  is: 0
  says: signer 3 has sent no transaction
  for:
  - notes
- id: s4
  call: '0xd406dc865e45e28c43dd791512b4d844745f314a'
  fn: raritySigner4()(address)
  is: '0x8528a2A6a022f2C5Ad456132C234E09DaD602ED1'
  says: stored rarity signer 4
  for:
  - notes
- id: c4
  code: '0x8528a2a6a022f2c5ad456132c234e09dad602ed1'
  is: empty
  says: signer 4 holds no code
  for:
  - notes
- id: n4
  nonce: '0x8528a2a6a022f2c5ad456132c234e09dad602ed1'
  is: 0
  says: signer 4 has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: migrate recovers one of four stored rarity signers with ecrecover and operator-role
    accounts can replace them with setSigner; live at the block; the card names no operator-role holder; the refuter
    answered unsure only because it could not find the holder of OPERATOR_ROLE (a log scan the gateway refuses).'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: migrate requires getRarity (MTB.sol:65-66) matching ecrecover to s1-s4 (no 1271); setSigner is onlyOperator (125,31-32) and sets signers; guards en/cap/on/cnt/lim read open."
  claims: "2ef942c65b2903ac624577cec59e5322e9ba2d0e154fdc07754015cdae219150"
related: []
---

## What happens

Migrating tokens needs a signature from one of four stored rarity signers, recovered with ecrecover. A signer account that takes real code stops matching,. Migration is enabled and under its limit.

## Evidence

- [getRarity](https://etherscan.io/address/0xd406dc865e45e28c43dd791512b4d844745f314a#code) recovers the signer and compares it with the four stored signers.

## Reviewer notes

### Mechanism

rec and ec: the recovery is ecrecover with no ERC-1271 branch. cmp: the result is compared with the stored signers s1 to s4. req: no match reverts migrate. set: setSigner replaces them for operator-role accounts. on, cnt, lim: the path is live. c1-c4, n1-n4: each signer holds no code and has sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: en and cap: the only guards on migrate, both read open by on, cnt and lim.
- Ruled out: Signers holding code at the block: c1 to c4 show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

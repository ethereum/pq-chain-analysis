---
id: waesupgrade-4e8d03f5-rotate-signer-before-migrating
format: 2
title: Operator keys must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Operator flags can be replaced by the owner, so a key is swapped before its account takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e8d03f598e4e4bec570d311a53cdcec8f1c38eb'
  name: WAESUpgrade
  code: verified
  code_url: https://etherscan.io/address/0x4e8d03f598e4e4bec570d311a53cdcec8f1c38eb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd92351e90340fe7d1f7ac4f22efa7b70450d30b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an operator's flag with setOperators before that operator's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x4e8d03f598e4e4bec570d311a53cdcec8f1c38eb'
  file: WAESUpgrade.sol
  line: 926
  has: contract WAESUpgrade is Ownable {
  says: the contract declaration
  for:
  - name
- id: buy
  source: '0x4e8d03f598e4e4bec570d311a53cdcec8f1c38eb'
  file: WAESUpgrade.sol
  line: 983
  has: function buyPickaxes(
  says: the purchase function header
  for:
  - evidence-1
- id: recover
  source: '0x4e8d03f598e4e4bec570d311a53cdcec8f1c38eb'
  file: WAESUpgrade.sol
  lines:
  - 1006
  - 1009
  has: _operators[messageHash.recover(signature)]
  says: the recovered address must be flagged as operator
  for:
  - evidence-1
  - justification
  - what
- id: setops
  source: '0x4e8d03f598e4e4bec570d311a53cdcec8f1c38eb'
  file: WAESUpgrade.sol
  line: 967
  has: function setOperators(
  says: the setOperators header
  for:
  - action
  - justification
  - what
- id: setops-guard
  source: '0x4e8d03f598e4e4bec570d311a53cdcec8f1c38eb'
  file: WAESUpgrade.sol
  line: 970
  has: ) external onlyOwner {
  says: setOperators is owner-only
  for:
  - action
  - justification
  - what
- id: setops-set
  source: '0x4e8d03f598e4e4bec570d311a53cdcec8f1c38eb'
  file: WAESUpgrade.sol
  line: 976
  has: _operators[operators[i]] = isOperators[i];
  says: setOperators writes the flags
  for:
  - action
  - what
- id: owner
  call: '0x4e8d03f598e4e4bec570d311a53cdcec8f1c38eb'
  fn: owner()(address)
  is: '0xdd92351e90340fe7d1f7ac4f22efa7b70450d30b'
  says: the owner address
  for:
  - action
  - justification
  - what
- id: ownerflag
  storage: '0x4e8d03f598e4e4bec570d311a53cdcec8f1c38eb'
  slot: '0xd61f17088af9e88c7b35392b998d55646ac09828b16975e4ab00190c0c831d13'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the operator flag of the owner address (mapping at slot 2) reads true
  for:
  - what
- id: ownercode
  code: '0xdd92351e90340fe7d1f7ac4f22efa7b70450d30b'
  is: empty
  says: the owner address holds no code
  for:
  - what
- id: ownernonce
  nonce: '0xdd92351e90340fe7d1f7ac4f22efa7b70450d30b'
  is: 179
  says: the owner address has sent 179 transactions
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
- who: r-0x4e8d03f5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Operator flags can be replaced by the owner, so a key is swapped before
    its account takes real code.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: WAESUpgrade.sol 1006-1009 requires _operators[recover]; setOperators onlyOwner (970); owner flag slot reads 1; owner has no code."
  claims: "1cf5396b2dd4b2a998a8b938d18517b73cacdc59ea27b1b72d07663ae476d206"
related: []
---

## What happens

A purchase goes through when its signature recovers to an address flagged as operator. The owner can change the flags with setOperators. The owner's address is flagged and holds no code.

## Evidence

- [buyPickaxes](https://etherscan.io/address/0x4e8d03f598e4e4bec570d311a53cdcec8f1c38eb#code) requires the recovered signer to be flagged as operator.

## Reviewer notes

### Mechanism

recover: the signature of the purchase is recovered and its address looked up in the operator flags. setops, setops-set, setops-guard: setOperators writes those flags and is owner-only. owner, ownerflag, ownercode, ownernonce: the owner address reads as flagged, holds no code and has a nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No claim is made about operators other than the owner's address: the flags have no getter and are not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

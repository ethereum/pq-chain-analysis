---
id: universalbridgev1-7d34a477-rotate-signer-before-migrating
format: 2
title: Operator signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A role holder whose account takes real code stops counting; the owner can grant the role to another
  account first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d34a477e2678c8e19d821eec103d4def4af6f4a'
  name: UniversalBridgeV1
  code: verified
  code_url: https://etherscan.io/address/0xdaa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3#code
  proxy_of: '0xdaa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3'
  copies: 2
  family: a4fd8e5cec0cdd4487e26cbd1f98fb58
  upgradeable: 'yes'
  admin: '0x1a472863cf21d5aa27f417df9140400324c48f22'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the operator role to a new key with grantRoles before moving a role holder's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xdaa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3'
  file: src/UniversalBridgeV1.sol
  line: 39
  has: contract UniversalBridgeV1 is
  says: the contract is named UniversalBridgeV1
  for:
  - name
- id: slot
  storage: '0x7d34a477e2678c8e19d821eec103d4def4af6f4a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000daa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3'
  says: the implementation slot names this implementation
  for:
  - proxy_of
- id: upg
  source: '0xdaa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3'
  file: src/UniversalBridgeV1.sol
  line: 368
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: an upgrade needs the owner
  for:
  - upgradeable
- id: ecdsa
  source: '0xdaa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3'
  file: src/UniversalBridgeV1.sol
  lines:
  - 279
  - 316
  has: address recovered = digest.recover(signature);
  says: the request signature is recovered with ECDSA and the recovered address is tested for a role
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xdaa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3'
  file: src/UniversalBridgeV1.sol
  line: 313
  has: bool valid = hasAllRoles(recovered, _OPERATOR_ROLE);
  says: the recovered address must hold the operator role
  for:
  - evidence-1
  - what
- id: grant
  source: '0xdaa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3'
  file: lib/solady/src/auth/OwnableRoles.sol
  line: 207
  has: function grantRoles(address user, uint256 roles) public payable virtual onlyOwner {
  says: grantRoles needs the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7d34a477e2678c8e19d821eec103d4def4af6f4a'
  fn: owner()(address)
  is: '0x1a472863cf21d5aa27f417df9140400324c48f22'
  says: the owner address
  for:
  - action
  - admin
  - justification
  - upgradeable
  - what
- id: ocode
  code: '0x1a472863cf21d5aa27f417df9140400324c48f22'
  is: empty
  says: the owner's account holds no code
  for:
  - notes
- id: logs
  logs: '0x7d34a477e2678c8e19d821eec103d4def4af6f4a'
  topic: '0x715ad5ce61fc9595c7b415289d59cf203f23a94fa06f04af7e489a0a76e1fe26'
  from: 23378780
  to: 23378780
  topics:
  - '0x0000000000000000000000001629ce9df01b10e7cf8837f559037a49d983aa10'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  count: 1
  says: a log in block 23,378,780 gives that account the role with value 1
  for:
  - notes
- id: holder
  call: '0x7d34a477e2678c8e19d821eec103d4def4af6f4a'
  fn: hasAllRoles(address,uint256)(bool)
  args:
  - '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
  - '1'
  is: true
  says: that account holds role value 1 at the block
  for:
  - action
  - what
- id: hcode
  code: '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
  is: empty
  says: that account holds no code
  for:
  - what
- id: hnonce
  nonce: '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
  is: 4
  says: that account has sent 4 transactions
  for:
  - what
- id: paused
  call: '0x7d34a477e2678c8e19d821eec103d4def4af6f4a'
  fn: isPaused()(bool)
  is: false
  says: the pause flag reads false
  for:
  - what
- id: opval
  source: '0xdaa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3'
  file: src/UniversalBridgeV1.sol
  line: 48
  has: uint256 private constant _OPERATOR_ROLE = 1 << 0;
  says: the operator role is value 1 << 0 (line 48)
  for:
  - what
- id: pausegate
  source: '0xdaa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3'
  file: src/UniversalBridgeV1.sol
  lines:
  - 173
  - 175
  has: revert UniversalBridgePaused();
  says: the signed function reverts while the pause flag is set (lines 173-175)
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
- who: r-0x7d34a477, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A role holder whose account takes real code stops counting; the owner can
    grant the role to another account first.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: the recovery and role test sit in _verifyTransactionReq (279-316) and the pause revert sits in initiateTransaction, the signed function (173-175). The card states the path is live: the pause flag is false and an operator holder was read. The owner-only grant, the holder state and the role value are each read."
  claims: "3119613efbb1ad9358bfd9580066d9a1d98c5d3589a988ae82300d4f14130434"
related: []
---

## What happens

A request needs a signature that recovers to an account holding the operator role, value 1 << 0. One such account has no code and has sent 4 transactions; the owner can grant the role to another. The signed function reverts while paused; the pause flag reads false.

## Evidence

- [The signature check](https://etherscan.io/address/0xdaa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3#code) recovers the signer and tests it for the operator role.
- [grantRoles](https://etherscan.io/address/0xdaa1d8d9a7a60f05c4bfdda7ba04adfd24b4d1c3#code) needs the owner.

## Reviewer notes

### Mechanism

ecdsa shows the recovered address tested with hasAllRoles for the operator role (role shows that role's value); holder, hcode and hnonce show one account read holding it, with no code and 4 transactions sent; grant and owner show the owner-only grant and the owner; paused shows the flag. opval shows the role value; pausegate shows the revert while paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ecdsa shows the recovery inside one function with no other branch in its lines 279-316.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

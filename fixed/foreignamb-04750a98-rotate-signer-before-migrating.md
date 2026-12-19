---
id: foreignamb-04750a98-rotate-signer-before-migrating
format: 2
title: Bridge validators must be rotated before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A validator that moves to real code stops counting; the validator contract's owner can replace it
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04750a981778856abfaae060139c7e657f7b59d3'
  name: ForeignAMB
  code: verified
  code_url: https://etherscan.io/address/0x9604d36d29fe2cadeb51a6290700ed3e84a5428d#code
  proxy_of: '0x9604d36d29fe2cadeb51a6290700ed3e84a5428d'
  copies: 6
  family: 915854da60b2fc1eb0b6d6c549ce5a19
  admin: '0x9af49b6b4c4ea23d254d224dd7a360494df54f44'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a validator with the validator contract's owner functions before that validator's account takes
  real code.
evidence_level: source
checks:
- id: impl
  call: '0x04750a981778856abfaae060139c7e657f7b59d3'
  fn: implementation()(address)
  is: '0x9604d36d29fe2cadeb51a6290700ed3e84a5428d'
  says: the proxy forwards to this implementation
  for:
  - proxy_of
- id: name
  source: '0x9604d36d29fe2cadeb51a6290700ed3e84a5428d'
  file: main.sol
  line: 1642
  has: contract ForeignAMB is BasicForeignAMB {
  says: the contract is named ForeignAMB
  for:
  - name
- id: fn
  source: '0x9604d36d29fe2cadeb51a6290700ed3e84a5428d'
  file: main.sol
  lines:
  - 110
  - 143
  has: function hasEnoughValidSignatures(
  says: the signature check is this function, which ends after the isValidator test of each recovered address
  for:
  - notes
- id: ecr
  source: '0x9604d36d29fe2cadeb51a6290700ed3e84a5428d'
  file: main.sol
  line: 138
  has: address recoveredAddress = ecrecover(hash, v, r, s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: isval
  source: '0x9604d36d29fe2cadeb51a6290700ed3e84a5428d'
  file: main.sol
  line: 139
  has: require(_validatorContract.isValidator(recoveredAddress));
  says: the recovered address must be a validator of the validator contract
  for:
  - evidence-1
  - justification
  - what
- id: vc
  call: '0x04750a981778856abfaae060139c7e657f7b59d3'
  fn: validatorContract()(address)
  is: '0x90bede81ae6a0699ab598d07642be4632e745c70'
  says: the validator contract this proxy asks
  for:
  - what
- id: req
  call: '0x90bede81ae6a0699ab598d07642be4632e745c70'
  fn: requiredSignatures()(uint256)
  is: '2'
  says: two signatures are required
  for:
  - what
- id: cnt
  call: '0x90bede81ae6a0699ab598d07642be4632e745c70'
  fn: validatorCount()(uint256)
  is: '2'
  says: the validator contract lists two validators
  for:
  - what
- id: va
  call: '0x90bede81ae6a0699ab598d07642be4632e745c70'
  fn: isValidator(address)(bool)
  args:
  - '0x0b1837a12f40bf4dcb08ed385fdb3570cd2e1fbd'
  is: 'true'
  says: the first listed validator is a validator
  for:
  - what
- id: vb
  call: '0x90bede81ae6a0699ab598d07642be4632e745c70'
  fn: isValidator(address)(bool)
  args:
  - '0xdfc1b7e16a5fceaf1c9c8d355b5d37fab02e3a9d'
  is: 'true'
  says: the second listed validator is a validator
  for:
  - what
- id: ca
  code: '0x0b1837a12f40bf4dcb08ed385fdb3570cd2e1fbd'
  is: empty
  says: the first validator's account has no code
  for:
  - what
- id: cb
  code: '0xdfc1b7e16a5fceaf1c9c8d355b5d37fab02e3a9d'
  is: empty
  says: the second validator's account has no code
  for:
  - what
- id: add
  source: '0x90bede81ae6a0699ab598d07642be4632e745c70'
  file: contracts/upgradeable_contracts/BridgeValidators.sol
  line: 44
  has: function addValidator(address _validator) external onlyOwner {
  says: adding a validator is owner-only
  for:
  - action
  - evidence-2
  - justification
- id: own
  source: '0x90bede81ae6a0699ab598d07642be4632e745c70'
  file: contracts/upgradeable_contracts/Ownable.sol
  lines:
  - 23
  - 25
  has: require(msg.sender == owner());
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - evidence-2
- id: oo
  call: '0x90bede81ae6a0699ab598d07642be4632e745c70'
  fn: owner()(address)
  is: '0xdac26bf679a57c10e1c1f41f547a9af073505a86'
  says: the validator contract's owner
  for:
  - action
  - evidence-2
- id: na
  nonce: '0x0b1837a12f40bf4dcb08ed385fdb3570cd2e1fbd'
  is: 7
  says: the first validator's account has sent 7 transactions
  for:
  - notes
- id: nb
  nonce: '0xdfc1b7e16a5fceaf1c9c8d355b5d37fab02e3a9d'
  is: 4
  says: the second validator's account has sent 4 transactions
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
- who: r-0x04750a98, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A validator that moves to real code stops counting; the validator contract''s
    owner can replace it first.; the refuter was agree, with no objections. The wording the refuter or reviewer
    remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was
    run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: hasEnoughValidSignatures recovers via ecrecover and requires isValidator (main.sol:138-139); requiredSignatures 2, validatorCount 2, both empty-code; addValidator onlyOwner (owner read)."
  claims: "15de5f8ee925e348de623ac2af6c1af2e3c1f8213fc6218cdb9d9726053d12a3"
related: []
---

## What happens

Message signatures are recovered with ecrecover and each recovered address must be a validator in the validator contract. Two signatures are required; the validator contract lists two validators, both accounts with no code.

## Evidence

- [hasEnoughValidSignatures](https://etherscan.io/address/0x9604D36D29fE2cADEB51a6290700ED3e84a5428d#code) recovers each signature and requires the address to be a validator.
- [addValidator](https://etherscan.io/address/0x90BeDE81ae6A0699AB598d07642BE4632E745C70#code) is owner-only, so the owner can replace a validator.

## Reviewer notes

### Mechanism

ecr and isval: the recovered address is passed to isValidator of the validator contract (vc). add and own: addValidator is owner-only; oo reads the owner. ca, cb, na, nb: the two validators have no code and have sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: An ERC-1271 branch: the function in ecr/isval ends after the isValidator check (fn check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

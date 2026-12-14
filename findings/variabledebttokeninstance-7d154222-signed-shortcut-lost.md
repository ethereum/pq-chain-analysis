---
id: variabledebttokeninstance-7d154222-signed-shortcut-lost
format: 2
title: Delegation signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path stops; the holder's direct approveDelegation call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d154222cf62f92f352e93f960b153d70bb14328'
  name: VariableDebtTokenInstance
  code: verified
  code_url: https://etherscan.io/address/0xb2715ba1afc01c977ebc51dbd770e28452d11f70#code
  proxy_of: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Delegate with approveDelegation from the account instead of a signature before moving it to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 65
  has: require(delegator == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: the signed delegation passes only if ecrecover returns the delegator
  for:
  - evidence-1
  - justification
  - what
- id: sigfn
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 43
  has: function delegationWithSig(
  says: the signed delegation function
  for:
  - what
- id: direct
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 38
  has: function approveDelegation(address delegatee, uint256 amount) external override {
  says: the direct delegation function takes no signature
  for:
  - action
  - justification
  - what
- id: name
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/instances/VariableDebtTokenInstance.sol
  line: 6
  has: contract VariableDebtTokenInstance is VariableDebtToken {
  says: the contract's name
  for:
  - name
- id: impl
  storage: '0x7d154222cf62f92f352e93f960b153d70bb14328'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b2715ba1afc01c977ebc51dbd770e28452d11f70'
  says: the address runs the code of the implementation
  for:
  - proxy_of
- id: supply
  call: '0x7d154222cf62f92f352e93f960b153d70bb14328'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: valid
  call: '0x7d154222cf62f92f352e93f960b153d70bb14328'
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x557fE6903744ab3F67D4fC10F2FE8400932901E5'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1'
  - '4102444800'
  - '27'
  - '0xcabe62003f28b6be7b7028480b3b5eae1a1cbdef98b05d4ff2d5effa0afd8786'
  - '0x5f4f5b457bac53ec34dc58749a930c32f7a6b810bb655069f7e95c4beedadf80'
  is: ''
  says: a valid signature of an owner with no code is accepted
  for:
  - notes
- id: bad
  call: '0x7d154222cf62f92f352e93f960b153d70bb14328'
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739000000000000000000000000000000000000000000000000000000000000'
  says: a bad signature is refused for an owner with no code
  for:
  - notes
- id: badstub
  call: '0x7d154222cf62f92f352e93f960b153d70bb14328'
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739000000000000000000000000000000000000000000000000000000000000'
  says: the same bad signature is refused when the owner holds code that answers the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0x7d154222cf62f92f352e93f960b153d70bb14328'
  fn: approveDelegation(address,uint256)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: ''
  says: the holder's direct delegation call succeeds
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
- who: r-0x7d154222, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DebtTokenBase.sol:65 requires delegator == ecrecover; badstub refuses the same bad signature with ERC-1271 code, valid passes today, approveDelegation (line 38) works unsigned; supply reads 0."
  claims: "432a6b5c9e5484da8b2455d49723f587e19a7633f403e3bb2619262792866d88"
related: []
---

## What happens

Total supply reads 0. delegationWithSig accepts a signature only if ecrecover returns the delegator; an owner with ERC-1271 code is not asked. A holder whose account takes real code is refused; the holder's own approveDelegation call works.

## Evidence

- [delegationWithSig](https://etherscan.io/address/0xb2715ba1afc01c977ebc51dbd770e28452d11f70#code) requires ecrecover to return the delegator.

## Reviewer notes

### Mechanism

ecdsa: the signed delegation passes only on an ecrecover match. valid: a valid signature is accepted today. bad and badstub: the same bad signature is refused with and without ERC-1271 code at the owner. direct and approve: the holder's own call needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch: ecdsa shows none, and badstub shows the owner's code is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

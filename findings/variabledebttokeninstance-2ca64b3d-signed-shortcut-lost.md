---
id: variabledebttokeninstance-2ca64b3d-signed-shortcut-lost
format: 2
title: Signed credit delegation stops for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: A delegator that moves to real code loses the signed delegation; its own approveDelegation call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ca64b3d918d6de7cf653b56322cddf5418956d2'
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
action: Delegators call approveDelegation themselves instead of signing a delegation before their account takes
  real code.
evidence_level: source
checks:
- id: ecr
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 65
  has: require(delegator == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: the signed delegation is accepted only when ecrecover returns the delegator
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  lines:
  - 38
  - 40
  has: function approveDelegation(address delegatee, uint256 amount) external override {
  says: approveDelegation sets the delegation for the caller with no signature
  for:
  - action
  - justification
- id: guard
  source: '0xb2715ba1afc01c977ebc51dbd770e28452d11f70'
  file: src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  lines:
  - 52
  - 54
  has: require(block.timestamp <= deadline, Errors.INVALID_EXPIRATION);
  says: the signed path requires a non-zero delegator and an unexpired deadline
  for:
  - notes
- id: valid
  says: a valid signature of the delegator over the current nonce is accepted
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  call: '0x2ca64b3d918d6de7cf653b56322cddf5418956d2'
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - 28
  - '0xc2007848e51879bf956a608c97119d675d20ec7209148f549ecfe0e29bcccc46'
  - '0x617e59e60c1e4ee6e25396e71bd82cf651ceeee71b19176095c94cc186e3cf10'
  is: ''
  for:
  - what
- id: other
  says: the same signature for another delegator reverts with 79
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)
  call: '0x2ca64b3d918d6de7cf653b56322cddf5418956d2'
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - 28
  - '0xc2007848e51879bf956a608c97119d675d20ec7209148f549ecfe0e29bcccc46'
  - '0x617e59e60c1e4ee6e25396e71bd82cf651ceeee71b19176095c94cc186e3cf10'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739000000000000000000000000000000000000000000000000000000000000'
  for:
  - notes
- id: stub
  says: the same call still reverts with 79 when that delegator holds code that answers the ERC-1271 magic value
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)
  call: '0x2ca64b3d918d6de7cf653b56322cddf5418956d2'
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x0000000000000000000000000000000000000001'
  - '5'
  - '99999999999'
  - 28
  - '0xc2007848e51879bf956a608c97119d675d20ec7209148f549ecfe0e29bcccc46'
  - '0x617e59e60c1e4ee6e25396e71bd82cf651ceeee71b19176095c94cc186e3cf10'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: approve
  says: the holder's own approveDelegation call does not revert
  fn: approveDelegation(address,uint256)()
  call: '0x2ca64b3d918d6de7cf653b56322cddf5418956d2'
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: ''
  for:
  - what
- id: nonce
  says: the delegator's nonce reads 0
  fn: nonces(address)(uint256)
  call: '0x2ca64b3d918d6de7cf653b56322cddf5418956d2'
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: '0'
  for:
  - notes
- id: supply
  says: total supply reads 0
  fn: totalSupply()(uint256)
  call: '0x2ca64b3d918d6de7cf653b56322cddf5418956d2'
  is: '0'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x2ca64b3d, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: DebtTokenBase.sol:65 requires delegator == ecrecover; the ERC-1271 stub still reverts 79; valid signature accepted (live); approveDelegation (38-40) needs no signature."
  claims: "7e82952a8698d78330a0e331f679dd755424c9711bd24b6bef8678af07658651"
related: []
---

## What happens

The signed delegation is accepted only when ecrecover returns the delegator; no ERC-1271 branch asks an account with code. A valid signature is accepted today and the holder's own approveDelegation still works. Total supply reads 0.

## Evidence

- [delegationWithSig](https://etherscan.io/address/0xb2715ba1afc01c977ebc51dbd770e28452d11f70#code) requires ecrecover to return the delegator.

## Reviewer notes

### Mechanism

ecr: the signed delegation compares ecrecover's result with the delegator. direct: approveDelegation needs no signature. guard: a deadline and a non-zero delegator are required. valid, other: a signature is accepted only for its signer. stub: code answering ERC-1271 at a delegator does not change the revert.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for delegators with code: stub shows none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

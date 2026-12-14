---
id: exchange-8d731ae4-rotate-signer-before-migrating
format: 2
title: Exchange order signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Orders stop filling if every operator moves to real code, and the admin role holder can replace the
  keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8d731ae4a51f854a609663fb63d341ac40499112'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xdf635afa72205e4845fcc138884ee83dc44a973c#code
  proxy_of: '0xdf635afa72205e4845fcc138884ee83dc44a973c'
  copies: 2
  family: 13ba60686ee1af9d90b7c95d83858771
  upgradeable: 'yes'
  admin: '0x2e1fd209d5a203f095d0538102f4cb2e4c3b8e39'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace any operator key with setOperators before moving that operator's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdf635afa72205e4845fcc138884ee83dc44a973c'
  file: src/exchange/libraries/OrderValidator.sol
  line: 118
  has: return operators[ECDSA.recover(digest, signature)];
  says: the signature is recovered with ECDSA and the result is looked up in the stored operator list, with no ERC-1271
    call
  for:
  - evidence-1
  - justification
  - what
- id: fill
  source: '0xdf635afa72205e4845fcc138884ee83dc44a973c'
  file: src/exchange/Exchange.sol
  lines:
  - 99
  - 106
  has: whenNotPaused
  says: fillOrder runs only when not paused and then validates the order and signature
  for:
  - what
- id: exec
  source: '0xdf635afa72205e4845fcc138884ee83dc44a973c'
  file: src/exchange/Exchange.sol
  lines:
  - 166
  - 168
  has: _trustedExecutors[executor]
  says: fillOrder also requires a trusted executor before the signature check
  for:
  - what
- id: setter
  source: '0xdf635afa72205e4845fcc138884ee83dc44a973c'
  file: src/exchange/Exchange.sol
  line: 325
  has: function setOperators(address[] calldata operators, bool isValid) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: setOperators replaces operators and only a holder of the default admin role may call it
  for:
  - action
  - justification
- id: paused
  call: '0x8d731ae4a51f854a609663fb63d341ac40499112'
  fn: paused()(bool)
  is: false
  says: the exchange is not paused at the block
  for:
  - what
- id: exec1
  call: '0x8d731ae4a51f854a609663fb63d341ac40499112'
  fn: isExecutorTrusted(address)(bool)
  args:
  - '0xc29313db8cecb049135ebe4401acb182cb9e17b1'
  is: true
  says: this executor is trusted at the block
  for:
  - what
- id: exec2
  call: '0x8d731ae4a51f854a609663fb63d341ac40499112'
  fn: isExecutorTrusted(address)(bool)
  args:
  - '0x1faa715aa3c0a0779a2f0af8d6b8c12b575d2107'
  is: true
  says: this executor is trusted at the block
  for:
  - what
- id: admin
  call: '0x8d731ae4a51f854a609663fb63d341ac40499112'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe3dab53d685b347fa68d97c589160abb57bd64e4'
  is: true
  says: this address holds the default admin role at the block
  for:
  - action
  - justification
- id: admin-code
  code: '0xe3dab53d685b347fa68d97c589160abb57bd64e4'
  is: contract
  says: the default admin role holder's account has real code
  for:
  - notes
- id: op1
  call: '0x8d731ae4a51f854a609663fb63d341ac40499112'
  fn: isOperator(address)(bool)
  args:
  - '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: true
  says: this address is a stored operator at the block
  for:
  - what
- id: op1-code
  code: '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: empty
  says: this operator's account has no code at the block
  for:
  - what
- id: op2
  call: '0x8d731ae4a51f854a609663fb63d341ac40499112'
  fn: isOperator(address)(bool)
  args:
  - '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: true
  says: this address is a stored operator at the block
  for:
  - what
- id: op2-code
  code: '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: empty
  says: this operator's account has no code at the block
  for:
  - what
- id: op3
  call: '0x8d731ae4a51f854a609663fb63d341ac40499112'
  fn: isOperator(address)(bool)
  args:
  - '0x37631a1ab9c6c8faff605d01673b460e6b618988'
  is: true
  says: this address is a stored operator at the block
  for:
  - what
- id: op3-code
  code: '0x37631a1ab9c6c8faff605d01673b460e6b618988'
  is: empty
  says: this operator's account has no code at the block
  for:
  - what
- id: op1-nonce
  nonce: '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: 7
  says: this operator has sent 7 transactions at the block
  for:
  - notes
- id: op2-nonce
  nonce: '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: 0
  says: this operator has sent 0 transactions at the block
  for:
  - notes
- id: op3-nonce
  nonce: '0x37631a1ab9c6c8faff605d01673b460e6b618988'
  is: 0
  says: this operator has sent 0 transactions at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x8d731ae4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: order fills trust stored operator keys recovered with ECDSA only; the admin
    role holder can replace them; the exchange is not paused; refuter agreed, no objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OrderValidator.sol:118 ECDSA-recovers into operators; paused false, executors trusted, three operators codeless, setOperators admin-only (Exchange.sol:325)."
  claims: "880f271b2a7dba4e00ba1325edc14bbb5bc6109e8fdfe8dd995645d8a5f3d45b"
related: []
---

## What happens

The exchange fills an order only when its signature recovers by ECDSA to a stored operator address. Orders can be filled now: it is not paused and the two executors read are trusted. The three operators read are accounts without real code; an operator whose account takes real code stops counting.

## Evidence

- [OrderValidator](https://etherscan.io/address/0xdf635afa72205e4845fcc138884ee83dc44a973c#code) recovers the order signature with ECDSA and looks the result up in the operator list.

## Reviewer notes

### Mechanism

ecdsa: the recovered address is looked up in the stored operator list. fill and exec: the guards on fillOrder. setter and admin: who can replace operators. op1-op3 and their code and nonce checks: the three operators read.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ecdsa: there is no ERC-1271 call on the signature path.
- Ruled out: paused, exec1, exec2: not paused, two executors trusted.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

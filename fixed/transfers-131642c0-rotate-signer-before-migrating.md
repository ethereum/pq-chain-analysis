---
id: transfers-131642c0-rotate-signer-before-migrating
format: 2
title: Payments stop for an operator whose account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an operator moves its account to real code; it can register a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  name: Transfers
  code: verified
  code_url: https://etherscan.io/address/0x131642c019af815ae5f9926272a70c84ae5c37ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8899cecfd929504414696c734eaf6300fdbb428c'
value:
  usd: 61
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register a new operator key with registerOperator and sign intents with it before the current operator account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  line: 98
  has: address signer = ECDSA.recover(signedMessageHash, _intent.signature);
  says: the intent's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  lines:
  - 100
  - 102
  has: if (signer != _intent.operator) {
  says: the payment reverts unless the recovered address is the intent's operator
  for:
  - evidence-1
  - justification
  - what
- id: registered-check
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  line: 122
  has: if (feeDestinations[_intent.operator] == address(0)) revert OperatorNotRegistered();
  says: the operator must be registered
  for:
  - action
  - what
- id: doc-operator
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/interfaces/ITransfers.sol
  line: 15
  has: '@member operator The address of the operator (who created and signed the intent).'
  says: the operator creates and signs each intent
  for:
  - what
- id: register
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  lines:
  - 609
  - 610
  has: feeDestinations[_msgSender()] = _msgSender();
  says: any address registers itself as an operator
  for:
  - action
  - evidence-3
  - justification
- id: register-fee
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  lines:
  - 602
  - 603
  has: feeDestinations[_msgSender()] = _feeDestination;
  says: an address registers itself with its own fee destination
  for:
  - action
  - evidence-3
  - justification
- id: unregister
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  lines:
  - 615
  - 616
  has: delete feeDestinations[_msgSender()];
  says: an operator removes its own registration
  for:
  - evidence-3
- id: paused
  call: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: op-registered
  storage: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  slot: '0x3c6d528e35f87026274aefad03d2decfcd3f7cbd8d702b2313954631732475e2'
  is: '0x0000000000000000000000006d8675a52438849d90241cb639fba41bdc3329c8'
  says: 'feeDestinations (slot 3) of operator 0x8fccc78dae0a8f93b0fe6799de888d4c57e273db is set: it is registered'
  for:
  - evidence-2
  - what
- id: reentrancy-slot
  storage: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: slot 1 holds the reentrancy status (1), confirming the layout that puts feeDestinations at slot 3
  for:
  - notes
- id: op-code
  code: '0x8fccc78dae0a8f93b0fe6799de888d4c57e273db'
  is: empty
  says: the registered operator has no code at the block
  for:
  - evidence-2
  - what
- id: past-tx
  tx: '0xfaf9fcf2d1a8b9c4704e121f790715ef7a89c9575fbe78ee09e253b7b5c41781'
  to: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  ok: true
  says: a payment to this contract that succeeded; its Transferred event names operator 0x8fccc78d...73db
  for:
  - evidence-2
  - what
- id: fn-146
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  line: 146
  has: validIntent(_intent)
  says: transferNative checks the intent signature
  for:
  - what
- id: fn-162
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  line: 162
  has: validIntent(_intent)
  says: transferToken checks the intent signature
  for:
  - what
- id: fn-206
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  line: 206
  has: validIntent(_intent)
  says: transferTokenPreApproved checks the intent signature
  for:
  - what
- id: fn-244
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  line: 244
  has: validIntent(_intent)
  says: wrapAndTransfer checks the intent signature
  for:
  - what
- id: fn-267
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  line: 267
  has: validIntent(_intent)
  says: unwrapAndTransfer checks the intent signature
  for:
  - what
- id: fn-313
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  line: 313
  has: validIntent(_intent)
  says: unwrapAndTransferPreApproved checks the intent signature
  for:
  - what
- id: fn-353
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  line: 353
  has: validIntent(_intent)
  says: swapAndTransferUniswapV3Native checks the intent signature
  for:
  - what
- id: fn-368
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  line: 368
  has: validIntent(_intent)
  says: swapAndTransferUniswapV3Token checks the intent signature
  for:
  - what
- id: fn-403
  source: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  file: contracts/transfers/Transfers.sol
  line: 403
  has: validIntent(_intent)
  says: swapAndTransferUniswapV3TokenPreApproved checks the intent signature
  for:
  - what
- id: past-log
  logs: '0x131642c019af815ae5f9926272a70c84ae5c37ab'
  topic: '0xb7ee4fafa10d16ee883a136a3dcc9179d8e6041ba71cc29c2b0bce4f7bdd6e86'
  topics:
  - '0x0000000000000000000000008fccc78dae0a8f93b0fe6799de888d4c57e273db'
  from: 18422027
  to: 18422027
  min: 1
  says: the Transferred event of that block's payment names operator 0x8fccc78dae0a8f93b0fe6799de888d4c57e273db
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-131642c0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Transfers payment contract: each payment function accepts an intent only if the registered operator
    it names signed it with ECDSA, no ERC-1271; an operator registers a new key before its account takes real code.
    Not paused; the operator that signed past payments is registered and has no code. A migration notice: INFORMATIONAL
    PQ-17 (was LOW). whose and project left empty (the old Coinbase Commerce label is not confirmed). No corrections
    by the reader; refuter agreed.'
- who: "reader-42"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validIntent (Transfers.sol:98-102) accepts only an ECDSA signature by the registered operator on all nine payment functions; registerOperator (609-610) lets a new key take over"
  claims: "f257beaeca80d24ea453c21372d991b816ccd3f291fc24980da760dcfd0b2691"
related: []
---

## What happens

Payments here need an intent signed with ECDSA by its registered operator. If that operator's account takes real code, its intents fail; an EIP-7702 delegation keeps working. The contract is not paused, and an operator that signed past payments is still registered.

## Evidence

- [validIntent](https://etherscan.io/address/0x131642c019af815ae5f9926272a70c84ae5c37ab#code) recovers the intent's signature with ECDSA and reverts unless it is the intent's operator.
- [A past payment](https://etherscan.io/tx/0xfaf9fcf2d1a8b9c4704e121f790715ef7a89c9575fbe78ee09e253b7b5c41781) succeeded for an operator that is still registered and has no code at the block.
- Operators register and unregister themselves ([registerOperator](https://etherscan.io/address/0x131642c019af815ae5f9926272a70c84ae5c37ab#code)), so a new key can take over.

## Reviewer notes

### Mechanism

Nine external payment functions (transferNative, transferToken, transferTokenPreApproved, wrapAndTransfer, unwrapAndTransfer, unwrapAndTransferPreApproved, swapAndTransferUniswapV3Native, swapAndTransferUniswapV3Token, swapAndTransferUniswapV3TokenPreApproved) all carry the validIntent and operatorIsRegistered modifiers. validIntent hashes the intent fields with the operator, chain id, caller and this contract, recovers the signature with OpenZeppelin ECDSA.recover (Solidity ecrecover, all gas forwarded) and reverts InvalidSignature unless the recovered address is the intent's operator. operatorIsRegistered requires a non-zero fee destination for that operator. Any address registers itself with registerOperator or registerOperatorWithFeeDestination and removes itself with unregisterOperator; the owner can only pause and unpause and set the sweeper. Storage: _owner and _paused share slot 0, _status slot 1, _sweeper slot 2, feeDestinations slot 3; operator 0x8fccc78d...73db maps to fee destination 0x6d8675a5...29c8 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: validIntent only compares the ECDSA result with the operator (lines 98-100).
- Ruled out: a direct path without the operator's signature: every external payment function carries validIntent (lines 146, 162, 206, 244, 267, 313, 353, 368, 403).
- Ruled out: a paused or retired contract: paused() is false at the block and the operator recovered in past payments is still registered.
- Ruled out: a gas amount fixed in the code: the recovery is Solidity ecrecover inside ECDSA.recover, with all gas forwarded; the scan records no gas constant and no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

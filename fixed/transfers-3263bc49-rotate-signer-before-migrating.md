---
id: transfers-3263bc49-rotate-signer-before-migrating
format: 2
title: Payment intents stop if an operator's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an operator's account takes real code; the operator can register a new address first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3263bc4976c8c180bd5eb90a57ed1a2f1cfcac67'
  name: Transfers
  code: verified
  code_url: https://etherscan.io/address/0x3263bc4976c8c180bd5eb90a57ed1a2f1cfcac67#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8899cecfd929504414696c734eaf6300fdbb428c'
value:
  usd: 104
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register a new operator address and sign intents with it before an operator account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3263bc4976c8c180bd5eb90a57ed1a2f1cfcac67'
  file: contracts/transfers/Transfers.sol
  line: 105
  has: address signer = ECDSA.recover(signedMessageHash, _intent.signature);
  says: the intent's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3263bc4976c8c180bd5eb90a57ed1a2f1cfcac67'
  file: contracts/transfers/Transfers.sol
  lines:
  - 107
  - 109
  has: if (signer != _intent.operator) {
  says: the recovered address must equal the intent's operator, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: registered
  source: '0x3263bc4976c8c180bd5eb90a57ed1a2f1cfcac67'
  file: contracts/transfers/Transfers.sol
  line: 129
  has: if (feeDestinations[_intent.operator] == address(0)) revert OperatorNotRegistered();
  says: the operator must be registered
  for:
  - action
  - what
- id: native-mods
  source: '0x3263bc4976c8c180bd5eb90a57ed1a2f1cfcac67'
  file: contracts/transfers/Transfers.sol
  lines:
  - 153
  - 154
  has: validIntent(_intent, _msgSender())
  says: payment functions run validIntent
  for:
  - what
- id: register
  source: '0x3263bc4976c8c180bd5eb90a57ed1a2f1cfcac67'
  file: contracts/transfers/Transfers.sol
  lines:
  - 802
  - 806
  has: feeDestinations[_msgSender()] = _msgSender();
  says: any address registers itself as an operator
  for:
  - action
  - justification
  - what
- id: register-fee
  source: '0x3263bc4976c8c180bd5eb90a57ed1a2f1cfcac67'
  file: contracts/transfers/Transfers.sol
  lines:
  - 795
  - 799
  has: function registerOperatorWithFeeDestination(address _feeDestination) external {
  says: an address can register with its own fee destination
  for:
  - action
- id: op-registered
  storage: '0x3263bc4976c8c180bd5eb90a57ed1a2f1cfcac67'
  slot: '0x3c6d528e35f87026274aefad03d2decfcd3f7cbd8d702b2313954631732475e2'
  is: '0x0000000000000000000000006d8675a52438849d90241cb639fba41bdc3329c8'
  says: 'feeDestinations[0x8fccc78dae0a8f93b0fe6799de888d4c57e273db] (mapping at slot 3) is set: the operator is
    registered'
  for:
  - evidence-2
- id: op-code
  code: '0x8fccc78dae0a8f93b0fe6799de888d4c57e273db'
  is: empty
  says: the operator has no code at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3263bc49-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what: the contract is dormant (no recovery since block 20,646,317, Aug 2024; 0 txs in 90 days)
    and the card must state that dormancy, as rules require for a dormant contract a live owner could restart'
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Payments go through only when ECDSA recovers the operator registered for the intent; the operator
    can register a new address first. Re-rated from LOW to INFORMATIONAL PQ-17 (migration notice). The refuter agreed
    with every part and asked only that the card call the contract dormant; declined, as on other rows: no check
    at the card''s block can back dormancy without a wide log read.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every checked claim holds on the source and the node: validIntent recovers with ECDSA and requires the registered operator, and operators can register a new address from that address, so this is a PQ-17 migration notice rated INFORMATIONAL with liveness impact and a correct action."
  claims: "d55de725edfb54b68b7e53f6a96296eaccb835a3906c52f3a2bf4793d488204b"
related: []
---

## What happens

Its payment functions accept a transfer intent only when ECDSA recovers its registered operator from the intent's signature. If an operator's account takes real code, its intents revert until it signs with a new registered address; an EIP-7702 delegation keeps working.

## Evidence

- [validIntent](https://etherscan.io/address/0x3263bc4976c8c180bd5eb90a57ed1a2f1cfcac67#code) recovers the signer with ECDSA and reverts unless it equals the intent's operator.
- The operator [0x8fccc78dae0a8f93b0fe6799de888d4c57e273db](https://etherscan.io/address/0x8fccc78dae0a8f93b0fe6799de888d4c57e273db) is registered here and has no code.

## Reviewer notes

### Mechanism

Each payment function (transferNative, transferToken, wrapAndTransfer, swaps, subsidizedTransferToken) runs the validIntent modifier: it hashes the intent, recovers the signer with OpenZeppelin ECDSA and reverts with InvalidSignature unless it equals _intent.operator (lines 105-109). operatorIsRegistered then requires a fee destination for that operator (line 129). Operators register themselves from their own address (registerOperator, registerOperatorWithFeeDestination, lines 795-806), so an operator rotates by registering a new address and signing with it. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for operators with code: validIntent compares only the ECDSA result (lines 105-109).
- Ruled out: a signature others already relied on: the intent is checked in the same call that pays it.
- Ruled out: a fixed gas for the recovery: OpenZeppelin ECDSA forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

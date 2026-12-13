---
id: exchange-31c628a1-rotate-signer-before-migrating
format: 2
title: Jupbot exchange operators must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an operator moves to real code; the admin can then replace that operator with setOperators.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  name: Exchange
  project: jupbot
  code: verified
  code_url: https://etherscan.io/address/0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02#code
  copies: 2
  family: 6550c9d16a7697bf775823d15b051941
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an operator key with setOperators before moving that operator's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  file: src/exchange/libraries/OrderValidator.sol
  line: 118
  has: return operators[ECDSA.recover(digest, signature)];
  says: the order signature is recovered with ECDSA and the recovered address is looked up in the stored operators
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  file: src/exchange/libraries/OrderValidator.sol
  lines:
  - 75
  - 77
  has: revert InvalidOrderSignature();
  says: the order reverts when the recovered address is not an operator
  for:
  - evidence-1
  - what
- id: fill
  source: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  file: src/exchange/Exchange.sol
  lines:
  - 81
  - 85
  has: TokenHelpers.transferFrom(order.tokenIn, msg.sender, address(this), order.amountIn);
  says: fillOrder checks the operator signature, then takes the user's tokens and pays the output back to the user
  for:
  - what
  - whose
- id: rotate
  source: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  file: src/exchange/Exchange.sol
  lines:
  - 263
  - 264
  has: function setOperators(address[] calldata operators, bool isValid) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin can add or remove operators
  for:
  - action
  - justification
  - what
- id: admin
  call: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: 'true'
  says: 0xc8ff…248a holds the default admin role at the block
  for:
  - action
  - justification
  - what
- id: admin-eoa
  code: '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: admin-live
  nonce: '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: 7
  says: the admin account has sent transactions
  for:
  - notes
- id: op1
  call: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  fn: isOperator(address)(bool)
  args:
  - '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: 'true'
  says: the admin is also an operator
  for:
  - notes
- id: op2
  call: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  fn: isOperator(address)(bool)
  args:
  - '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: 'true'
  says: a second account is an operator
  for:
  - notes
- id: op2-eoa
  code: '0x8f7c75702b1de36b621a11a8730e89d2773a21cb'
  is: empty
  says: the second operator has no code
  for:
  - notes
- id: unpaused
  call: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  fn: paused()(bool)
  is: 'false'
  says: the exchange is not paused at the block
  for:
  - notes
- id: no1271
  selector: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never asks ERC-1271 isValidSignature
  for:
  - notes
- id: tx
  tx: '0xfccec16b69a5030ea22268ec13326a47d9cdc990e2c33e3c803b8139a0a4c61f'
  to: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  ok: true
  says: a fillOrder call to this address succeeded, so an operator signature was accepted
  for:
  - evidence-2
- id: team
  source: '0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02'
  file: src/exchange/libraries/OrderValidator.sol
  line: 131
  has: keccak256("Jupbot-Exchange"),
  says: the verified source names the signing domain Jupbot-Exchange
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-31c628a1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Exchange fills only orders an operator signs, checked with ECDSA; the live admin can replace
    operators with setOperators: INFORMATIONAL under PQ-17 (was LOW). Refuter agreed; no reader corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fillOrder needs an operator ECDSA signature (OrderValidator.sol:75-77,118, no 1271); setOperators (Exchange.sol:263) lets the live admin EOA rotate operators; node checks all pass"
  claims: "d752e21cfcac22df606616e0ddbf0096b52003652b76d42b8cfe4edd07d1234f"
related: []
---

## What happens

Jupbot's exchange fills a user's swap only with an order signed by an operator in its stored list, checked with ECDSA. An operator whose account takes real code stops counting; an EIP-7702 delegation keeps working. The admin can replace operators.

## Evidence

- [The order check](https://etherscan.io/address/0x31c628a15792331e1ec8ac3bbb5fbb56ad9cca02#code) recovers the signature with ECDSA and reverts unless the address is a stored operator.
- [A filled order](https://etherscan.io/tx/0xfccec16b69a5030ea22268ec13326a47d9cdc990e2c33e3c803b8139a0a4c61f): a user swapped through this contract with an operator-signed order.

## Reviewer notes

### Mechanism

fillOrder (Exchange.sol lines 74-86, whenNotPaused) calls _validateOrderExecution, which calls OrderValidator.validate (lines 75-77): the EIP-712 digest of the order, executor, executor data, sender and the sender's next nonce is recovered with OpenZeppelin ECDSA.recover (line 118), and the call reverts unless the recovered address is in the _operators mapping. setOperators (Exchange.sol line 263) adds or removes operators and only DEFAULT_ADMIN_ROLE can call it; onlyRole checks msg.sender, so the admin keeps that power even with real code. At the block the contract is not paused, 0xc8ff439b14157aa2c049873cc5037bf04782248a (an account with no code, nonce 7) holds DEFAULT_ADMIN_ROLE and is an operator, and 0x8f7c75702b1de36b621a11a8730e89d2773a21cb (no code, nonce 0) is also an operator. The contract holds no ETH or priced tokens: user tokens come in and go out within fillOrder (lines 83-85).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an operator with code: the source has none, and the final ERC-1271 selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a way to fill an order without an operator signature: fillOrder is the only path to _fillOrder, and no admin function fills orders.
- Ruled out: the family's replay (tx 0x540244a2...) calls the copy 0xaca82b234347b21a5995f54e55ae99ddfea18ee7, not this address, so it is not cited; the copy is its own row.
- Ruled out: a failure under EIP-8151 with nobody migrating: ECDSA.recover forwards all gas to the precompile, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

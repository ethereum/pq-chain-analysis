---
id: exchange-4b91257f-rotate-signer-before-migrating
format: 2
title: Jupbot exchange stops filling orders if its operator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the operator moves its account to real code, and an admin can replace the operator
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  name: Exchange
  project: jupbot
  code: verified
  code_url: https://etherscan.io/address/0x4b91257f25341df444ed20d62152fa132a2b2ac8#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the operator with setOperator before moving the operator's account to real code.
evidence_level: source
checks:
- id: fill
  source: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  file: src/exchange/Exchange.sol
  lines:
  - 75
  - 86
  has: TokenHelpers.transfer(order.tokenOut, msg.sender, actualAmountOut);
  says: fillOrder takes tokenIn from the caller and sends tokenOut back to the caller, after the order is validated
  for:
  - what
  - whose
- id: validate
  source: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  file: src/exchange/Exchange.sol
  line: 150
  has: order.validate(signature, _operator, _nonces);
  says: each fill validates the order signature against the stored operator
  for:
  - evidence-1
- id: recover
  source: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  file: src/exchange/libraries/OrderValidator.sol
  line: 110
  has: return ECDSA.recover(digest, signature) == operator;
  says: the order signature is recovered with ECDSA and compared with the operator
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  file: src/exchange/libraries/OrderValidator.sol
  lines:
  - 73
  - 76
  has: revert InvalidOrderSignature();
  says: a signature that does not recover the operator reverts the fill
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls Solidity's ecrecover
  for:
  - notes
- id: team
  source: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  file: src/exchange/libraries/OrderValidator.sol
  line: 123
  has: keccak256("Jupbot-Exchange"),
  says: the signing domain names the contract Jupbot-Exchange
  for:
  - project
  - what
- id: setop
  source: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  file: src/exchange/Exchange.sol
  lines:
  - 232
  - 241
  has: function setOperator(address operator) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setOperator, callable by the default admin role, replaces the stored operator with a non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: operator
  call: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  fn: getOperator()(address)
  is: '0xc8fF439b14157Aa2C049873cC5037bf04782248a'
  says: the operator whose signature fills orders
  for:
  - what
- id: op-code
  code: '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: empty
  says: the operator account has no code
  for:
  - notes
- id: op-nonce
  nonce: '0xc8ff439b14157aa2c049873cc5037bf04782248a'
  is: 7
  says: the operator account has sent 7 transactions
  for:
  - notes
- id: paused
  call: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  fn: isPaused()(bool)
  is: false
  says: the exchange is not paused
  for:
  - what
- id: executor
  call: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  fn: isExecutorTrusted(address)(bool)
  args:
  - '0x28c11fef1c2ed28b0d082ec71fcc9aad661532d1'
  is: true
  says: executor 0x28c11fef1c2ed28b0d082ec71fcc9aad661532d1 is trusted
  for:
  - notes
- id: executor-code
  code: '0x28c11fef1c2ed28b0d082ec71fcc9aad661532d1'
  is: contract
  says: the trusted executor has code
  for:
  - notes
- id: admin-op
  call: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc8fF439b14157Aa2C049873cC5037bf04782248a'
  is: true
  says: the operator holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin-other
  call: '0x4b91257f25341df444ed20d62152fa132a2b2ac8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0320f7e3fc8cca3e619332404957a5c3d5a1831b'
  is: true
  says: 0x0320f7e3fc8cca3e619332404957a5c3d5a1831b holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin-other-code
  code: '0x0320f7e3fc8cca3e619332404957a5c3d5a1831b'
  is: empty
  says: that admin account has no code
  for:
  - notes
- id: admin-other-nonce
  nonce: '0x0320f7e3fc8cca3e619332404957a5c3d5a1831b'
  is: 16
  says: that admin account has sent 16 transactions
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
- who: r-4b91257f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Jupbot Exchange: a fill passes only when the stored operator''s ECDSA signature recovers (OrderValidator.sol
    110, from Exchange.sol 150); no ERC-1271, no fixed gas. Live: not paused, operator set, executor trusted. A
    default admin (the operator itself, or the live EOA 0x0320) can replace the operator with setOperator. LOW ->
    INFORMATIONAL PQ-17, liveness. project jupbot rests on the signing-domain name in the verified source (lead
    to confirm). The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms operator-only ECDSA fills and admin rotation; pinned checks establish a live path and admins, matching PQ-17, with no duplicate."
  claims: "d79f915c42686f234851a2fb28d3ce93c4230689b721107c598bc62e409e85bc"
related: []
---

## What happens

Jupbot's exchange fills a user's swap only when its stored operator key has signed the order with ECDSA. It is not paused, and the operator is set. If the operator's account takes real code, every fill reverts; an EIP-7702 delegation keeps working.

## Evidence

- [fillOrder](https://etherscan.io/address/0x4b91257f25341df444ed20d62152fa132a2b2ac8#code) recovers the operator's order signature with ECDSA and reverts unless it matches the stored operator.
- [setOperator](https://etherscan.io/address/0x4b91257f25341df444ed20d62152fa132a2b2ac8#code) replaces the operator; the operator itself and one other account hold the admin role that may call it.

## Reviewer notes

### Mechanism

fillOrder is payable, nonReentrant and whenNotPaused. It requires a trusted executor and non-empty executor data, then validate increments the caller's nonce, builds the EIP-712 digest of the order, the caller and that nonce, and recovers it with the ECDSA library, which calls ecrecover. It reverts with InvalidOrderSignature unless the recovered address equals the stored operator; there is no ERC-1271 branch. The fill then pulls tokenIn from the caller, takes fees, delegatecalls the executor and sends tokenOut to the caller. At the block the contract is not paused, the operator is 0xc8ff439b14157aa2c049873cc5037bf04782248a, an account without code that has sent 7 transactions, and executor 0x28c11fef1c2ed28b0d082ec71fcc9aad661532d1 is trusted and has code, so the signed path is live. setOperator, gated by the default admin role, replaces the operator with any non-zero address. The operator itself and 0x0320f7e3fc8cca3e619332404957a5c3d5a1831b, an account without code that has sent 16 transactions, hold that role, and setOperator is a direct call that needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: validate only compares the recovered address with the stored operator.
- Ruled out: a fixed gas amount: the ECDSA library calls Solidity's ecrecover, which forwards the available gas.
- Ruled out: a signature another party already acted on: each operator signature approves one fill bound to the caller and its next nonce, checked in the same transaction that moves the tokens.
- Ruled out: a proxy: the address runs its own code, set up in its constructor; the tool found no proxy slot.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

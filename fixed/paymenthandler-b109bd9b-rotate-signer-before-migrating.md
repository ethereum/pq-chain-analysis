---
id: paymenthandler-b109bd9b-rotate-signer-before-migrating
format: 2
title: Debt payouts cannot start if the price reporter's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the reporter key takes real code; a payment admin can grant the role to another key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb109bd9b3d08c5d5a0cf4028a6cca4785560298a"
  name: "PaymentHandler"
  project: brickken
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb109bd9b3d08c5d5a0cf4028a6cca4785560298a#code
  proxy_of: "0x96afc41bab0e6bac8caa569ee19ba6d7455f3c4c"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Grant the debt price reporter role to a key that stays without code before the current reporter migrates.
evidence_level: source
checks:
- id: set-price
  source: "0x96afc41bab0e6bac8caa569ee19ba6d7455f3c4c"
  file: contracts/handlers/payments/PaymentHandler.sol
  lines: [257, 263]
  has: "require(hasRole(PaymentRoles.DEBT_PRICE_REPORTER_ROLE, signer), SignatureErrors.InvalidSigner(signer));"
  says: setInitialCapitalPrice takes only a report signed by a debt price reporter
  for: [what, evidence-1]
- id: recover
  source: "0x96afc41bab0e6bac8caa569ee19ba6d7455f3c4c"
  file: contracts/utils/SignatureAuth.sol
  line: 49
  has: "signer = ECDSA.recoverCalldata(_hashTypedDataV4(structHash), signature);"
  says: the report's signer is recovered with ECDSA
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0x96afc41bab0e6bac8caa569ee19ba6d7455f3c4c"
  has: "1626ba7e"
  absent: true
  says: the implementation has no ERC-1271 call
  for: [what]
- id: reporter
  call: "0xb109bd9b3d08c5d5a0cf4028a6cca4785560298a"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xe9d0a7b63fbae06e010c4f351fe22af31a9f52985c9339ba2a753f7ddb650301", "0xb8912c444df799e3cf405417734cae16a86d3114"]
  is: "true"
  says: 0xb8912c44 is a debt price reporter
  for: [what, evidence-2]
- id: reporter-eoa
  code: "0xb8912c444df799e3cf405417734cae16a86d3114"
  is: empty
  says: the reporter has no code at the block
  for: [notes]
- id: role-admin
  call: "0xb109bd9b3d08c5d5a0cf4028a6cca4785560298a"
  fn: getRoleAdmin(bytes32)(bytes32)
  args: ["0xe9d0a7b63fbae06e010c4f351fe22af31a9f52985c9339ba2a753f7ddb650301"]
  is: "0x4a76dea3a6231aa5446f85ecde36fb499385f0f3539e800a138fb9855200db67"
  says: the payment admin role administers the reporter role
  for: [justification, action]
- id: grant
  call: "0xb109bd9b3d08c5d5a0cf4028a6cca4785560298a"
  fn: grantRole(bytes32,address)()
  args: ["0xe9d0a7b63fbae06e010c4f351fe22af31a9f52985c9339ba2a753f7ddb650301", "0x000000000000000000000000000000000000dead"]
  from: "0xb8912c444df799e3cf405417734cae16a86d3114"
  is: ""
  says: a payment admin grants the reporter role to another key at the block
  for: [justification, action, evidence-2]
- id: grant-stranger
  call: "0xb109bd9b3d08c5d5a0cf4028a6cca4785560298a"
  fn: grantRole(bytes32,address)()
  args: ["0xe9d0a7b63fbae06e010c4f351fe22af31a9f52985c9339ba2a753f7ddb650301", "0x000000000000000000000000000000000000dead"]
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: anyone else is refused
  for: [justification]
- id: team
  source: "0x96afc41bab0e6bac8caa569ee19ba6d7455f3c4c"
  file: contracts/utils/SignatureAuth.sol
  line: 16
  has: "/// @custom:security-contact tech@brickken.com"
  says: the verified source names Brickken as its security contact
  for: [project]
- id: price-needed
  source: "0x96afc41bab0e6bac8caa569ee19ba6d7455f3c4c"
  file: contracts/handlers/payments/PaymentHandler.sol
  line: 231
  has: "require(_debtData(tokenizedAsset).capitalPricePerToken != 0, DebtErrors.CapitalPriceNotSet(tokenizedAsset));"
  says: a debt repayment reverts until the capital price is set
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setInitialCapitalPrice needs an ECDSA report from a price reporter (PaymentHandler.sol:257-263), repayments need the price (231); a payment admin grants the role"
  claims: "6ce795f03aa19387fa32f708b991abebd1d542f18f1ef1c0aad9116fa754f617"
related: []
---

## What happens

This payment handler sets a debt token's capital price only from a report signed by a holder of its price-reporter role, recovered with ECDSA; debt repayments need that price. If the reporter's account takes real code, its reports stop counting until a payment admin grants the role to another key.

## Evidence

- [setInitialCapitalPrice](https://etherscan.io/address/0x96afc41bab0e6bac8caa569ee19ba6d7455f3c4c#code) requires a report recovered with ECDSA from a debt price reporter.
- [The handler](https://etherscan.io/address/0xb109bd9b3d08c5d5a0cf4028a6cca4785560298a#readContract) names one reporter key; a payment admin grants the role.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of PaymentHandler 0x96afc41b. setInitialCapitalPrice (lines 257-264) recovers the report's signer through SignatureAuth (ECDSA.recoverCalldata, line 49) and requires DEBT_PRICE_REPORTER_ROLE; it is the only way to set a DTO's capital price, which addDebtRepayment requires. The same key also signs payment-admin authorizations (grantTokenRole, the signed addDistribution and addDebtRepayment), not judged here. Under EIP-8151 a reporter with real code is not recovered; a payment admin grants the role to another key.

### Checks

- Header facts at block 26,590,000; row 422 of the post-snapshot proxy rows (#524), family `0x6a95925c`, alone in its family.
- RoleGranted and RoleRevoked logs from creation (block 26,456,259) to the block: 0xb8912c44 got PAYMENT_ADMIN_ROLE and DEBT_PRICE_REPORTER_ROLE at creation, nothing revoked; the default admin is the contract 0xfa7578ce, which also holds PAYMENT_ADMIN_ROLE (initialize, lines 46-60). The verified source names Brickken (security contact).
- eth_getCode at block 26,590,000: 76 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x96afc41bab0e6bac8caa569ee19ba6d7455f3c4c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0x96afc41bab0e6bac8caa569ee19ba6d7455f3c4c can upgrade: _authorizeUpgrade in PaymentHandler does not always revert
- Sourcify/Blockscout for 0xb109bd9b3d08c5d5a0cf4028a6cca4785560298a: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x96afc41bab0e6bac8caa569ee19ba6d7455f3c4c: verified, name PaymentHandler
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation and its role logs (task #561).
- 2026-12-10: second reading (#1449): team named from the verified source; the repayment's need for the price backed by its line.

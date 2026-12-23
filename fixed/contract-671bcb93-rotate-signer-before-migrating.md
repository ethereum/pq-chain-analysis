---
id: contract-671bcb93-rotate-signer-before-migrating
format: 2
title: A signed call is accepted from accounts holding a role
status: candidate
severity: INFORMATIONAL
justification: A signature from an account holding the role passes; a holder moving to real code must plan for it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x671bcb933df2fa29a7029d8285687bae2e6ac527'
  code: bytecode
  code_url: https://etherscan.io/address/0x671bcb933df2fa29a7029d8285687bae2e6ac527#code
  proxy_of: '0x370f12c4799387552888ff312f0f3ad2e257cf1a'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the role to a new key through the role admin before the old key takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x671bcb933df2fa29a7029d8285687bae2e6ac527'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000370f12c4799387552888ff312f0f3ad2e257cf1a'
  says: the proxy's implementation slot names the address whose code the proxy runs
  for:
  - evidence-1
- id: sel-call
  bytecode: '0x370f12c4799387552888ff312f0f3ad2e257cf1a'
  has: 55d38ebb
  says: the implementation's code holds the selector 0x55d38ebb
  for:
  - evidence-1
  - what
- id: grant
  logs: '0x671bcb933df2fa29a7029d8285687bae2e6ac527'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x7ea3a5c4de0ff9e8ab2527638400dbea8fc3189c9d94621f830007e0cca4cd14'
  from: 18548456
  to: 18548456
  has: 5d5082c1c5587b78ecd17e43c7e3f6ee6a9cb444
  says: block 18,548,456 logs one grant of the role to this account
  for:
  - evidence-2
  - what
- id: holds
  call: '0x671bcb933df2fa29a7029d8285687bae2e6ac527'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7ea3a5c4de0ff9e8ab2527638400dbea8fc3189c9d94621f830007e0cca4cd14'
  - '0x5d5082c1c5587b78ecd17e43c7e3f6ee6a9cb444'
  is: 'true'
  says: the account from that grant holds the role at the block
  for:
  - evidence-2
  - what
- id: holder-code
  code: '0x5d5082c1c5587b78ecd17e43c7e3f6ee6a9cb444'
  is: empty
  says: the account that holds the role has no code
  for:
  - what
- id: holder-nonce
  nonce: '0x5d5082c1c5587b78ecd17e43c7e3f6ee6a9cb444'
  is: 0
  says: the account that holds the role has sent no transaction
  for:
  - what
- id: own
  call: '0x671bcb933df2fa29a7029d8285687bae2e6ac527'
  data: '0x55d38ebb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041942aba9f74d032a68cf19e565232444af7572e5b0059fea3ca7bf1c8e3332b257b4041262e7b54f55e63a70125f4fdc437c7a3cca2e0a60674500845f31f0caf1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x671bcb933df2fa29a7029d8285687bae2e6ac527':
      stateDiff:
        '0x79a133d0962ab04d591b5c5e32f558c9824490911d67afcee8e9d7801b611201': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x000000000000000000000000000000000000dead':
      code: '0x600160005260206000f3'
  is: ''
  says: with a throwaway key's account holding the role in the override, the call signed by that key does not revert
  for:
  - justification
  - what
- id: other
  call: '0x671bcb933df2fa29a7029d8285687bae2e6ac527'
  data: '0x55d38ebb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004143b6674ead05008ccbd0f9b57de48011ae3b42d51d9020fef9a214403d00a6607f1a81b30e18c10798987ea26f31453710e62a059a292d6092a091dea4a382ad1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x671bcb933df2fa29a7029d8285687bae2e6ac527':
      stateDiff:
        '0x79a133d0962ab04d591b5c5e32f558c9824490911d67afcee8e9d7801b611201': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x000000000000000000000000000000000000dead':
      code: '0x600160005260206000f3'
  reverts_with: '0x8baa579f'
  says: the same call signed by another key reverts with 0x8baa579f
  for:
  - justification
  - what
- id: norole
  call: '0x671bcb933df2fa29a7029d8285687bae2e6ac527'
  data: '0x55d38ebb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041942aba9f74d032a68cf19e565232444af7572e5b0059fea3ca7bf1c8e3332b257b4041262e7b54f55e63a70125f4fdc437c7a3cca2e0a60674500845f31f0caf1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x600160005260206000f3'
  reverts_with: '0x8baa579f'
  says: without the role in the override, the call signed by the first key reverts with 0x8baa579f
  for:
  - justification
  - what
- id: admin-role
  call: '0x671bcb933df2fa29a7029d8285687bae2e6ac527'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x846721b6048a1edf774dccd249465beef53d2d3b'
  is: 'true'
  says: this account holds the role with id 0x00
  for:
  - action
  - what
- id: admin-code
  code: '0x846721b6048a1edf774dccd249465beef53d2d3b'
  is: empty
  says: that account has no code
  for:
  - notes
- id: admin-nonce
  nonce: '0x846721b6048a1edf774dccd249465beef53d2d3b'
  min: 1
  says: that account has sent transactions
  for:
  - notes
- id: grant-ok
  call: '0x671bcb933df2fa29a7029d8285687bae2e6ac527'
  data: '0x2f2ff15d7ea3a5c4de0ff9e8ab2527638400dbea8fc3189c9d94621f830007e0cca4cd140000000000000000000000005f7eed6d446765b5de82730b1df812fa2a99e0b3'
  from: '0x846721b6048a1edf774dccd249465beef53d2d3b'
  is: ''
  says: a call with selector 0x2f2ff15d and the role id and an account does not revert when sent from that account
  for:
  - action
  - what
- id: grant-no
  call: '0x671bcb933df2fa29a7029d8285687bae2e6ac527'
  data: '0x2f2ff15d7ea3a5c4de0ff9e8ab2527638400dbea8fc3189c9d94621f830007e0cca4cd140000000000000000000000005f7eed6d446765b5de82730b1df812fa2a99e0b3'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'AccessControl: account 0x0000000000000000000000000000000000000001 is missing role'
  says: the same call from another address reverts with a missing-role message
  for:
  - action
  - what
- id: role-admin
  call: '0x671bcb933df2fa29a7029d8285687bae2e6ac527'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x7ea3a5c4de0ff9e8ab2527638400dbea8fc3189c9d94621f830007e0cca4cd14'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of the signing role is role 0x00
  for:
  - action
  - what
- id: grant-sel
  selector: '0x370f12c4799387552888ff312f0f3ad2e257cf1a'
  fn: grantRole(bytes32,address)
  says: the implementation's code holds the selector of grantRole(bytes32,address)
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x671bcb93, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signature from an account holding the role passes; a holder moving to
    real code must plan for it. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: selector, role grant log, hasRole, no code and nonce 0 for the holder, role-admin read, grant-ok/grant-no pair, and the own/other/norole differential (one variable each). Rule 6: the card states what it reads and leaves who else holds the role and whether the call is open to all callers as stated open questions of a candidate."
  claims: "2347176090444f583780591365e38a142da9df8d43afb17334edf5ba57599117"
related: []
---

## What happens

The call with selector 0x55d38ebb passes its signature check for an account that holds the role 0x7ea3…cd14. 0x5d50…b444 holds that role, has no code and has sent no transaction. The role admin can call grantRole; another account's call reverts.

## Evidence

- [The proxy's code page](https://etherscan.io/address/0x671bcb933df2fa29a7029d8285687bae2e6ac527#code) runs the implementation named in its implementation slot.
- [The address page of the account holding the role](https://etherscan.io/address/0x5d5082c1c5587b78ecd17e43c7e3f6ee6a9cb444); the grant is logged in block 18,548,456.

## Reviewer notes

### Mechanism

Checks own, other and norole change one variable each: the signature (own against other) and the role slot of the signing account (own against norole). A key whose account holds the role in the override passes the signature check; the other key and the unset role revert with 0x8baa579f.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Role holders other than the one grant read in block 18,548,456 were not read; the logs of other blocks are not part of this card.

### Questions

- Who else holds the role (grant logs name holders) and whether other functions check signatures against it are not read: the implementation has no verified source.
- Whether the signed call is open to every caller is not read: the calls above are made from one address that is also the account named in the call.
- A call check cannot show that the grant writes the role.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

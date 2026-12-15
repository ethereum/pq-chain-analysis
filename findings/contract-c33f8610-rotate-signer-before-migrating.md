---
id: contract-c33f8610-rotate-signer-before-migrating
format: 2
title: Market's indexer keys must be replaced before they move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an indexer account moves to real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc33f8610941be56fb0d84e25894c0d928cc97dde'
  code: bytecode
  code_url: https://etherscan.io/address/0xc33f8610941be56fb0d84e25894c0d928cc97dde#code
  proxy_of: '0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xddac7e8b536e6c1f4acfe7d64488fcb47a6560b0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the indexer role to a new key and revoke the old one before an indexer account moves to real code.
evidence_level: bytecode
checks:
- id: wd
  selector: '0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4'
  fn: bulkWithdrawItems((address,address,uint256[]),(uint256,uint8,bytes32,bytes32))
  says: the implementation has bulkWithdrawItems, which takes the item data and a signature (deadline, v, r, s)
  for:
  - what
- id: tr
  selector: '0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4'
  fn: bulkTransferItems((address,address,uint256[]),(uint256,uint8,bytes32,bytes32))
  says: the implementation has bulkTransferItems, which takes the item data and a signature (deadline, v, r, s)
  for:
  - what
- id: role
  bytecode: '0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4'
  has: 7f6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad8361086e56
  says: the recovered address is looked up in the role keccak256('INDEXER_ROLE')
  for:
  - evidence-1
  - justification
  - what
- id: wrongsig
  bytecode: '0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4'
  has: 454d3a2077726f6e6720736967
  says: 'the code reverts with ''EM: wrong sig'' when the recovered address lacks the role'
  for:
  - evidence-1
  - what
- id: gas
  bytecode: '0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4'
  has: 855afa
  says: the one STATICCALL forwards all remaining gas
  for:
  - evidence-1
- id: count
  call: '0xc33f8610941be56fb0d84e25894c0d928cc97dde'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad'
  is: '2'
  says: two keys hold the indexer role through the proxy
  for:
  - evidence-2
  - what
- id: indexer0
  call: '0xc33f8610941be56fb0d84e25894c0d928cc97dde'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad'
  - '0'
  is: '0x5dEa8369776d279bB812C93C3b095Cf593724069'
  says: the first indexer key
  for:
  - evidence-2
  - justification
  - what
- id: indexer1
  call: '0xc33f8610941be56fb0d84e25894c0d928cc97dde'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad'
  - '1'
  is: '0x818D4B7eFDf9fE70E2eD69084B4a0dDeDb8818A2'
  says: the second indexer key
  for:
  - evidence-2
  - justification
  - what
- id: code0
  code: '0x5dea8369776d279bb812c93c3b095cf593724069'
  is: empty
  says: the first indexer has no code
  for:
  - what
- id: code1
  code: '0x818d4b7efdf9fe70e2ed69084b4a0ddedb8818a2'
  is: empty
  says: the second indexer has no code
  for:
  - what
- id: roleadmin
  call: '0xc33f8610941be56fb0d84e25894c0d928cc97dde'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x6079ef92c469f60f827bc79ca21116dbad0e64f3070fe130cebe8b0bb18d9dad'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the indexer role is managed by the default admin role
  for:
  - action
  - evidence-2
- id: admin0
  call: '0xc33f8610941be56fb0d84e25894c0d928cc97dde'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x92545Caf654109b354ff5BcC7b5a4343f77BF269'
  says: the default admin role is held by this account
  for:
  - action
  - evidence-2
  - justification
- id: adminnonce
  nonce: '0x92545caf654109b354ff5bcc7b5a4343f77bf269'
  is: 390
  says: the admin account has sent 390 transactions, so it is live
  for:
  - action
- id: grant
  selector: '0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4'
  fn: grantRole(bytes32,address)
  says: the role admin can grant the indexer role to a new key
  for:
  - action
  - justification
- id: revoke
  selector: '0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4'
  fn: revokeRole(bytes32,address)
  says: the role admin can revoke an old indexer key
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c33f8610, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the market does not release escrowed items only on an indexer-role signature; checkout
    releases them when its exchange contract (EXCHANGE_ROLE) calls, with no signature checked here. Say the bulk
    withdraw and transfer paths need an indexer-role signature, and checkout is called by the exchange. (the card
    was edited after this answer)'
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if an indexer moves its account to code, and the admin can replace
    the indexer keys. On the refuter''s objection, the card now says only bulk withdraw and bulk transfer need an
    indexer signature (the exchange contract also releases items through checkout).'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode shows both bulk functions gated only by a deadline, an ecrecover via one all-gas STATICCALL and hasRole(INDEXER_ROLE); node confirms 2 codeless indexers and a live DEFAULT_ADMIN."
  claims: "2c91c7ad3f1b315de28c4378e4734e8063760e6afd488cf2f4e990c2b682d8ed"
related: []
---

## What happens

Its bulk withdraw and bulk transfer of escrowed items need a signature from a key that holds its indexer role. Two keys hold that role. If one moves its account to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x11ba2230f2275e9dedf3a3147249e9bcb6acadb4#code) recovers the signer and requires that it hold the indexer role, else it reverts.
- Through the [proxy](https://etherscan.io/address/0xc33f8610941be56fb0d84e25894c0d928cc97dde#readProxyContract), two keys hold the indexer role and one admin key can grant and revoke it.

## Reviewer notes

### Mechanism

The proxy delegates to unverified code. bulkWithdrawItems (0xeaa2fcda) and bulkTransferItems (0xf28396cf) each check a deadline, hash the item data with the caller, and share one recovery: a STATICCALL to the precompile that forwards all gas (DUP6 GAS STATICCALL), whose result goes to hasRole(INDEXER_ROLE, recovered) (PUSH32 of keccak256('INDEXER_ROLE') then the role lookup); a false result reverts with 'EM: wrong sig'. There is no code-size branch or ERC-1271 call: the implementation has no CALL opcode at all, only that one STATICCALL. Through the proxy at the block, INDEXER_ROLE has two members (both accounts with no code and nonce 0, so they sign off-chain), and its admin role is DEFAULT_ADMIN_ROLE, held by one account with no code and nonce 390, which is also the Ownable owner and the owner of the ProxyAdmin. grantRole and revokeRole are present, so that admin can install a new indexer key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an indexer with code: the implementation's only external call is the one STATICCALL to the precompile, and it forwards all gas, so no fixed gas amount.
- Ruled out: unused implementation: this address is the initialized proxy; its own roles and owner are set (getRoleMember reads), unlike the bare implementation, which was removed for that reason.
- Ruled out: rechecked-later: an indexer signature is an authorisation the indexer issues with a deadline; a lost one can be reissued by a new indexer key, so no party is left holding a signature it already acted on.
- Ruled out: the role check is not closed: the admin key is an account with no code that has sent 390 transactions, so it can still grant and revoke the role.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

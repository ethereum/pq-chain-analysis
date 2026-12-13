---
id: contract-99928d74-rotate-signer-before-migrating
format: 2
title: SynX router admin must replace an operator key before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until an operator account moves to real code; the live admin can then grant the operator role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99928d74b065cbf119c0e4386d292447c4e44594'
  code: bytecode
  code_url: https://etherscan.io/address/0x99928d74b065cbf119c0e4386d292447c4e44594#code
  proxy_of: '0x2612bee03f94ba2a00f31c34e587e8d4d5f85085'
  copies: 1
  upgradeable: 'yes'
  admin: '0x77cf781d8eded42361496de88fe07dcaa00fd707'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the operator role to a new key and revoke the old one before moving an operator account to real code.
evidence_level: bytecode
checks:
- id: domain
  call: '0x99928d74b065cbf119c0e4386d292447c4e44594'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000099928d74b065cbf119c0e4386d292447c4e4459400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000001253796e582e466163746f7279526f757465720000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: eip712Domain() names the signing domain SynX.FactoryRouter, version 1, on this address
  for:
  - what
- id: init
  storage: '0x99928d74b065cbf119c0e4386d292447c4e44594'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy is initialized (OpenZeppelin Initializable version 1)
  for:
  - what
- id: ecdsa
  bytecode: '0x2612bee03f94ba2a00f31c34e587e8d4d5f85085'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x2612bee03f94ba2a00f31c34e587e8d4d5f85085'
  has: 5b5f5f5f5f612bee868661336756
  says: ECDSA.recover calls tryRecover on the digest and signature
  for:
  - evidence-1
  - what
- id: role-a
  bytecode: '0x2612bee03f94ba2a00f31c34e587e8d4d5f85085'
  has: 612be092505050565b90506126c77f97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b92982612a3c565b
  says: after ECDSA.recover, the recovered address is passed with OPERATOR_ROLE to the role check (first request
    path)
  for:
  - evidence-1
  - justification
  - what
- id: role-b
  bytecode: '0x2612bee03f94ba2a00f31c34e587e8d4d5f85085'
  has: 612be092505050565b90506128587f97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b92982612a3c565b
  says: after ECDSA.recover, the recovered address is passed with OPERATOR_ROLE to the role check (second request
    path)
  for:
  - evidence-1
  - what
- id: unauthorized
  bytecode: '0x2612bee03f94ba2a00f31c34e587e8d4d5f85085'
  has: 7fe2517d3f
  says: the role check reverts with AccessControlUnauthorizedAccount when the account lacks the role
  for:
  - evidence-1
  - what
- id: operator-role
  call: '0x99928d74b065cbf119c0e4386d292447c4e44594'
  fn: OPERATOR_ROLE()(bytes32)
  is: '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  says: the role the signature checks use is OPERATOR_ROLE
  for:
  - what
- id: no-1271
  bytecode: '0x2612bee03f94ba2a00f31c34e587e8d4d5f85085'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: grant
  bytecode: '0x2612bee03f94ba2a00f31c34e587e8d4d5f85085'
  has: 60205260409020600101546108bc81612401565b6108c6838361246f56
  says: grantRole reads the role's admin role, checks that the caller holds it, then grants the role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  bytecode: '0x2612bee03f94ba2a00f31c34e587e8d4d5f85085'
  has: 602052604090206001015461225d81612401565b6108c6838361253b56
  says: revokeRole reads the role's admin role, checks that the caller holds it, then revokes the role
  for:
  - action
  - evidence-2
- id: only-role
  bytecode: '0x2612bee03f94ba2a00f31c34e587e8d4d5f85085'
  has: 5b61240b8133612a3c56
  says: onlyRole checks the caller (msg.sender), not a signature
  for:
  - action
- id: role-admin
  call: '0x99928d74b065cbf119c0e4386d292447c4e44594'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers OPERATOR_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x99928d74b065cbf119c0e4386d292447c4e44594'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000e6b0c133c0cd0d78f9741c94911d3054773'
  is: true
  says: 0x00000e6b... holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-live
  nonce: '0x00000e6b0c133c0cd0d78f9741c94911d3054773'
  min: 272
  says: the admin account has sent 272 transactions, so it is a live key
  for:
  - evidence-2
  - justification
- id: admin-eoa
  code: '0x00000e6b0c133c0cd0d78f9741c94911d3054773'
  is: empty
  says: the admin is an account without code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-99928d74, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: an operator cannot hand over its role (it can only renounce); the admin must grant OPERATOR_ROLE
    to a new key, e.g. ''SynX router admin must replace an operator key before it moves to real code''; key-state:
    who holds OPERATOR_ROLE is not established; the card should name the operator key(s) or say none was found;
    cold read: the card does not say whose money the signed requests move (the card was edited after this answer)'
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SynX FactoryRouter proxy (unverified): signed requests count only when an ECDSA signature recovers
    to an OPERATOR_ROLE holder, no ERC-1271; the live admin 0x00000e6b (272 txs) grants and revokes the role. PQ-17
    migration notice, INFORMATIONAL, candidate. Refuter objections: title corrected to name the admin, since an
    operator can only renounce; who holds OPERATOR_ROLE and whose money the requests move stay open questions (not
    readable without logs), so the card stays a candidate.'
- who: "reader-78"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every card check passes at the block; only the name, code and source lookups could not run (Blockscout HTTP 500, Sourcify 404 for unverified code)."
  claims: "980ab5bb97b761a96038d15ee093a0365821adb63cf2f6b5cb8b3fdb8e4c8235"
related: []
---

## What happens

This SynX factory router accepts signed requests only when an ECDSA signature recovers to a holder of its operator role. An operator that moves its account to real code stops counting; an EIP-7702 delegation keeps working. The admin can grant the role to a new key.

## Evidence

- The [router's code](https://etherscan.io/address/0x2612bee03f94ba2a00f31c34e587e8d4d5f85085#code) recovers each request signature with ECDSA and reverts unless the signer holds the operator role.
- The [admin account](https://etherscan.io/address/0x00000e6b0c133c0cd0d78f9741c94911d3054773) holds the default admin role, which grants and revokes the operator role.

## Reviewer notes

### Mechanism

The proxy runs 0x2612bee0 through its EIP-1967 slot and is initialized (Initializable slot = 1); its EIP-712 domain is SynX.FactoryRouter. Two internal checks read the signed request: one at 0x2718 (deadline at struct offset 0xe0, nonce at 0xc0, whitelisted address at 0xa0; called from eight request functions) and one at 0x25df (deadline 0xc0, nonce 0xa0; called from two more). Both build an EIP-712 digest, call ECDSA.recover (0x2be0 -> tryRecover 0x3367 -> precompile 1 at 0x3bcb, with OpenZeppelin's s-bound check), then call _checkRole(OPERATOR_ROLE, recovered) at 0x2a3c, which reverts AccessControlUnauthorizedAccount (0xe2517d3f), then mark the nonce used. grantRole and revokeRole read the role's admin and call the same _checkRole with CALLER (onlyRole at 0x2401) before _grantRole (0x246f) or _revokeRole (0x253b). getRoleAdmin(OPERATOR_ROLE) is 0x00, held by the EOA 0x00000e6b..., which also owns the ProxyAdmin and has sent 272 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: the implementation's bytecode has no 0x1626ba7e and recovers with the precompile only.
- Ruled out: a gas amount fixed in code: the precompile call forwards GAS (0x3bca), so nothing breaks under the change with nobody migrating.
- Ruled out: an unused address: the proxy is initialized and its nonce is 138 (it has deployed contracts); the implementation 0x2612bee0 is the code behind it, not a separate card here.
- Ruled out: a signature another party holds and acts on later: the operator signature authorises a request at the time it is sent and its nonce is then marked used; nothing re-checks it later.

### Questions

- Which accounts hold OPERATOR_ROLE (0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929) at block 26,438,999? It needs this address's RoleGranted and RoleRevoked logs; if nobody holds it, the signed requests are already closed until the admin grants it.
- Whose money do the signed requests move (users' deposits and withdrawals through vaults this router deploys, or the operator's), and was any signed request sent in the 90 days to the block?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

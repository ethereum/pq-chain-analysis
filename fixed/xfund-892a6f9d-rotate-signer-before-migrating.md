---
id: xfund-892a6f9d-rotate-signer-before-migrating
format: 2
title: 'XFUND: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x892a6f9df0147e5f079b0993f486f9aca3c87881'
  name: XFUND
  code: verified
  code_url: https://etherscan.io/address/0x892a6f9df0147e5f079b0993f486f9aca3c87881#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 4499
  basis: held
activity:
  txs_90d: 820
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x892a6f9df0147e5f079b0993f486f9aca3c87881'
  file: XFUND.sol
  line: 1320
  has: address issuer = ECDSA.recover(message, ticket);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x892a6f9df0147e5f079b0993f486f9aca3c87881'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x892a6f9df0147e5f079b0993f486f9aca3c87881'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x892a6f9df0147e5f079b0993f486f9aca3c87881'
  file: XFUND.sol
  line: 1322
  has: 'require(hasRole(ISSUER_ROLE, issuer), "xFUND: ticket invalid or issuer does not have issuer role");'
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x892a6f9df0147e5f079b0993f486f9aca3c87881'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf8e990483278d4538a722e943543b0f9107615f5'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - notes
  - justification
  - what
- id: issuers-now
  call: '0x892a6f9df0147e5f079b0993f486f9aca3c87881'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x114e74f6ea3bd819998f78687bfcb11b140da08e9b7d222fa9c1f1ba1f2aa122'
  is: 0
  says: the signing role (ISSUER_ROLE) has no holder at the block, so no ticket passes the role check
  for:
  - what
  - evidence-3
  - notes
- id: issuer-role-admin
  call: '0x892a6f9df0147e5f079b0993f486f9aca3c87881'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x114e74f6ea3bd819998f78687bfcb11b140da08e9b7d222fa9c1f1ba1f2aa122'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signing role is administered by the default admin role
  for:
  - what
  - evidence-2
  - notes
- id: grant-setter
  source: '0x892a6f9df0147e5f079b0993f486f9aca3c87881'
  file: XFUND.sol
  lines:
  - 532
  - 533
  has: 'function grantRole(bytes32 role, address account) public virtual { require(hasRole(_roles[role].adminRole, _msgSender()), "AccessControl: sender must be an admin to grant");'
  says: a holder of the role's admin role can grant the signing role
  for:
  - what
  - action
  - evidence-2
  - notes
- id: admin
  call: '0x892a6f9df0147e5f079b0993f486f9aca3c87881'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x481fe690e23a9dbad9fa257b9908fcdbe78e55cf'
  says: the default admin role is held by 0x481fe690e23a9dbad9fa257b9908fcdbe78e55cf at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: admin-code
  code: '0x481fe690e23a9dbad9fa257b9908fcdbe78e55cf'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-3
  - notes
- id: admin-live
  nonce: '0x481fe690e23a9dbad9fa257b9908fcdbe78e55cf'
  min: 1
  says: the admin's account has sent transactions, so it can grant the signing role
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers via ECDSA (XFUND.sol:1320) and requires ISSUER_ROLE (1322), no 1271 selector; role has 0 holders, admin role held by a live EOA that can grantRole (532)"
  claims: "9b4bd662cba309e51b57d0bc41ff1c86a1834fd8ff150bb3ebb7df358e17d27e"
related: []
---

## What happens

XFUND mints on claim only with an ECDSA ticket from a holder of its signing role, but claim is shut at the block: nobody holds that role. Its admin can grant the role with grantRole; then a holder whose account takes real code breaks claims. EIP-7702 delegations still work.

## Evidence

- [claim](https://etherscan.io/address/0x892a6f9df0147e5f079b0993f486f9aca3c87881#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x892a6f9df0147e5f079b0993f486f9aca3c87881#code) gives the signing role to a key; only a holder of the default admin role can call it.
- No account holds the signing role at the block; the admin is [0x481f…55cf](https://etherscan.io/address/0x481fe690e23a9dbad9fa257b9908fcdbe78e55cf), an account without code.

## Reviewer notes

### Mechanism

claim (XFUND.sol, line 1304) recovers a signer on line 1320 and tests it on line 1322 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claim requires hasRole(ISSUER_ROLE, issuer) (line 1322), and getRoleMemberCount(ISSUER_ROLE) is 0 at the block. The role's admin is the default admin role, held by 0x481f…55cf, an account without code that has sent transactions; it can grant the role with grantRole (line 532); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#519) states that no account holds the signing role and that the default admin can grant it; migration notice and rating stand.

---
id: hootenani-c5344bfa-rotate-signer-before-migrating
format: 2
title: Mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner account is the signer and must be replaced before it takes real code; the admin role replaces
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5344bfa4464118f7522b6dd97ee992466f68fe9'
  name: Hootenani
  code: verified
  code_url: https://etherscan.io/address/0xc5344bfa4464118f7522b6dd97ee992466f68fe9#code
  copies: 1
  admin: '0x3dfc9dc8c6affd4b1d4c7c33f81822b64ca51de2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to a new key before moving the owner's account to real code.
evidence_level: source
checks:
- id: nm
  source: '0xc5344bfa4464118f7522b6dd97ee992466f68fe9'
  file: contracts/Hootenani1155.sol
  line: 12
  has: contract Hootenani is
  says: the contract is declared Hootenani
  for:
  - name
- id: mintfn
  source: '0xc5344bfa4464118f7522b6dd97ee992466f68fe9'
  file: contracts/Hootenani1155.sol
  line: 105
  has: verifySign(_tokenURI, msg.sender, sign);
  says: mint calls verifySign
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xc5344bfa4464118f7522b6dd97ee992466f68fe9'
  file: contracts/Hootenani1155.sol
  line: 171
  has: owner ==
  says: verifySign compares owner with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xc5344bfa4464118f7522b6dd97ee992466f68fe9'
  file: contracts/Hootenani1155.sol
  line: 172
  has: ecrecover(
  says: the recovered address comes from ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc5344bfa4464118f7522b6dd97ee992466f68fe9'
  file: contracts/Hootenani1155.sol
  line: 84
  has: owner = newOwner;
  says: transferOwnership sets owner
  for:
  - action
  - justification
- id: guard
  source: '0xc5344bfa4464118f7522b6dd97ee992466f68fe9'
  file: contracts/Hootenani1155.sol
  line: 75
  has: onlyRole("ADMIN_ROLE")
  says: transferOwnership needs the admin role
  for:
  - action
  - justification
- id: owner
  call: '0xc5344bfa4464118f7522b6dd97ee992466f68fe9'
  fn: owner()(address)
  args: []
  is: '0x3DFC9dc8C6affD4B1d4C7c33F81822b64Ca51de2'
  says: owner reads this address
  for:
  - action
  - what
- id: hasrole
  call: '0xc5344bfa4464118f7522b6dd97ee992466f68fe9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e5f524f4c4500000000000000000000000000000000000000000000'
  - '0x3DFC9dc8C6affD4B1d4C7c33F81822b64Ca51de2'
  is: 'true'
  says: the owner holds the admin role
  for:
  - action
- id: ocode
  code: '0x3dfc9dc8c6affd4b1d4c7c33f81822b64ca51de2'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: onon
  nonce: '0x3dfc9dc8c6affd4b1d4c7c33f81822b64ca51de2'
  is: 10
  says: the owner account nonce reads 10
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xc5344bfa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The owner account is the signer and must be replaced before it takes real
    code; the admin role replaces it.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (l.105) calls verifySign, which requires owner == ecrecover (l.171-172); transferOwnership is ADMIN_ROLE-guarded and the owner holds the role; owner has no code, nonce 10."
  claims: "504332916860603fd64ac05e055c8fd97e40854d5a1004e00bf93be3379c787e"
related: []
---

## What happens

mint requires a signature that recovers to owner. The owner account has no code and its nonce reads 10. An owner account with real code no longer recovers.

## Evidence

- [mint](https://etherscan.io/address/0xc5344bfa4464118f7522b6dd97ee992466f68fe9#code) calls verifySign, which compares owner with ecrecover.

## Reviewer notes

### Mechanism

mintfn calls verifySign; cmp compares owner with the recovered address from rec; setter replaces owner, guarded by guard; owner read by owner holds the role (hasrole), has no code (ocode), nonce onon.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

---
id: nftpastel1155-01ff4d92-rotate-signer-before-migrating
format: 2
title: Mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting stops accepting the owner's signature once its account takes real code; the owner can replace
  itself first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01ff4d922966f4faaa5701307e28bbb4f5cb36a7'
  name: NFTPASTEL1155
  code: verified
  code_url: https://etherscan.io/address/0x01ff4d922966f4faaa5701307e28bbb4f5cb36a7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4c80846fdb2721573e980a91aa5ae7018f28525e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to a new owner before the current owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x01ff4d922966f4faaa5701307e28bbb4f5cb36a7'
  file: contracts/NFTPASTEL1155.sol
  line: 12
  has: contract NFTPASTEL1155 is
  says: the contract's declared name
  for:
  - name
- id: ecdsa
  source: '0x01ff4d922966f4faaa5701307e28bbb4f5cb36a7'
  file: contracts/NFTPASTEL1155.sol
  lines:
  - 144
  - 146
  has: owner ==
  says: the stored owner is compared with an ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: nonce-guard
  source: '0x01ff4d922966f4faaa5701307e28bbb4f5cb36a7'
  file: contracts/NFTPASTEL1155.sol
  line: 98
  has: require(!usedNonce[sign.nonce]
  says: mint requires an unused nonce
  for:
  - what
- id: rotate
  source: '0x01ff4d922966f4faaa5701307e28bbb4f5cb36a7'
  file: contracts/NFTPASTEL1155.sol
  lines:
  - 68
  - 70
  has: onlyRole("ADMIN_ROLE")
  says: transferOwnership requires the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x01ff4d922966f4faaa5701307e28bbb4f5cb36a7'
  fn: owner()(address)
  args: []
  is: '0x4c80846fdb2721573e980a91aa5ae7018f28525e'
  says: the stored owner
  for:
  - action
- id: hasrole
  call: '0x01ff4d922966f4faaa5701307e28bbb4f5cb36a7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e5f524f4c4500000000000000000000000000000000000000000000'
  - '0x4c80846fdb2721573e980a91aa5ae7018f28525e'
  is: true
  says: the owner holds the admin role
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x4c80846fdb2721573e980a91aa5ae7018f28525e'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: ownernonce
  nonce: '0x4c80846fdb2721573e980a91aa5ae7018f28525e'
  min: 1
  says: the owner account has sent transactions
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
- who: r-0x01ff4d92, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Minting stops accepting the owner''s signature once its account takes real
    code; the owner can replace itself first.; the refuter was agree with no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySign (NFTPASTEL1155.sol:144-146) requires owner == ecrecover; transferOwnership (68-70) is ADMIN_ROLE-only and the owner holds it (hasRole true); owner has no code."
  claims: "8c19a74d1e9c32b74162b0b23a50b3afde0f2d6af6655bbe8995f6a736185687"
related: []
---

## What happens

Minting needs a signature that ecrecover returns as the stored owner, plus an unused nonce. An owner account with real code stops matching. The owner has no code and has sent transactions. The owner holds the admin role that guards transferOwnership.

## Evidence

- [verifySign](https://etherscan.io/address/0x01ff4d922966f4faaa5701307e28bbb4f5cb36a7#code) compares the stored owner with the ecrecover result.
- [transferOwnership](https://etherscan.io/address/0x01ff4d922966f4faaa5701307e28bbb4f5cb36a7#code) is guarded by the admin role.

## Reviewer notes

### Mechanism

ecdsa shows the signed check compares the stored owner with the ecrecover result; nonce-guard shows mint needs an unused nonce; rotate shows transferOwnership requires the admin role; hasrole and owner show the current owner holds that role; ownercode and ownernonce show the owner account has no code and has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ecdsa: the comparison has no ERC-1271 branch in the lines it cites.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

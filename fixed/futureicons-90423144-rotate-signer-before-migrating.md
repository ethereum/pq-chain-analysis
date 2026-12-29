---
id: futureicons-90423144-rotate-signer-before-migrating
format: 2
title: FutureIcons mint signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting works until the mint signer's account takes real code; the role's admin can grant the role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9042314460be7690db3ad9c7c6f7d189d907a7c5'
  name: FutureIcons
  label: 'FutureIcons: FTRICN Token'
  code: verified
  code_url: https://etherscan.io/address/0xc03cd41097786aa26797720786a77d42d9547ee4#code
  proxy_of: '0xc03cd41097786aa26797720786a77d42d9547ee4'
  copies: 2
  family: e12338c6f4449dcee4c1c37eeccd4360
  upgradeable: 'yes'
value:
  usd: 3694
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the mint signer role to a new key and revoke the old one before the signer's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc03cd41097786aa26797720786a77d42d9547ee4'
  file: contracts/FutureIcons.sol
  line: 90
  has: if (!hasRole(MINT_SIGNER_ROLE, digest.recover(signature))) revert InvalidMintSigner();
  says: the recovered address must hold the mint signer role
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xc03cd41097786aa26797720786a77d42d9547ee4'
  file: contracts/FutureIcons.sol
  lines:
  - 232
  - 236
  has: onlySigned(signature)
  says: mint requires the signature
  for:
  - what
- id: rotate
  source: '0xc03cd41097786aa26797720786a77d42d9547ee4'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin grants the role
  for:
  - action
  - justification
- id: roleadmin
  call: '0x9042314460be7690db3ad9c7c6f7d189d907a7c5'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xa935ad49455f7e8f11eb0a0d7865a0ce5ae2dcc1e65d3e41227a702e4e398a0c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the mint signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
- id: paused
  call: '0x9042314460be7690db3ad9c7c6f7d189d907a7c5'
  fn: paused()(bool)
  is: 'false'
  says: the sale is not paused
  for:
  - what
- id: signer
  call: '0x9042314460be7690db3ad9c7c6f7d189d907a7c5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa935ad49455f7e8f11eb0a0d7865a0ce5ae2dcc1e65d3e41227a702e4e398a0c'
  - '0x272a37742a69191b0aed2a0c31129ea5cb8fe84a'
  is: 'true'
  says: the recovered key holds the mint signer role
  for:
  - what
- id: signercode
  code: '0x272a37742a69191b0aed2a0c31129ea5cb8fe84a'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: admin-grant-log
  logs: '0x9042314460be7690db3ad9c7c6f7d189d907a7c5'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 17380000
  to: 17381000
  count: 1
  has: 9c05068a221c7e2d8aa11976a317d0383e5bc6da
  says: at deployment, DEFAULT_ADMIN_ROLE was granted to Safe 0x9c05068a
  for:
  - action
  - justification
- id: admin-has
  call: '0x9042314460be7690db3ad9c7c6f7d189d907a7c5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9c05068a221c7e2d8aa11976a317d0383e5bc6da'
  is: 'true'
  says: that Safe still holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
- id: admin-threshold
  call: '0x9c05068a221c7e2d8aa11976a317d0383e5bc6da'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 of its owners to act
  for:
  - action
  - justification
- id: admin-nonce
  call: '0x9c05068a221c7e2d8aa11976a317d0383e5bc6da'
  fn: nonce()(uint256)
  is: 2
  says: the Safe is live, having executed transactions
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-90423144, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FutureIcons proxy (implementation 0xc03cd410, verified): both mint functions need a signature
    from a holder of the mint signer role (no ERC-1271); DEFAULT_ADMIN_ROLE, granted at deployment (block 17,380,080)
    to Safe 0x9c05068a (2 of 4 owners) and still held, can grant the role to a new key. Re-rated from LOW to INFORMATIONAL
    PQ-17. Not paused, collection 1 has 48 of 120 minted; the signer has no code. Stays a candidate (the admin question
    is answered here, not yet on the card).'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every card claim is backed by a check that passed at the block: mint is gated by an ECDSA-recovered signer that must hold a replaceable AccessControl role, the sale is live and the signer has no code. That fits PQ-17 as an INFORMATIONAL migration notice; the open question about who holds the admin role correctly keeps the card a candidate."
  claims: "b33ca8b943928b84dfa1511f679ad1194b9902c05cd017d5ca1658449b4ce638"
related: []
---

## What happens

FutureIcons sells NFTs; each mint needs an ECDSA signature by a holder of the mint signer role over the buyer's address. The sale is not paused. If the signer's account takes real code, its signatures stop counting and minting stops; an EIP-7702 delegation keeps working.

## Evidence

- [onlySigned](https://etherscan.io/address/0xc03cd41097786aa26797720786a77d42d9547ee4#code) requires the recovered address to hold the mint signer role.

## Reviewer notes

### Mechanism

mint and mintWithIcons carry the onlySigned modifier (FutureIcons.sol lines 81-92): an EIP-712 digest over msg.sender is recovered with OpenZeppelin ECDSA (ecrecover, all gas) and the result must hold MINT_SIGNER_ROLE. The role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0), which can grantRole/revokeRole. Recovered signer 0x272a3774... holds the role at the block, has no code and nonce 0. Collection 1 exists with 48 of 120 minted.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: onlySigned has none (lines 81-92).
- Ruled out: a fixed gas amount: ECDSAUpgradeable calls ecrecover with all gas (line 139).
- Ruled out: a direct mint without a signature: both mint functions carry onlySigned.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: resolved the open question. DEFAULT_ADMIN_ROLE is held by Safe 0x9c05068a
  (2-of-4, granted at deployment, still held, nonce 2 so live). Holds.

---
id: erc721bluebitsv2-47fc6f31-rotate-signer-before-migrating
format: 2
title: Mint voucher signer holding the minter role must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Vouchers are checked with ECDSA against a minter-role holder, whose key must be replaced before real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  name: ERC721BlueBitsV2
  code: verified
  code_url: https://etherscan.io/address/0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the minter role to a new key and revoke it from the old one before the old key's account takes real
  code.
evidence_level: source
checks:
- id: name
  source: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  file: contracts/ERC721BlueBitsV2.sol
  line: 15
  has: contract ERC721BlueBitsV2 is ERC721Enumerable
  says: the contract is named ERC721BlueBitsV2
  for:
  - name
- id: fn
  source: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  file: contracts/ERC721BlueBitsV2.sol
  lines:
  - 42
  - 47
  has: function safeMint(
  says: the mint function is safeMint
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  file: contracts/ERC721BlueBitsV2.sol
  line: 62
  has: address signer = signedHash.recover(signature);
  says: the signer is recovered from the signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  file: contracts/ERC721BlueBitsV2.sol
  line: 64
  has: require( hasRole(MINTER_ROLE, signer), "!ec" );
  says: the recovered signer must hold the minter role
  for:
  - evidence-1
  - justification
  - what
- id: granted
  logs: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 20364559
  to: 20364559
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x00000000000000000000000022ee6e89ff73dc2543803a28010515de36701ef3'
  count: 1
  says: the minter role was granted to this account in the block the contract was created
  for:
  - what
- id: holds
  call: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x22ee6e89ff73dc2543803a28010515de36701ef3'
  is: true
  says: that account holds the minter role at the block
  for:
  - action
  - what
- id: code
  code: '0x22ee6e89ff73dc2543803a28010515de36701ef3'
  is: empty
  says: that account has no code
  for:
  - what
- id: nonce
  nonce: '0x22ee6e89ff73dc2543803a28010515de36701ef3'
  is: 15
  says: that account has sent 15 transactions
  for:
  - what
- id: admin
  call: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the administering role of the minter role is the zero role
  for:
  - action
  - what
- id: adminholds
  call: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x22ee6e89ff73dc2543803a28010515de36701ef3'
  is: true
  says: that account holds the zero role
  for:
  - action
  - what
- id: supply
  call: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply reads 0
  for:
  - what
- id: grant
  source: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is guarded by the role's administering role
  for:
  - action
- id: revoke
  source: '0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revokeRole is guarded by the role's administering role
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x47fc6f31, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Vouchers are checked with ECDSA against a minter-role holder, whose key
    must be replaced before real code.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safeMint recovers the signer (ERC721BlueBitsV2.sol:62) and requires hasRole(MINTER_ROLE) (:64); hasRole, code, nonce 15, admin role and supply 0 were read at the block."
  claims: "87c45961783fb6b73c996cfb03b5278e4f9d1800721f968c60f422eaca76c264"
related: []
---

## What happens

A mint call recovers its voucher's signer with ECDSA and requires that signer to hold the minter role. The account granted that role at creation still holds it, has no code and has sent 15 transactions. That account also administers the minter role; total supply reads 0.

## Evidence

- [safeMint](https://etherscan.io/address/0x47fc6f3130064b106ee3ddf1bf28d92e72ec7d24#code) recovers the signer with ECDSA, then requires the minter role.

## Reviewer notes

### Mechanism

ecdsa and role show the signer recovered by ECDSA and then checked with hasRole; granted, holds, code and nonce read the account granted the role at creation; admin and adminholds read who administers the role; grant and revoke show the guards of grantRole and revokeRole.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fn, ecdsa and role show the recovery and the role check in the mint function; supply reads 0. Other holders of the role, granted later, were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

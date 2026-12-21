---
id: phoenixblockchaint3-8811508d-rotate-signer-before-migrating
format: 2
title: Operator keys must be rotated before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a role holder moves to real code; grantRole/revokeRole are gated to the role admin.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8811508d1d826649e0a55623b1cbddb5c1138027'
  name: PhoenixBlockchainT3
  code: verified
  code_url: https://etherscan.io/address/0x0782631926473c79a8b4e7386a21c12775eecc7c#code
  proxy_of: '0x0782631926473c79a8b4e7386a21c12775eecc7c'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc8515ae1ddaaddb309dd47c9a535f5f503364f36'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x0782631926473c79a8b4e7386a21c12775eecc7c'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  line: 23
  has: contract PhoenixBlockchainT3 is
  says: the contract declaration
  for:
  - name
- id: impl
  storage: '0x8811508d1d826649e0a55623b1cbddb5c1138027'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000782631926473c79a8b4e7386a21c12775eecc7c'
  says: the implementation slot holds this address
  for:
  - proxy_of
- id: fn
  source: '0x0782631926473c79a8b4e7386a21c12775eecc7c'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  line: 313
  has: function batchMintOrUnlock(
  says: the signed function header
  for:
  - what
- id: calls
  source: '0x0782631926473c79a8b4e7386a21c12775eecc7c'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  line: 341
  has: require(_verifySignature(message, signature), "Invalid signature");
  says: batchMintOrUnlock requires _verifySignature to pass
  for:
  - what
- id: recover
  source: '0x0782631926473c79a8b4e7386a21c12775eecc7c'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  lines:
  - 416
  - 417
  has: address signer = ECDSA.recover(digest, signature);
  says: the signer is recovered with ECDSA and tested with hasRole
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x0782631926473c79a8b4e7386a21c12775eecc7c'
  file: project/contracts/PaniniNfts/PaniniNFTs.sol
  line: 40
  has: bytes32 public constant PANINI_NFT_OPERATOR
  says: the operator role id
  for:
  - justification
  - what
- id: grant
  source: '0x0782631926473c79a8b4e7386a21c12775eecc7c'
  file: project/contracts/PaniniNfts/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: grantRole is limited to the role's admin
  for:
  - justification
- id: revoke
  source: '0x0782631926473c79a8b4e7386a21c12775eecc7c'
  file: project/contracts/PaniniNfts/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: revokeRole is limited to the role's admin
  for:
  - justification
- id: role-admin
  call: '0x8811508d1d826649e0a55623b1cbddb5c1138027'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role's admin is the default admin role
  for:
  - justification
- id: admin-has
  call: '0x8811508d1d826649e0a55623b1cbddb5c1138027'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x744740265551d25bfe6bd7db83bc7cc0e00909ea'
  is: true
  says: the owner account holds the default admin role
  for:
  - notes
- id: admin-code
  code: '0x744740265551d25bfe6bd7db83bc7cc0e00909ea'
  is: contract
  says: the default-admin account has code
  for:
  - notes
- id: granted
  logs: '0x8811508d1d826649e0a55623b1cbddb5c1138027'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23747198
  to: 23747198
  topics:
  - '0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197'
  has: 7fa859b1e10782ae660154f9e6b62df8e2561476
  says: RoleGranted for the operator role names this account
  for:
  - evidence-2
  - what
- id: has
  call: '0x8811508d1d826649e0a55623b1cbddb5c1138027'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197'
  - '0x7fa859b1e10782ae660154f9e6b62df8e2561476'
  is: true
  says: the account holds the operator role at the block
  for:
  - what
- id: code
  code: '0x7fa859b1e10782ae660154f9e6b62df8e2561476'
  is: empty
  says: the account has no code
  for:
  - what
- id: nonce
  nonce: '0x7fa859b1e10782ae660154f9e6b62df8e2561476'
  is: 116
  says: the account has sent 116 transactions
  for:
  - what
- id: paused
  call: '0x8811508d1d826649e0a55623b1cbddb5c1138027'
  fn: paused()(bool)
  is: false
  says: paused reads false
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x8811508d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until a role holder moves to real code; grantRole/revokeRole are gated
    to the role admin. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: batchMintOrUnlock requires _verifySignature (PaniniNFTs.sol:341), which ECDSA-recovers and tests hasRole(PANINI_NFT_OPERATOR) (416-417); role holder has no code; grant/revoke gated to role admin."
  claims: "e82c0bac401be3dfdff15ce56587e4cc82aee4da783ec9ee8e3034ebc1ba4993"
related: []
---

## What happens

batchMintOrUnlock accepts a request when ECDSA recovers an account holding the PANINI_NFT_OPERATOR role. An account holding the role that takes real code no longer recovers under EIP-8151. An account holding the role is read with no code and 116 sent transactions.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x0782631926473c79a8b4e7386a21c12775eecc7c#code) recovers the signer with ECDSA and checks the operator role.
- [Role grant log](https://etherscan.io/tx/0x23d7f77e8a261427f2f7675b76ea01ba9193dfe4a6623f98e3487a91d17041d3) gave the role to the account read.

## Reviewer notes

### Mechanism

fn shows batchMintOrUnlock; recover shows the ECDSA recovery compared through hasRole with the role in role. grant and revoke show the setters are gated to the role admin; role-admin reads that admin as the default admin role, held (admin-has) by an account with code (admin-code). granted and has read one role holder at the block; code and nonce read that account. paused reads false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the recovery lines show none, but only the lines recover cites were read.

### Questions

- The default-admin account that holds the role admin has code; how it reaches grantRole or revokeRole was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

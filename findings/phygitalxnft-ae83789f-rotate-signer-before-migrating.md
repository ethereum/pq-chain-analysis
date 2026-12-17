---
id: phygitalxnft-ae83789f-rotate-signer-before-migrating
format: 2
title: Order signers must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: buyItem asks ECDSA signatures of accounts holding two roles; grantRole and revokeRole can replace
  a holder.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae83789f4c93300bf4ee59e73f8aef47c620c0ca'
  name: PhygitalXNFT
  code: verified
  code_url: https://etherscan.io/address/0x06e0c0181a03b3d020070e822f052b1e255f1779#code
  proxy_of: '0x06e0c0181a03b3d020070e822f052b1e255f1779'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a role holder with grantRole and revokeRole before moving its account to real code.
evidence_level: source
checks:
- id: buy
  source: '0x06e0c0181a03b3d020070e822f052b1e255f1779'
  file: contracts/Base721Upgradeable.sol
  line: 64
  has: function buyItem(
  says: buyItem is the order entry
  for:
  - evidence-1
  - justification
  - what
- id: op-line
  source: '0x06e0c0181a03b3d020070e822f052b1e255f1779'
  file: contracts/Base721Upgradeable.sol
  line: 85
  has: _verify(OPERATOR_ROLE, operatorHash, item_.operatorSignature);
  says: the order's operator signature is verified for the operator role
  for:
  - evidence-1
  - what
- id: sg-line
  source: '0x06e0c0181a03b3d020070e822f052b1e255f1779'
  file: contracts/Base721Upgradeable.sol
  line: 86
  has: _verify(SIGNER_ROLE, systemHash, item_.systemSignature);
  says: the order's system signature is verified for the signer role
  for:
  - evidence-1
  - what
- id: rec
  source: '0x06e0c0181a03b3d020070e822f052b1e255f1779'
  file: contracts/Base721Upgradeable.sol
  line: 93
  has: ECDSAUpgradeable.tryRecover(digest, signature_.v, signature_.r, signature_.s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x06e0c0181a03b3d020070e822f052b1e255f1779'
  file: contracts/Base721Upgradeable.sol
  line: 95
  has: '!hasRole(role_, recoveredAddress)'
  says: the recovered address must hold the role
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x06e0c0181a03b3d020070e822f052b1e255f1779'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is guarded by the role's admin role
  for:
  - action
  - justification
- id: revoke
  source: '0x06e0c0181a03b3d020070e822f052b1e255f1779'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revokeRole is guarded by the role's admin role
  for:
  - action
  - justification
- id: name
  source: '0x06e0c0181a03b3d020070e822f052b1e255f1779'
  file: contracts/Base721Upgradeable.sol
  line: 22
  has: contract PhygitalXNFT is
  says: the implementation's contract name
  for:
  - name
- id: impl
  storage: '0xae83789f4c93300bf4ee59e73f8aef47c620c0ca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000006e0c0181a03b3d020070e822f052b1e255f1779'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: sgn
  call: '0xae83789f4c93300bf4ee59e73f8aef47c620c0ca'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: the signer role has one member
  for:
  - what
- id: sgm
  call: '0xae83789f4c93300bf4ee59e73f8aef47c620c0ca'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is:
  - '0x540c08d613e28e61e8357250fa9ff467d982f238'
  says: the member of the signer role
  for:
  - what
- id: opn
  call: '0xae83789f4c93300bf4ee59e73f8aef47c620c0ca'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: 2
  says: the operator role has two members
  for:
  - what
- id: opm
  call: '0xae83789f4c93300bf4ee59e73f8aef47c620c0ca'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is:
  - '0xaa91381c890309804a3edc810dfb4de1ec38a540'
  - '0x905601c797971806bcc7556fa78b59d631d6b19b'
  says: the members of the operator role
  for:
  - what
- id: sgh
  call: '0xae83789f4c93300bf4ee59e73f8aef47c620c0ca'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x540c08d613e28e61e8357250fa9ff467d982f238'
  is: true
  says: the signer account holds the signer role
  for:
  - notes
- id: sgc
  code: '0x540c08d613e28e61e8357250fa9ff467d982f238'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: sgx
  nonce: '0x540c08d613e28e61e8357250fa9ff467d982f238'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: oph0
  call: '0xae83789f4c93300bf4ee59e73f8aef47c620c0ca'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xaa91381c890309804a3edc810dfb4de1ec38a540'
  is: true
  says: this account holds the operator role
  for:
  - notes
- id: opc0
  code: '0xaa91381c890309804a3edc810dfb4de1ec38a540'
  is: empty
  says: this operator account has no code
  for:
  - what
- id: oph1
  call: '0xae83789f4c93300bf4ee59e73f8aef47c620c0ca'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x905601c797971806bcc7556fa78b59d631d6b19b'
  is: true
  says: this account holds the operator role
  for:
  - notes
- id: opc1
  code: '0x905601c797971806bcc7556fa78b59d631d6b19b'
  is: empty
  says: this operator account has no code
  for:
  - what
- id: opx0
  nonce: '0xaa91381c890309804a3edc810dfb4de1ec38a540'
  is: 59
  says: this operator account has sent 59 transactions
  for:
  - notes
- id: opx1
  nonce: '0x905601c797971806bcc7556fa78b59d631d6b19b'
  is: 19
  says: this operator account has sent 19 transactions
  for:
  - notes
- id: supply
  call: '0xae83789f4c93300bf4ee59e73f8aef47c620c0ca'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xae83789f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: buyItem asks ECDSA signatures of accounts holding two roles; grantRole and
    revokeRole can replace a holder. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyItem lines 85-86 verify operator and signer role signatures; _verify lines 93-95 recover with ECDSA and require hasRole; member counts, no code and nonces read."
  claims: "d742a930998813a0bb125c1e216462decab9cd9e79b00429715d7326031a7b6a"
related: []
---

## What happens

buyItem needs an operator-role signature and a signer-role signature, each recovered with ECDSA. The signer role has one member and the operator role two; none has code, and the signer has sent no transaction. Total supply reads 0.

## Evidence

- [buyItem](https://etherscan.io/address/0x06e0c0181a03b3d020070e822f052b1e255f1779#code) verifies both signatures, then _verify recovers each with ECDSA and requires the role.

## Reviewer notes

### Mechanism

buy, op-line, sg-line: buyItem verifies an operator-role and a signer-role signature. rec, cmp: each is recovered with ECDSA and the recovered address must hold the role. sgm, opm, sgn, opn: the members read through the proxy. sgc, sgx, opc0, opc1, opx0, opx1: code and nonce of each member. grant, revoke: role changes are guarded by the role's admin role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: rec and cmp show no call to a signer with code on this path (whole-function reading of _verify is lines 89-96 in the source).

### Questions

- The item's deadline, nonce and price are caller inputs, so whether a given order can pass is not read here.
- The permit function of this contract also recovers a signature; it is not judged here.
- Who holds the role admin and whether it can act is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

---
id: sbii721-f3c82a13-rotate-signer-before-migrating
format: 2
title: Signed mint trusts an account holding the minter role
status: candidate
severity: INFORMATIONAL
justification: 'A notice: the signed mint recovers the role holder with ECDSA, and the admin role can replace the
  holder.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3c82a13ed736324a6837775360622b7fcc970a5'
  name: SBII721
  code: verified
  code_url: https://etherscan.io/address/0x533e69f36c09bf64840c38b7453593584bd1fb48#code
  proxy_of: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new account and revoke it from the old one before the old account moves to real
  code.
evidence_level: source
checks:
- id: code-clone
  code: '0xf3c82a13ed736324a6837775360622b7fcc970a5'
  is: contract
  bytes: 45
  says: the address is a deployed 45-byte contract
  for:
  - notes
- id: clone-impl
  bytecode: '0xf3c82a13ed736324a6837775360622b7fcc970a5'
  has: 533e69f36c09bf64840c38b7453593584bd1fb48
  says: the code carries the implementation address as a constant
  for:
  - notes
- id: impl-name
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: contract SBII721 is
  says: the implementation's verified source declares contract SBII721
  line: 3238
  for:
  - name
- id: mint-hdr
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: function mint(
  says: a mint function with a signature argument starts here
  line: 3536
  for:
  - what
- id: mint-verify
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: require(_verifySig(data, signature));
  says: the signed mint requires _verifySig to return true
  line: 3559
  for:
  - evidence-1
  - what
- id: verify-hdr
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: function _verifySig(bytes32 data, bytes memory signature)
  says: _verifySig header
  line: 3615
  for:
  - what
- id: verify-body
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: hasRole(MINTER_ROLE, ECDSA.recover(_toSignedHash(data), signature));
  says: _verifySig returns whether the recovered address holds MINTER_ROLE
  line: 3621
  for:
  - evidence-1
  - justification
  - what
- id: lazy-guard
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: require(config.allowLazySell, "na");
  says: the signed mint requires config.allowLazySell
  line: 3556
  for:
  - what
- id: priv-guard
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: require(config.allowPrivilege, "na");
  says: the signed mint requires config.allowPrivilege
  line: 3557
  for:
  - notes
- id: conf-struct
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: bool allowLazySell;
  says: allowLazySell is the seventh field of the config struct
  lines:
  - 3267
  - 3275
  for:
  - what
- id: config-read
  call: '0xf3c82a13ed736324a6837775360622b7fcc970a5'
  fn: config()(bool,bool,bool,bool,bool,bool,bool,uint64)
  is:
  - 'true'
  - 'true'
  - 'true'
  - 'true'
  - 'false'
  - 'false'
  - 'false'
  - '0'
  says: the config struct reads true for its first four fields, false for the next three and 0 for maxSupply
  for:
  - what
- id: update-conf
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: updateConfig is restricted to the default admin role and writes config.allowLazySell
  lines:
  - 3833
  - 3846
  for:
  - what
- id: update-hdr
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: function updateConfig(
  says: updateConfig header
  line: 3833
  for:
  - what
- id: conf-guard
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: require(config.allowConfUpdate);
  says: updateConfig requires config.allowConfUpdate
  line: 3841
  for:
  - what
- id: minter-count
  call: '0xf3c82a13ed736324a6837775360622b7fcc970a5'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 1
  says: the minter role has 1 member in the enumerable set
  for:
  - notes
- id: minter-member
  call: '0xf3c82a13ed736324a6837775360622b7fcc970a5'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0'
  is: '0x42A483DDA21e2D14712c4ff1B069266513f9be66'
  says: the first member of the minter role is this account
  for:
  - what
- id: minter-has
  call: '0xf3c82a13ed736324a6837775360622b7fcc970a5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x42A483DDA21e2D14712c4ff1B069266513f9be66'
  is: true
  says: this account holds the minter role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: minter-role
  call: '0xf3c82a13ed736324a6837775360622b7fcc970a5'
  fn: MINTER_ROLE()(bytes32)
  is: '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: the minter role id
  for:
  - what
- id: minter-code
  code: '0x42a483dda21e2d14712c4ff1b069266513f9be66'
  is: empty
  says: this account has no code
  for:
  - what
- id: minter-nonce
  nonce: '0x42a483dda21e2d14712c4ff1b069266513f9be66'
  is: 163
  says: this account has sent 163 transactions
  for:
  - what
- id: admin-has
  call: '0xf3c82a13ed736324a6837775360622b7fcc970a5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x42A483DDA21e2D14712c4ff1B069266513f9be66'
  is: true
  says: this account holds the default admin role
  for:
  - action
  - justification
  - what
- id: minter-admin
  call: '0xf3c82a13ed736324a6837775360622b7fcc970a5'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of the minter role is the default admin role
  for:
  - action
  - justification
- id: grant-hdr
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole is restricted to the role's admin role
  line: 2392
  for:
  - action
  - justification
- id: revoke-hdr
  source: '0x533e69f36c09bf64840c38b7453593584bd1fb48'
  file: SBII721.sol
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: revokeRole is restricted to the role's admin role
  line: 2405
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
- who: r-0xf3c82a13, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A notice: the signed mint recovers the role holder with ECDSA, and the admin
    role can replace the holder. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mint-verify/verify-body (recovered address must hold MINTER_ROLE), minter-member/has/code/nonce (holder, no code, 163 txs), config-read + conf-struct (seventh field allowLazySell false; source struct order confirmed), update-conf (admin-only, writes it), grant/revoke headers (role admin). Guards read and stated; remaining inputs left as a stated open question of a candidate."
  claims: "2fb5e1c4039df9ef0bb63267e4b00a8ad3d7246f5bf91e5c693f8870015354de"
related: []
---

## What happens

The signed mint passes when the recovered address holds the minter role. An account read as holding that role has no code and has sent transactions. The signed mint requires allowLazySell, which reads false; updateConfig, restricted to the default admin role, writes it.

## Evidence

- [the signed mint](https://etherscan.io/address/0x533e69f36c09bf64840c38b7453593584bd1fb48#code) requires the recovered address to hold the minter role.

## Reviewer notes

### Mechanism

mint-verify requires _verifySig, whose body (verify-body) checks that the address recovered from the signature holds the minter role. lazy-guard and priv-guard are read in the same function; config-read shows their values. grant-hdr and revoke-hdr show who may change the role's holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: verify-body is the whole body of _verifySig as read; it shows an ECDSA recovery compared through hasRole.

### Questions

- The signed mint also takes a caller-supplied nonce and requires the wallet argument to match the caller when it is not zero; those inputs are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

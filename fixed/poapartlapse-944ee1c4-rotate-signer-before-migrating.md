---
id: poapartlapse-944ee1c4-rotate-signer-before-migrating
format: 2
title: Mint signatures are checked against accounts holding the signer role
status: candidate
severity: INFORMATIONAL
justification: Mint recovers an address by ECDSA and requires the signer role; a role holder's account has no code
  today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x944ee1c438667e71a08f58773e94f6ae0457ef60'
  name: POAPArtLapse
  code: verified
  code_url: https://etherscan.io/address/0x56264acb8a7d33b4f2f7bb07f823711d9d9b39c7#code
  proxy_of: '0x56264acb8a7d33b4f2f7bb07f823711d9d9b39c7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf9b20f51106fdbf0bd70f067077465286fb3835b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x56264acb8a7d33b4f2f7bb07f823711d9d9b39c7'
  file: contracts/POAPArtLapse.sol
  line: 16
  has: contract POAPArtLapse is Initializable,
  says: the implementation's contract declaration line
  for:
  - name
- id: impl-slot
  storage: '0x944ee1c438667e71a08f58773e94f6ae0457ef60'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000056264acb8a7d33b4f2f7bb07f823711d9d9b39c7'
  says: the proxy's implementation slot holds the implementation address
  for:
  - proxy_of
- id: admin-slot
  storage: '0x944ee1c438667e71a08f58773e94f6ae0457ef60'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000f9b20f51106fdbf0bd70f067077465286fb3835b'
  says: the proxy's admin slot holds the admin address
  for:
  - admin
  - upgradeable
- id: upgrade-hdr
  source: '0x944ee1c438667e71a08f58773e94f6ae0457ef60'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy has an admin-guarded upgradeTo
  for:
  - upgradeable
- id: mint-fn
  source: '0x56264acb8a7d33b4f2f7bb07f823711d9d9b39c7'
  file: contracts/POAPArtLapse.sol
  lines:
  - 85
  - 114
  has: address signer = _signerLapse(canvasId, mintId, expire, metadataUrl, signature);
  says: the whole mint function takes its signer from the signer check
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x56264acb8a7d33b4f2f7bb07f823711d9d9b39c7'
  file: contracts/POAPArtLapse.sol
  lines:
  - 117
  - 126
  has: return ECDSAUpgradeable.recover(digest, signature);
  says: the whole signer check returns the address the ECDSA library recovers
  for:
  - evidence-1
  - justification
  - what
- id: role-line
  source: '0x56264acb8a7d33b4f2f7bb07f823711d9d9b39c7'
  file: contracts/POAPArtLapse.sol
  line: 100
  has: require(hasRole(SIGNER_ROLE, signer), "only signer");
  says: mint requires the recovered address to hold the signer role
  for:
  - evidence-1
  - justification
  - what
- id: pause-guard
  source: '0x56264acb8a7d33b4f2f7bb07f823711d9d9b39c7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC721/extensions/ERC721PausableUpgradeable.sol'
  line: 38
  has: 'require(!paused(), "ERC721Pausable: token transfer while paused");'
  says: the transfer hook reverts while paused
  for:
  - notes
- id: paused
  call: '0x944ee1c438667e71a08f58773e94f6ae0457ef60'
  fn: paused()(bool)
  is: false
  says: the pause flag reads false at the block
  for:
  - what
- id: grant-log
  logs: '0x944ee1c438667e71a08f58773e94f6ae0457ef60'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 15705469
  to: 15705469
  has: 000000000000000000000000fff7fe4a5f8afbb07b736cf3b4adf05ac9ae61be
  says: a RoleGranted log for the signer role names the account 0xfff7fe4a5f8afbb07b736cf3b4adf05ac9ae61be
  for:
  - what
- id: has-role
  call: '0x944ee1c438667e71a08f58773e94f6ae0457ef60'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xfff7fe4a5f8afbb07b736cf3b4adf05ac9ae61be'
  is: true
  says: the account holds the signer role at the block
  for:
  - what
- id: holder-code
  code: '0xfff7fe4a5f8afbb07b736cf3b4adf05ac9ae61be'
  is: empty
  says: that account has no code at the block
  for:
  - justification
  - what
- id: holder-nonce
  nonce: '0xfff7fe4a5f8afbb07b736cf3b4adf05ac9ae61be'
  is: 0
  says: that account has sent no transaction at the block
  for:
  - what
- id: grant-line
  source: '0x56264acb8a7d33b4f2f7bb07f823711d9d9b39c7'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is guarded by the role's admin role
  for:
  - what
- id: role-admin
  call: '0x944ee1c438667e71a08f58773e94f6ae0457ef60'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin role reads the zero role id
  for:
  - what
- id: admin-const
  source: '0x56264acb8a7d33b4f2f7bb07f823711d9d9b39c7'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 63
  has: bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;
  says: the zero role id is the default admin role
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x944ee1c4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-2/title: ''accounts''/''an account holding the role'' rest on one RoleGranted log in one block;
    the card does not list all holders (limit, not a refutation)'
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Mint recovers an address by ECDSA and requires the signer role; a role holder''s
    account has no code today. (candidate); the refuter was agree, with these remarks the reader accepted as wording
    or stated limits: what-2/title: ''accounts''/''an account holding the role'' rest on one RoleGranted log in
    one block; the card does not list all holders (limit, not a refutation).'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (POAPArtLapse.sol:85-114) takes ECDSA-recovered signer and requires SIGNER_ROLE (line 100); holder has no code, nonce 0; paused reads false; no ERC-1271 path in source."
  claims: "73d1d9108ba4ce098180629b42c81429067efdc7cd8ccc014486a4514e731f35"
related: []
---

## What happens

Mint recovers a signature's signer with ECDSA and requires that account to hold the signer role. An account holding the role reads no code and no sent transactions; granting the role needs the role's admin role. The pause flag reads false.

## Evidence

- [mint](https://etherscan.io/address/0x56264acb8a7d33b4f2f7bb07f823711d9d9b39c7#code) calls the signer check and then requires the signer role.

## Reviewer notes

### Mechanism

mint-fn shows the whole mint body; recover shows the signer check, which calls the ECDSA library; role-line requires the signer role for the recovered address. pause-guard shows the transfer hook that mint's token creation reaches reverts while paused; paused reads false. grant-line shows grantRole is guarded by the role's admin role; role-admin reads that admin role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: has-role shows the account granted in grant-log still holds the role at the block; holder-code and holder-nonce read it.

### Questions

- mint's expire time and mint id are caller inputs and were not read, so whether a particular signature can mint was not read.
- Which account holds the role admin was not read, so who can grant the signer role was not read.
- Other signer-role holders were not listed; only the account in grant-log was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

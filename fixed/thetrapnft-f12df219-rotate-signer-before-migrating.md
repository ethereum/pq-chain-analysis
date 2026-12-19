---
id: thetrapnft-f12df219-rotate-signer-before-migrating
format: 2
title: Minter signing account must be rotated before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Signatures of a minter-role account stop counting once it has real code; the role can be given to
  another account first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf12df219a21c265010e6a4a280d4d89e8b3b8e73'
  name: TheTrapNFT
  code: verified
  code_url: https://etherscan.io/address/0x051f9fe9759700dfcd7ce4c7c085200575167246#code
  proxy_of: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  copies: 1
  upgradeable: 'yes'
  admin: '0x085e04cb96102a78928f6623276e1c8a297f39fe'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to a new account with grantRole before the signing account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: contracts/TheTrapNFT.sol
  has: contract TheTrapNFT is
  says: the implementation's contract declaration
  line: 18
  for:
  - name
- id: impl
  storage: '0xf12df219a21c265010e6a4a280d4d89e8b3b8e73'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000051f9fe9759700dfcd7ce4c7c085200575167246'
  says: the proxy's implementation slot holds the address whose source is read
  for:
  - what
- id: mint-hdr
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: contracts/TheTrapNFT.sol
  has: function mint(LazyTheTrapDatas calldata lzdatas)
  says: the signed entry function
  line: 223
  for:
  - evidence-1
  - what
- id: mint-fn
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: contracts/TheTrapNFT.sol
  has: return tokenId;
  says: the whole mint function
  lines:
  - 223
  - 277
  for:
  - what
- id: mint-verify
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: contracts/TheTrapNFT.sol
  has: address signer = _verify(lzdatas);
  says: mint takes the signer from _verify
  line: 229
  for:
  - evidence-1
  - what
- id: role-line
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: contracts/TheTrapNFT.sol
  has: hasRole(MINTER_ROLE, signer),
  says: mint requires the signer to hold MINTER_ROLE
  line: 232
  for:
  - evidence-1
  - justification
  - what
- id: minter-const
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: contracts/TheTrapNFT.sol
  has: bytes32 public constant MINTER_ROLE = keccak256("MINTER_ROLE");
  says: the minter role id
  line: 34
  for:
  - what
- id: verify-hdr
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: contracts/TheTrapNFT.sol
  has: function _verify(LazyTheTrapDatas calldata lzdatas)
  says: the verify function
  line: 306
  for:
  - notes
- id: verify-fn
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: contracts/TheTrapNFT.sol
  has: return ECDSAUpgradeable.recover(digest, lzdatas.signature);
  says: the whole _verify function recovers with ECDSAUpgradeable.recover
  lines:
  - 306
  - 313
  for:
  - evidence-1
  - justification
  - what
- id: grant-hdr
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole is guarded by the role's admin role
  line: 150
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wl-decl
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: contracts/TheTrapNFT.sol
  has: bool public whiteListMintEnable;
  says: whiteListMintEnable declaration
  line: 41
  for:
  - what
- id: pub-decl
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: contracts/TheTrapNFT.sol
  has: bool public publicMintEnable;
  says: publicMintEnable declaration
  line: 40
  for:
  - what
- id: paused-hdr
  source: '0x051f9fe9759700dfcd7ce4c7c085200575167246'
  file: '@openzeppelin/contracts-upgradeable/security/PausableUpgradeable.sol'
  has: function paused() public view virtual returns (bool) {
  says: paused declaration
  line: 69
  for:
  - what
- id: wl
  call: '0xf12df219a21c265010e6a4a280d4d89e8b3b8e73'
  fn: whiteListMintEnable()(bool)
  is: true
  says: whiteListMintEnable reads true
  for:
  - what
- id: pub
  call: '0xf12df219a21c265010e6a4a280d4d89e8b3b8e73'
  fn: publicMintEnable()(bool)
  is: false
  says: publicMintEnable reads false
  for:
  - what
- id: paused
  call: '0xf12df219a21c265010e6a4a280d4d89e8b3b8e73'
  fn: paused()(bool)
  is: false
  says: paused reads false
  for:
  - what
- id: grant-log
  logs: '0xf12df219a21c265010e6a4a280d4d89e8b3b8e73'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 15741339
  to: 15741339
  has: 42e7f0bca0bf3e0742bb44949b762b2d8a19e947
  says: a RoleGranted log for the minter role in block 15741339 names this account
  for:
  - what
- id: has-minter
  call: '0xf12df219a21c265010e6a4a280d4d89e8b3b8e73'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x42e7f0bca0bf3e0742bb44949b762b2d8a19e947'
  is: true
  says: that account holds the minter role
  for:
  - what
- id: role-admin
  call: '0xf12df219a21c265010e6a4a280d4d89e8b3b8e73'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the minter role's admin role reads the zero role id
  for:
  - action
  - evidence-2
  - what
- id: has-admin
  call: '0xf12df219a21c265010e6a4a280d4d89e8b3b8e73'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x42e7f0bca0bf3e0742bb44949b762b2d8a19e947'
  is: true
  says: that account holds the zero role id
  for:
  - action
  - justification
  - what
- id: h-code
  code: '0x42e7f0bca0bf3e0742bb44949b762b2d8a19e947'
  is: empty
  says: that account has no code
  for:
  - what
- id: h-nonce
  nonce: '0x42e7f0bca0bf3e0742bb44949b762b2d8a19e947'
  is: 61
  says: that account has sent 61 transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xf12df219, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures of a minter-role account stop counting once it has real code;
    the role can be given to another account first. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mint/_verify/role lines read whole, role grant, role holding, no code, nonce 61, whitelist/public/paused reads (live state stated, open questions listed), grantRole guard and admin role held by the same account."
  claims: "ce3fa232d43ea7a766b4a00a9c1afcfd10fb56affc51ba8b8b2a1a754fb301e8"
related: []
---

## What happens

mint accepts a signature when ECDSA recovers an account holding the minter role. An account granted that role holds it, has no code and has sent 61 transactions. whiteListMintEnable reads true; publicMintEnable and paused read false. grantRole needs the role's admin role, which that account holds.

## Evidence

- [mint](https://etherscan.io/address/0x051f9fe9759700dfcd7ce4c7c085200575167246#code) requires the account that ECDSA recovers to hold the minter role.
- [grantRole](https://etherscan.io/address/0x051f9fe9759700dfcd7ce4c7c085200575167246#code) is guarded by the role's admin role.

## Reviewer notes

### Mechanism

impl ties the proxy to the source. mint-hdr and mint-fn read the whole mint function: mint-verify takes the signer from _verify, verify-fn shows the recovery, role-line requires the minter role. grant-log, has-minter, h-code and h-nonce read the account granted the role; grant-hdr, role-admin and has-admin read who can change role holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: mint-fn reads the whole mint function: it also checks a whitelist entry, a nonce, a per-caller count and a price; those depend on caller input and are not read (Questions).

### Questions

- Whether a given caller is on the whitelist, whether a given nonce is used and how many a caller minted depend on caller input and are not read here.
- Whether other accounts hold the minter role is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

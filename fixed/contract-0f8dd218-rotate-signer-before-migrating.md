---
id: contract-0f8dd218-rotate-signer-before-migrating
format: 2
title: Vault signing keys must be reassigned before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a role holder moves its account to real code; the scheme's live owner can reassign
  the role first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f8dd218ee17eee03d254805f84c7ba613e45e62'
  code: decompiled
  code_url: code/0xec56e17840a106b4a71481cfad58bf613cdbd1debfe47a3874a2b8c7f08dcae6.sol
  proxy_of: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  copies: 216
  family: 10059bd17031e81adebc528438e7818b
  upgradeable: 'yes'
  admin: '0xc4e7dbec763d67e7b1c24eb2e1235bf66eb7e06a'
value:
  usd: 1075
  whose: users
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Assign the signing role to a new key with assignRole and revoke the old one before a role holder's account
  moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x0f8dd218ee17eee03d254805f84c7ba613e45e62'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000062c9e5e52351e02635f48072fa20c03bb650f787'
  says: this proxy runs the implementation 0x62c9e5e52351e02635f48072fa20c03bb650f787
  for:
  - what
- id: ivs
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 5b5f805f6103d88585611912565b90925090505f8160048111156103f0576103f0613769565b1461040857506001600160e01b031991506104439050565b61041982630b135d3f60e11b61195456
  says: isValidSignature recovers the signer, returns 0xffffffff if that fails, else checks the signer's permission
    for 0x1626ba7e
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 60019060a0016020604051602081039080840390855afa
  says: the one recovery is a staticcall to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: lookup1
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 5b600654604051631231560560e31b81523360048201523060248201525f9182916001600160a01b039091169063918ab02890
  says: the permission check first asks the scheme (slot 6) for the caller's role on this vault
  for:
  - evidence-1
- id: lookup2
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 600654604051631231560560e31b81526001600160a01b0386811660048301525f60248301529091169063918ab028
  says: if the caller has none, it asks for the given account's role with vault zero (a scheme-wide role)
  for:
  - evidence-1
  - justification
  - what
- id: perm
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 600654604051630128732f60e11b81526004810183905230602482018190526001600160e01b03198616604483015260648201526001600160a01b0390911690630250e65e
  says: it then asks the scheme whether that role may call the selector on this vault
  for:
  - evidence-1
  - justification
  - what
- id: scheme
  call: '0x0f8dd218ee17eee03d254805f84c7ba613e45e62'
  fn: securitySchemeAddress()(address)
  is: '0x0618275Ceadd535c315ebA326a8Cde50aa1f3382'
  says: this vault's security scheme
  for:
  - what
- id: botrole
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x918ab028000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a452000000000000000000000000000000000000000000000000000000000000000000'
  is: '0xc9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901'
  says: 0x931250786dfd106b1e63c7fd8f0d854876a45200 holds scheme-wide role 0xc9a4a6cd...c901
  for:
  - evidence-2
  - what
- id: botperm
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x0250e65ec9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000000f8dd218ee17eee03d254805f84c7ba613e45e621626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000f8dd218ee17eee03d254805f84c7ba613e45e62'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: that role may pass this vault's isValidSignature
  for:
  - evidence-2
  - what
- id: deny
  call: '0x0f8dd218ee17eee03d254805f84c7ba613e45e62'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x931250786dfd106b1e63c7fd8f0d854876a45200'
  reverts_with: '0x1e092104'
  says: a signature by a key with no role is refused (PermissionDenied) when the caller has no role on the vault
  for:
  - what
- id: botcode
  code: '0x931250786dfd106b1e63c7fd8f0d854876a45200'
  is: empty
  says: the role holder is a plain account today
  for:
  - evidence-2
- id: botnonce
  nonce: '0x931250786dfd106b1e63c7fd8f0d854876a45200'
  is: 9003
  says: the role holder has nonce 9003
  for:
  - evidence-2
- id: tx
  tx: '0xa3e5cfe2e494d8169aee4ba2d4c7eaea416f7f226643d5b3abb97003c39fba29'
  to: '0x0f8dd218ee17eee03d254805f84c7ba613e45e62'
  ok: true
  says: the role holder called this vault's executeModule at block 26,429,402
  for:
  - evidence-2
- id: sowner
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  fn: owner()(address)
  is: '0x828F86BC497849043D6dDFc9a72EC3aeE18F15DF'
  says: the security scheme's owner
  for:
  - action
  - evidence-3
  - justification
- id: owrole
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x918ab028000000000000000000000000828f86bc497849043d6ddfc9a72ec3aee18f15df0000000000000000000000000000000000000000000000000000000000000000'
  is: '0xa1355dd41f15a95ecd1d69947cd354e0ee3548640b9d1efa558da0764d8ac88c'
  says: the owner holds the scheme's admin role
  for:
  - action
  - evidence-3
  - justification
- id: owperm
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x0250e65ea1355dd41f15a95ecd1d69947cd354e0ee3548640b9d1efa558da0764d8ac88c0000000000000000000000000f8dd218ee17eee03d254805f84c7ba613e45e621626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000f8dd218ee17eee03d254805f84c7ba613e45e62'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role itself does not pass isValidSignature, so the owner's own signature does not count here
  for:
  - notes
- id: owcode
  code: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: empty
  says: the owner is a plain account
  for:
  - evidence-3
- id: ownonce
  nonce: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: 211
  says: 'the owner has nonce 211: a live key'
  for:
  - evidence-3
  - justification
- id: assignok
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0xd1801851c9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: 0x
  says: the owner can assign that scheme-wide role to a new key at the block
  for:
  - action
  - evidence-3
  - justification
- id: revokeok
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x79b9123ac9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a45200'
  from: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: 0x
  says: the owner can revoke the role from 0x931250786dfd106b1e63c7fd8f0d854876a45200 at the block
  for:
  - action
  - evidence-3
  - justification
- id: revokedenied
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x79b9123ac9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a45200'
  from: '0x931250786dfd106b1e63c7fd8f0d854876a45200'
  reverts_with: '0x1e092104'
  says: an account without the admin role cannot change roles
  for:
  - evidence-3
- id: vowner
  call: '0x0f8dd218ee17eee03d254805f84c7ba613e45e62'
  fn: owner()(address)
  is: '0x7c615e12D1163fc0DdDAA01B51922587034F5C93'
  says: the vault's owner
  for:
  - whose
- id: vownerrole
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x918ab0280000000000000000000000007c615e12d1163fc0dddaa01b51922587034f5c930000000000000000000000000f8dd218ee17eee03d254805f84c7ba613e45e62'
  is: '0x79768a0bcc3b4c38462445090fcafc64b5973eb32a3f6c40343bd1a801be0118'
  says: the vault's owner holds a role on this vault only
  for:
  - whose
- id: vownerglobal
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x918ab0280000000000000000000000007c615e12d1163fc0dddaa01b51922587034f5c930000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the vault's owner holds no scheme-wide role, so its own ECDSA signature does not pass isValidSignature
  for:
  - notes
- id: copyowner
  call: '0xfff71b0b66f076c60fa2f176a34a6ea709ccf21b'
  fn: owner()(address)
  is: '0x1597e4b7cf6d2877a1d690b6088668afdb045763'
  says: 'another vault of this code has another owner: each vault is one owner''s'
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0f8dd218ee17eee03d254805f84c7ba613e45e62'
  is: '595892136874466933'
  says: the vault holds 0.596 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0f8dd218-rot, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified vault proxy (implementation 0x62c9...f787; bytecode evidence, candidate; 0.596 ETH,
    user''s, withdrawable directly by the owner; 19 calls in 90 days). isValidSignature uses OZ tryRecover (65-byte,
    all gas), no ERC-1271 to the signer; it accepts when the caller holds a per-vault role permitted 0x1626ba7e,
    or else when the recovered signer holds such a scheme-wide role in security scheme 0x0618...3382 (today the
    bot 0x9312...5200, EOA, nonce 9003). Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness: the
    scheme owner 0x828f...15df (EOA, nonce 211) can reassign the role (assignRole succeeds from it). PQ-17: the
    ERC-1271 answer serves another party verifying the vault''s message. Copy 0xfff7...f21b left to review.rows
    copies. Refuter agreed; its notes (caller-role branch checked first, not usable by others; revoke step redundant
    but harmless) change no sentence.'
related: []
---

## What happens

This vault accepts a message as its own signature (ERC-1271) when an account with a scheme-wide role in its security scheme signs it with ECDSA; it holds 0.6 ETH. If such an account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x62c9e5e52351e02635f48072fa20c03bb650f787#code) recovers the signer with ECDSA and checks its scheme-wide role; no ERC-1271 call.
- [0x931250786dfd106b1e63c7fd8f0d854876a45200](https://etherscan.io/address/0x931250786dfd106b1e63c7fd8f0d854876a45200), nonce 9003, calls this vault and holds a role allowed to sign for it.
- [0x828f86bc497849043d6ddfc9a72ec3aee18f15df](https://etherscan.io/address/0x828f86bc497849043d6ddfc9a72ec3aee18f15df), nonce 211, owns the security scheme and can assign and revoke roles.

## Reviewer notes

### Mechanism

Unverified EIP-1967 proxy of 0x62c9e5e52351e02635f48072fa20c03bb650f787. isValidSignature(bytes32,bytes) runs OpenZeppelin tryRecover (low-s check, precompile 1 with all gas); a recovery error returns 0xffffffff. Then the permission check: the security scheme in slot 6 (0x0618275ceadd535c315eba326a8cde50aa1f3382, a proxy) is asked the caller's role on this vault (0x918ab028); if none, the signer's role with vault zero, a scheme-wide role; 0x0250e65e(role, vault, 0x1626ba7e, vault) must be true or it reverts PermissionDenied. 0x931250786dfd106b1e63c7fd8f0d854876a45200 holds such a role. The vault owner 0x7c615e12d1163fc0dddaa01b51922587034f5c93 has a role on this vault only, so its own ECDSA signature does not pass. assignRole(bytes32,address vault,address account) and revokeRole need the scheme's admin role, held by its owner 0x828f86bc497849043d6ddfc9a72ec3aee18f15df, which also owns both ProxyAdmins.

### Checks

- Header facts: this address alone, at block 26,438,999; 216 addresses run this code.
- Ruled out: erc1271: the recovery is the only signer check; a failed recovery returns 0xffffffff and the signer is never called.
- Ruled out: direct-path: the signature makes the vault approve a message for the contract asking; no function here does that without a signature, so it is an operator key, not a shortcut (the signed-shortcut row is proposed not affected).
- Ruled out: breaks-by-itself: the recovery forwards all gas; no replays; the three latest traced transactions (executeModule) made no recovery.
- Ruled out: key-state: other scheme-wide role holders cannot be listed: assignRole emits no event.
- Ruled out: in use: 19 transactions in the 90 days before the block, last at 26,429,402; holds 0.596 ETH. 215 copies have their own owners; richest 0xfff71b0b66f076c60fa2f176a34a6ea709ccf21b.
- Ruled out: old cards for this address rated LOW; a key holder that must move its own account to real code is a migration notice, INFORMATIONAL.
- Ruled out: project: no verified source or on-chain name identifies the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

---
id: contract-2f9244a5-rotate-signer-before-migrating
format: 2
title: Vault signing role holders must be replaced before their accounts take real code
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
  address: '0x2f9244a5c00320592d80d077d16ce2033f7231b1'
  code: bytecode
  code_url: https://etherscan.io/address/0x2f9244a5c00320592d80d077d16ce2033f7231b1#code
  proxy_of: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  copies: 216
  family: 10059bd17031e81adebc528438e7818b
  upgradeable: 'yes'
  admin: '0x130a04a7d85a9355b9bb6ce775d364323434d434'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Assign the signing role to a new key with assignRole and revoke the old one before a role holder's account
  moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x2f9244a5c00320592d80d077d16ce2033f7231b1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000062c9e5e52351e02635f48072fa20c03bb650f787'
  says: this proxy runs implementation 0x62c9e5e52351e02635f48072fa20c03bb650f787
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
- id: lookup2
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 600654604051631231560560e31b81526001600160a01b0386811660048301525f60248301529091169063918ab028
  says: if the caller has no role, it asks the scheme for the given account's role with vault zero (a scheme-wide
    role)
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
  call: '0x2f9244a5c00320592d80d077d16ce2033f7231b1'
  fn: securitySchemeAddress()(address)
  is: '0x0618275Ceadd535c315ebA326a8Cde50aa1f3382'
  says: this vault's security scheme
  for:
  - what
- id: botrole
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x918ab028000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a452000000000000000000000000000000000000000000000000000000000000000000'
  is: '0xc9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901'
  says: 0x931250786dfd106b1e63c7fd8f0d854876a45200 holds a scheme-wide role
  for:
  - evidence-2
  - what
- id: botperm
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x0250e65ec9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000002f9244a5c00320592d80d077d16ce2033f7231b11626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000002f9244a5c00320592d80d077d16ce2033f7231b1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: that role may pass this vault's isValidSignature
  for:
  - evidence-2
  - what
- id: deny
  call: '0x2f9244a5c00320592d80d077d16ce2033f7231b1'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x931250786dfd106b1e63c7fd8f0d854876a45200'
  reverts_with: '0x1e092104'
  says: a signature by a key with no role is refused (PermissionDenied)
  for:
  - what
- id: botcode
  code: '0x931250786dfd106b1e63c7fd8f0d854876a45200'
  is: empty
  says: the role holder is a plain account today
  for:
  - evidence-2
  - what
- id: botnonce
  nonce: '0x931250786dfd106b1e63c7fd8f0d854876a45200'
  is: 9003
  says: the role holder has nonce 9003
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
  says: the owner can revoke the role from the current holder at the block
  for:
  - action
- id: revokedenied
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x79b9123ac9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a45200'
  from: '0x931250786dfd106b1e63c7fd8f0d854876a45200'
  reverts_with: '0x1e092104'
  says: an account without the admin role cannot change roles
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f9244a5c00320592d80d077d16ce2033f7231b1'
  is: '0'
  says: the vault holds no ETH at the block
  for:
  - what
- id: eth-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f9244a5c00320592d80d077d16ce2033f7231b1'
  is: '0'
  at: 24000000
  says: it held no ETH at block 24,000,000 either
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ivs/ecr/perm bytecode checks show isValidSignature recovers via ECDSA and checks a scheme-wide role; owner can assign/revoke (assignok, revokeok), fitting PQ-17."
  claims: "a248303ee29e9d363db1bc7aa74e23d0533330a210f674793c5a359bce33c250"
related: []
---

## What happens

This vault accepts a message as its own signature (ERC-1271) when an account with a scheme-wide role in its security scheme signs it with ECDSA. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x62c9e5e52351e02635f48072fa20c03bb650f787#code) recovers the signer with ECDSA and checks its scheme-wide role; no ERC-1271 call.
- [0x931250786dfd106b1e63c7fd8f0d854876a45200](https://etherscan.io/address/0x931250786dfd106b1e63c7fd8f0d854876a45200), a plain account with nonce 9003, holds a role allowed to sign for this vault.
- [0x828f86bc497849043d6ddfc9a72ec3aee18f15df](https://etherscan.io/address/0x828f86bc497849043d6ddfc9a72ec3aee18f15df), nonce 211, owns the security scheme and can assign and revoke roles.

## Reviewer notes

### Mechanism

Unverified EIP-1967 proxy of 0x62c9e5e5...f787, the same implementation as the parent card's vault. isValidSignature(bytes32,bytes) recovers the signer with OpenZeppelin tryRecover (precompile 1, all gas); a failed recovery returns 0xffffffff. The permission check asks the security scheme in slot 6 (0x0618...3382) for the caller's role on this vault, then for the signer's scheme-wide role (vault zero), and the scheme must allow that role to pass 0x1626ba7e here, else PermissionDenied. The scheme-wide role holder 0x9312...5200 passes for this vault. This vault's owner is 0xe65d...8185, not the parent's. Judged from the decompiled implementation plus bytecode checks.

### Checks

- Header facts: this address alone, at block 26,438,999; 216 addresses run this code.
- Ruled out: erc1271: the recovery is the only signer check; the signer is never called (ecr, ivs).
- Ruled out: direct-path: the signature approves a message for a third party; no function does that without a signature, so it is a key rotation notice, not a shortcut.
- Ruled out: in use: no check shows a call to this vault; it holds no ETH at three blocks, and token holdings and calls could not be read (no log scan). Nonce 1, as a fresh proxy.
- Ruled out: project: no verified source or chain name identifies the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

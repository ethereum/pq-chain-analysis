---
id: contract-454bc12c-rotate-signer-before-migrating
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
  address: '0x454bc12c00ad723f93d7c79cdc0e97b5f9ca5ec1'
  code: bytecode
  code_url: https://etherscan.io/address/0x454bc12c00ad723f93d7c79cdc0e97b5f9ca5ec1#code
  proxy_of: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  copies: 216
  family: 10059bd17031e81adebc528438e7818b
  upgradeable: 'yes'
  admin: '0x1663fa9d2802cf7792eaad86ad04d59466486339'
value:
  usd: 45130
  basis: held
activity: {}
impact: liveness
action: Assign the signing role to a new key with assignRole and revoke the old one before a role holder's account
  moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x454bc12c00ad723f93d7c79cdc0e97b5f9ca5ec1'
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
- id: lookup2
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 600654604051631231560560e31b81526001600160a01b0386811660048301525f60248301529091169063918ab028
  says: if the caller has none, it asks for the given account's role with vault zero (a scheme-wide role)
  for:
  - evidence-1
  - justification
  - what
- id: scheme
  call: '0x454bc12c00ad723f93d7c79cdc0e97b5f9ca5ec1'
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
- id: botperm
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x0250e65ec9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901000000000000000000000000454bc12c00ad723f93d7c79cdc0e97b5f9ca5ec11626ba7e00000000000000000000000000000000000000000000000000000000000000000000000000000000454bc12c00ad723f93d7c79cdc0e97b5f9ca5ec1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: that role may pass this vault's isValidSignature
  for:
  - evidence-2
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
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x454bc12c00ad723f93d7c79cdc0e97b5f9ca5ec1'
  is: '45141412731'
  says: the vault holds 45,141 USDC
  for:
  - what
- id: usdcold
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x454bc12c00ad723f93d7c79cdc0e97b5f9ca5ec1'
  at: 25000000
  is: '10581322731'
  says: 'at block 25,000,000 it held 10,581 USDC: its balance has moved since'
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: ivs/ecr/lookup2 show ECDSA recovery plus scheme-wide role check; botperm, sowner and assignok back the role holder, live owner and assignRole fix; PQ-17 fits."
  claims: "d90ea38f8db36ca6f5cc13e881e480ca9f9e3761ddccff6309c5412fb65dfe7f"
related: []
---

## What happens

This vault holds 45,141 USDC and accepts a message as its own signature (ERC-1271) when an account with a scheme-wide role in its security scheme signs it with ECDSA. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x62c9e5e52351e02635f48072fa20c03bb650f787#code) recovers the signer with ECDSA and checks its scheme-wide role; no ERC-1271 call.
- [0x931250786dfd106b1e63c7fd8f0d854876a45200](https://etherscan.io/address/0x931250786dfd106b1e63c7fd8f0d854876a45200), nonce 9003, holds a role allowed to sign for this vault.
- [0x828f86bc497849043d6ddfc9a72ec3aee18f15df](https://etherscan.io/address/0x828f86bc497849043d6ddfc9a72ec3aee18f15df), nonce 211, owns the security scheme and can assign roles.

## Reviewer notes

### Mechanism

Unverified EIP-1967 proxy of 0x62c9...f787, the implementation of the parent card's vault family. isValidSignature(bytes32,bytes) recovers the signer with OpenZeppelin tryRecover (precompile 1, all gas); a failed recovery returns 0xffffffff. The permission check then asks the security scheme in slot 6 for the caller's role on this vault, else the signer's scheme-wide role, and requires the scheme to allow that role to call 0x1626ba7e on this vault. The scheme-wide bot holds such a role here. No ERC-1271 call goes to the signer. The scheme owner can assign roles.

### Checks

- Header facts: this address alone, at block 26,438,999; 216 addresses run this code.
- Ruled out: erc1271: the recovery is the only signer check; the signer is never called (ivs, ecr).
- Ruled out: direct-path: the signature makes the vault approve a message for the contract asking; no function does that without a signature.
- Ruled out: in use: the USDC balance rose from 10,581 to 45,141 between block 25,000,000 and the pinned block; calls were not counted.
- Ruled out: project: no verified source or chain name identifies the team.
- Ruled out: same scheme and same implementation as the parent card's vault; this vault's owner and balance are its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

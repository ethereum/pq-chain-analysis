---
id: contract-bfb3b739-rotate-signer-before-migrating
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
  address: '0xbfb3b7390eab60705e3689dc1f971ac59326f123'
  code: bytecode
  code_url: https://etherscan.io/address/0xbfb3b7390eab60705e3689dc1f971ac59326f123#code
  proxy_of: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  copies: 216
  family: 10059bd17031e81adebc528438e7818b
  upgradeable: 'yes'
  admin: '0x921a35e046d494d1f5745bb9cb54b2a2f63ea7f6'
value:
  usd: 38872
  basis: held
activity: {}
impact: liveness
action: Assign the signing role to a new key with assignRole and revoke the old one before a role holder's account
  moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xbfb3b7390eab60705e3689dc1f971ac59326f123'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000062c9e5e52351e02635f48072fa20c03bb650f787'
  says: this proxy runs the implementation 0x62c9e5e52351e02635f48072fa20c03bb650f787
  for:
  - proxy_of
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
  says: if the caller has no role, the permission check asks for the signer's role with vault zero (a scheme-wide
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
  call: '0xbfb3b7390eab60705e3689dc1f971ac59326f123'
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
  data: '0x0250e65ec9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901000000000000000000000000bfb3b7390eab60705e3689dc1f971ac59326f1231626ba7e00000000000000000000000000000000000000000000000000000000000000000000000000000000bfb3b7390eab60705e3689dc1f971ac59326f123'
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
- id: owcode
  code: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: empty
  says: the scheme owner is a plain account
  for:
  - evidence-3
- id: ownonce
  nonce: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: 211
  says: 'the scheme owner has nonce 211: a live key'
  for:
  - evidence-3
  - justification
- id: assignok
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0xd1801851c9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: 0x
  says: the scheme owner can assign that scheme-wide role to a new key at the block
  for:
  - action
  - evidence-3
  - justification
- id: revokeok
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x79b9123ac9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a45200'
  from: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: 0x
  says: the scheme owner can revoke the role from 0x931250786dfd106b1e63c7fd8f0d854876a45200 at the block
  for:
  - action
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbfb3b7390eab60705e3689dc1f971ac59326f123'
  is: '38882187640'
  says: the vault holds 38,882.19 USDC
  for:
  - what
- id: usdc-before
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbfb3b7390eab60705e3689dc1f971ac59326f123'
  at: 26000000
  is: '1279450543'
  says: 'its USDC balance was different at block 26,000,000: the vault moves funds'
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
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature recovers via ecrecover and checks a scheme-wide role (ivs, ecr, lookup2, perm); role holder 0x9312 is a plain account and the live scheme owner can reassign (assignok, revokeok)."
  claims: "cd497a594ecfe871fe5a2496d3839258a051f7ba258cdcefef499b2e23aa23e4"
related: []
---

## What happens

This vault accepts a message as its own signature (ERC-1271) when an account with a scheme-wide role in its security scheme signs it with ECDSA. It holds 38,882 USDC. A role holder whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x62c9e5e52351e02635f48072fa20c03bb650f787#code) recovers the signer with ECDSA and checks its scheme-wide role; no ERC-1271 call.
- [0x931250786dfd106b1e63c7fd8f0d854876a45200](https://etherscan.io/address/0x931250786dfd106b1e63c7fd8f0d854876a45200), nonce 9003, holds a scheme-wide role allowed to sign for this vault.
- [0x828f86bc497849043d6ddfc9a72ec3aee18f15df](https://etherscan.io/address/0x828f86bc497849043d6ddfc9a72ec3aee18f15df), nonce 211, owns the security scheme and can assign and revoke roles.

## Reviewer notes

### Mechanism

Unverified EIP-1967 proxy of the same implementation as copy 0x0f8dd218 (family card contract-0f8dd218-rotate-signer-before-migrating). isValidSignature recovers with OpenZeppelin-style tryRecover (precompile 1, all gas; failure returns 0xffffffff), then asks the security scheme in slot 6 for the caller's role on this vault, else the signer's scheme-wide role (vault zero), and requires the scheme to allow selector 0x1626ba7e for that role. 0x9312...5200 holds such a role and passes here; the scheme and its owner are the same as the parent's.

### Checks

- Header facts: this address alone, at block 26,438,999; 216 addresses run this code.
- Ruled out: erc1271: the recovery is the only signer check; the signer is never called (parent card's read, same code).
- Ruled out: direct-path: the signature approves a message for a contract asking; no function does that without a signature.
- Ruled out: in use: USDC balance moved between blocks 24,000,000 and 26,438,999; this vault's owner 0xaB1e737f13817147A74F6642001F28d6dd7de242 is a different account from the parent's.
- Ruled out: key-state: other scheme-wide role holders cannot be listed: assignRole emits no event.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

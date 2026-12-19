---
id: contract-dc206fda-rotate-signer-before-migrating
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
  address: '0xdc206fda0b55dbf109e93937c31394fc20c980b7'
  code: bytecode
  code_url: https://etherscan.io/address/0xdc206fda0b55dbf109e93937c31394fc20c980b7#code
  proxy_of: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  copies: 216
  family: 10059bd17031e81adebc528438e7818b
  upgradeable: 'yes'
  admin: '0x10cf377b6612c765aa876d72cdec4ffde50b0197'
value:
  usd: 15771
  basis: held
activity: {}
impact: liveness
action: Assign the signing role to a new key and revoke the old one before a role holder's account moves to real
  code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xdc206fda0b55dbf109e93937c31394fc20c980b7'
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
  - notes
- id: lookup2
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 600654604051631231560560e31b81526001600160a01b0386811660048301525f60248301529091169063918ab028
  says: if the caller has none, it asks for the signer's role with vault zero (a scheme-wide role)
  for:
  - evidence-1
  - justification
  - what
- id: perm
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 600654604051630128732f60e11b81526004810183905230602482018190526001600160e01b03198616604483015260648201526001600160a01b0390911690630250e65e
  says: it then asks the scheme whether that role may call the selector on this vault
  for:
  - justification
- id: scheme
  call: '0xdc206fda0b55dbf109e93937c31394fc20c980b7'
  fn: securitySchemeAddress()(address)
  is: '0x0618275Ceadd535c315ebA326a8Cde50aa1f3382'
  says: this vault's security scheme
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdc206fda0b55dbf109e93937c31394fc20c980b7'
  is: '15773116064'
  says: the vault holds 15,773 USDC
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
  data: '0x0250e65ec9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901000000000000000000000000dc206fda0b55dbf109e93937c31394fc20c980b71626ba7e00000000000000000000000000000000000000000000000000000000000000000000000000000000dc206fda0b55dbf109e93937c31394fc20c980b7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: that role may pass this vault's isValidSignature
  for:
  - evidence-2
  - what
- id: botvault
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x918ab028000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a45200000000000000000000000000dc206fda0b55dbf109e93937c31394fc20c980b7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same account has no role on this vault alone, so its signature is judged by its scheme-wide role
  for:
  - notes
- id: botcode
  code: '0x931250786dfd106b1e63c7fd8f0d854876a45200'
  is: empty
  says: that role holder is a plain account today
  for:
  - evidence-2
- id: botnonce
  nonce: '0x931250786dfd106b1e63c7fd8f0d854876a45200'
  is: 9003
  says: that role holder has nonce 9003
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
  - notes
- id: ownonce
  nonce: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: 211
  says: 'the scheme owner has nonce 211: a live key'
  for:
  - action
  - evidence-3
  - justification
- id: assignok
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0xd1801851c9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: 0x
  says: the scheme owner can assign the scheme-wide role to a new key at the block
  for:
  - action
  - evidence-3
  - justification
- id: revokeok
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x79b9123ac9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a45200'
  from: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: 0x
  says: the scheme owner can revoke the role from the current holder at the block
  for:
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: ivs/ecr/lookup2 show ECDSA-only recovery gated by scheme-wide role; botrole/botperm and sowner/assignok/revokeok show a live owner can rotate before migration."
  claims: "7a0ae80b62d8977ba5cbb81fbfc09d9296a61f7f0db09577ef835b55d18d393f"
related: []
---

## What happens

This vault holds 15,773 USDC and accepts a message as its own ERC-1271 signature when an account with a scheme-wide role in its security scheme signs it with ECDSA. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x62c9e5e52351e02635f48072fa20c03bb650f787#code) recovers the signer with ECDSA and checks its scheme-wide role; no ERC-1271 call.
- [0x931250786dfd106b1e63c7fd8f0d854876a45200](https://etherscan.io/address/0x931250786dfd106b1e63c7fd8f0d854876a45200), nonce 9003, holds a scheme-wide role allowed to sign for this vault.
- [0x828f86bc497849043d6ddfc9a72ec3aee18f15df](https://etherscan.io/address/0x828f86bc497849043d6ddfc9a72ec3aee18f15df), nonce 211, owns the security scheme and can assign and revoke roles.

## Reviewer notes

### Mechanism

Unverified EIP-1967 proxy of the same implementation as the parent card's vault. isValidSignature(bytes32,bytes) recovers with OpenZeppelin tryRecover (precompile 1, all gas); a failed recovery returns 0xffffffff. Then the permission check asks the scheme in slot 6 for the caller's role on this vault, else the signer's scheme-wide role (vault zero), and requires the role to pass selector 0x1626ba7e or it reverts. Here the scheme is the same as the parent's, the role holder is the same bot, and the scheme owner is the same.

### Checks

- Header facts: this address alone, at block 26,438,999; 216 addresses run this code.
- Ruled out: erc1271: the recovery is the only signer check; the signer is never called (bytecode of the implementation).
- Ruled out: use: no check here shows calls to this vault; the card states only its USDC holding.
- Ruled out: direct-path: the signature makes the vault approve a message for a contract asking; no function does that without a signature, so no shortcut card.

### Questions

- Whose money is the USDC? This vault's owner is a contract (0xd066649bcb7d8d3335fe29cad0aed6e17d5828b5); not shown, so left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

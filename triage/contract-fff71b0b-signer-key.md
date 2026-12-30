---
id: contract-fff71b0b-signer-key
format: 2
title: "One forged role key signs away this vault's USDC"
status: candidate
severity: LOW
justification: "One forged key signs the vault's USDC away; the scheme's owner can revoke that key's role with one call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0xfff71b0b66f076c60fa2f176a34a6ea709ccf21b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfff71b0b66f076c60fa2f176a34a6ea709ccf21b#code
  proxy_of: "0x62c9e5e52351e02635f48072fa20c03bb650f787"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0abed84c3ea07606ce8b9ab411257f0b97510dc3"
value:
  usd: 873328
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Revoke the signing role from ECDSA keys, and upgrade the vault to check post-quantum signatures."
evidence_level: executed
checks:
- id: impl
  storage: '0xfff71b0b66f076c60fa2f176a34a6ea709ccf21b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000062c9e5e52351e02635f48072fa20c03bb650f787'
  says: this proxy runs the implementation 0x62c9e5e52351e02635f48072fa20c03bb650f787
  for:
  - proxy_of
  - notes
- id: ivs
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 5b5f805f6103d88585611912565b90925090505f8160048111156103f0576103f0613769565b1461040857506001600160e01b031991506104439050565b61041982630b135d3f60e11b61195456
  says: isValidSignature recovers the signer, returns 0xffffffff if that fails, else checks the signer's permission for 0x1626ba7e
  for:
  - what
  - evidence-1
- id: ecr
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 60019060a0016020604051602081039080840390855afa
  says: the one recovery is a staticcall to precompile 1 with all remaining gas
  for:
  - what
  - evidence-1
- id: lookup2
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 600654604051631231560560e31b81526001600160a01b0386811660048301525f60248301529091169063918ab028
  says: if the caller has none, it asks for the given account's role with vault zero (a scheme-wide role)
  for:
  - evidence-1
- id: perm
  bytecode: '0x62c9e5e52351e02635f48072fa20c03bb650f787'
  has: 600654604051630128732f60e11b81526004810183905230602482018190526001600160e01b03198616604483015260648201526001600160a01b0390911690630250e65e
  says: it then asks the scheme whether that role may call the selector on this vault
  for:
  - evidence-1
- id: scheme
  call: '0xfff71b0b66f076c60fa2f176a34a6ea709ccf21b'
  fn: securitySchemeAddress()(address)
  is: '0x0618275Ceadd535c315ebA326a8Cde50aa1f3382'
  says: this vault's security scheme
  for:
  - what
- id: botrole
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x918ab028000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a452000000000000000000000000000000000000000000000000000000000000000000'
  is: '0xc9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901'
  says: 0x931250786dfd106b1e63c7fd8f0d854876a45200 holds a scheme-wide role in that scheme
  for:
  - what
  - evidence-3
- id: botperm
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x0250e65ec9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901000000000000000000000000fff71b0b66f076c60fa2f176a34a6ea709ccf21b1626ba7e00000000000000000000000000000000000000000000000000000000000000000000000000000000fff71b0b66f076c60fa2f176a34a6ea709ccf21b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: that role may pass this vault's isValidSignature
  for:
  - what
  - justification
- id: botcode
  code: '0x931250786dfd106b1e63c7fd8f0d854876a45200'
  is: empty
  says: the role holder is a plain account today
  for:
  - what
- id: sowner
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  fn: owner()(address)
  is: '0x828F86BC497849043D6dDFc9a72EC3aeE18F15DF'
  says: the security scheme's owner
  for:
  - evidence-3
- id: revokeok
  call: '0x0618275ceadd535c315eba326a8cde50aa1f3382'
  data: '0x79b9123ac9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c9010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000931250786dfd106b1e63c7fd8f0d854876a45200'
  from: '0x828f86bc497849043d6ddfc9a72ec3aee18f15df'
  is: 0x
  says: the owner can revoke the role from 0x931250786dfd106b1e63c7fd8f0d854876a45200 at the block
  for:
  - evidence-3
  - justification
  - action
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xfff71b0b66f076c60fa2f176a34a6ea709ccf21b"]
  is: 873516721931
  says: "the contract's USDC, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x828f86bc497849043d6ddfc9a72ec3aee18f15df"
  data: "0x00000000"
  override:
    "0x828f86bc497849043d6ddfc9a72ec3aee18f15df":
      code: "0x62000064620000a75f395f5f620000645f5f730618275ceadd535c315eba326a8cde50aa1f33825af162000035573d5f5f3e3d5ffd5b620001646200010b5f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006b573d5f5f3e3d5ffd5b620000246200026f5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000a2573d5f5f3e3d5ffd5b60205ff3d1801851c9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c90100000000000000000000000000000000000000000000000000000000000000000000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91acf092995000000000000000000000000fff71b0b66f076c60fa2f176a34a6ea709ccf21b00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000cb61a7670b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041aedd0444a289054977c65b0510f0e0b822670ec378e861e30bfcc27cd434965c12bced698733d9e288eee3cec0acd3b97694d5e8035321aebec93dcca7c9cd811b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  is: "0x000000000000000000000000000000000000000000000000000000cb61a7670b"
  says: "after a test key gets the same role, its one signature moves the vault's whole USDC to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x828f86bc497849043d6ddfc9a72ec3aee18f15df"
  data: "0x00000000"
  override:
    "0x828f86bc497849043d6ddfc9a72ec3aee18f15df":
      code: "0x62000064620000a75f395f5f620000645f5f730618275ceadd535c315eba326a8cde50aa1f33825af162000035573d5f5f3e3d5ffd5b620001646200010b5f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006b573d5f5f3e3d5ffd5b620000246200026f5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000a2573d5f5f3e3d5ffd5b60205ff3d1801851c9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c90100000000000000000000000000000000000000000000000000000000000000000000000000000000000000008ae9809fc61b3260a133cf9a45a61ad01cf0e91acf092995000000000000000000000000fff71b0b66f076c60fa2f176a34a6ea709ccf21b00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000cb61a7670b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041aa790b7029a01bac4937443370736d8344d78f391867b04e8e0e4aa6888045300f6959331c8b71ff1d982177ccba23ecaeded49f65ffd4482c3244ec7a21104b1b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "another key's signature is refused"
  for: [evidence-2]
- id: no-role
  call: "0x828f86bc497849043d6ddfc9a72ec3aee18f15df"
  data: "0x00000000"
  override:
    "0x828f86bc497849043d6ddfc9a72ec3aee18f15df":
      code: "0x62000164620000715f395f5f620001645f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000035573d5f5f3e3d5ffd5b62000024620001d55f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af16200006c573d5f5f3e3d5ffd5b60205ff3cf092995000000000000000000000000fff71b0b66f076c60fa2f176a34a6ea709ccf21b00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000cb61a7670b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b33136b555555555555555555555555555555555555555555555555555555555555555500000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041aedd0444a289054977c65b0510f0e0b822670ec378e861e30bfcc27cd434965c12bced698733d9e288eee3cec0acd3b97694d5e8035321aebec93dcca7c9cd811b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the role, the same key is refused"
  for: [notes]
- id: scheme-owner-live
  nonce: "0x828f86bc497849043d6ddfc9a72ec3aee18f15df"
  min: 212
  says: "the scheme's owner has sent 212 transactions, so it is live"
  for: [action, justification, notes]
- id: scheme-owner-plain
  code: "0x828f86bc497849043d6ddfc9a72ec3aee18f15df"
  is: empty
  says: "it is a plain account"
  for: [action, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [contract-fff71b0b-rotate-signer-before-migrating]
---

## What happens

This vault tells other contracts whether a message is signed for it. It says yes when ECDSA recovers an account with a signing role in the vault's security scheme. A quantum attacker who recovers such a key signs the vault's USDC over to itself.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x62c9e5e52351e02635f48072fa20c03bb650f787#code) recovers the signer with ECDSA and asks the security scheme for its role.
- In a simulation, a test key with that role signs one transfer that moves all 873,517 USDC of [the vault](https://etherscan.io/address/0xfff71b0b66f076c60fa2f176a34a6ea709ccf21b) to the attacker; another key is refused.
- The scheme's [owner](https://etherscan.io/address/0x828f86bc497849043d6ddfc9a72ec3aee18f15df) can revoke the role from [the key that holds it](https://etherscan.io/address/0x931250786dfd106b1e63c7fd8f0d854876a45200).

## Reviewer notes

### Mechanism

USDC's own transfer by signature asks a contract holder's isValidSignature, and pays when it says yes. Any account can submit it. The key 0x93125078 holds a role that covers every vault of the scheme and may pass this check.

In the simulation the scheme's owner gives the same role to a test key first, which then plays the recovered key. The owner is one account; revoking the role stops the signatures at once, one known operator changing a setting: LOW.

### Checks

- eth_getCode at block 26,732,540: 2,001 bytes
- EIP-1967 implementation slot at block 26,732,540: 0x62c9e5e52351e02635f48072fa20c03bb650f787
- EIP-1967 admin slot at block 26,732,540: 0x0abed84c3ea07606ce8b9ab411257f0b97510dc3
- Sourcify and Etherscan (a Similar Match only) for 0xfff71b0b66f076c60fa2f176a34a6ea709ccf21b: not verified; Etherscan shows only a Similar Match of 0x059dfa181f344924ae236abe6e892006040652d2, a lead
- Sourcify and Etherscan for 0x62c9e5e52351e02635f48072fa20c03bb650f787: not verified
- value at block 26,732,540: 0.00 ETH + 1 priced token = $873,328
- The rating follows the split proposed to the census on #209 on 2026-12-29.

### Questions

Whose money is it? The scheme covers many vaults of the same code; whether they hold the operator's money or customers' is not shown on chain.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: a check for the party that makes the fix.

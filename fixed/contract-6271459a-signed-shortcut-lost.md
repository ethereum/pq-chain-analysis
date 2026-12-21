---
id: contract-6271459a-signed-shortcut-lost
format: 2
title: "Account operations stop for the owner key once its account takes real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "The account validates its owner's operations by signature; only the owner's direct call rotates it."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6271459a65f9711f6fbc198d523d1c409927a306"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6271459a65f9711f6fbc198d523d1c409927a306#code
  proxy_of: "0x0b1ddd6c7ff09f0c72ece9d28807f3af9e301543"
  copies: 1
  family: "0xd70ad00047be65ba178784d9f0fce86a8ca8457dd2887d8eb78dac5aa5e1b39f"
  upgradeable: "yes"
  admin: "0x2dc919de55cd30f00f35a6eafc823bb76ac58896"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Rotate the owner key by transferOwnership from the owner account before it takes real code."
evidence_level: "bytecode"
checks:
- id: owner
  call: "0x6271459a65f9711f6fbc198d523d1c409927a306"
  fn: owner()(address)
  is: "0x0000000000000000000000002dc919de55cd30f00f35a6eafc823bb76ac58896"
  says: the account trusts one owner key
  for: [what, evidence-1]
- id: execute-direct
  call: "0x6271459a65f9711f6fbc198d523d1c409927a306"
  data: "0xb61d27f60000000000000000000000006271459a65f9711f6fbc198d523d1c409927a306000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2dc919de55cd30f00f35a6eafc823bb76ac58896"
  reverts: false
  says: the owner's direct execute runs without a signature
  for: [evidence-2, action]
- id: execute-foreign
  call: "0x6271459a65f9711f6fbc198d523d1c409927a306"
  data: "0xb61d27f60000000000000000000000006271459a65f9711f6fbc198d523d1c409927a306000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: an outside caller's execute is refused
  for: [what]
- id: rotate
  call: "0x6271459a65f9711f6fbc198d523d1c409927a306"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: transferOwnership is refused to an outside caller, that is, it runs from the owner
  for: [action]
- id: rotate-direct
  call: "0x6271459a65f9711f6fbc198d523d1c409927a306"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x2dc919de55cd30f00f35a6eafc823bb76ac58896"
  is: "0x"
  says: the owner rotates the account's key by a direct call, with no signature
  for: [what, action, justification]
- id: uups
  selector: "0x0b1ddd6c7ff09f0c72ece9d28807f3af9e301543"
  fn: upgradeToAndCall(address,bytes)
  says: the implementation carries a UUPS upgrade entry, so the owner can replace the account's code
  for: [upgradeable]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner's direct execute returns 0x and a stranger's reverts, transferOwnership runs only from the owner, and the implementation carries upgradeTo and upgradeToAndCall."
  claims: "178735eec39d80f13abd6d31e2fd4148b7d3e197aa4760d17a6b985103cc0a67"
---

## What happens

This smart account validates its owner's operations by signature on the entry-point path, while the owner's direct execute needs no signature. Once the owner key's account takes real code, the signed path stops; the direct path and a prior transferOwnership keep the account usable.

## Evidence

- [The account](https://etherscan.io/address/0x0b1ddd6c7ff09f0c72ece9d28807f3af9e301543#code) has owner(), execute and executeBatch behind an entry point, with a UUPS upgrade.
- [A probe](https://etherscan.io/address/0x6271459a65f9711f6fbc198d523d1c409927a306#code) at the block: the owner's direct execute runs; an outside caller's reverts.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of an owner-based smart account: owner(), execute and executeBatch, an entry point, an ERC-1271 isValidSignature, and a UUPS upgrade. Operations run through the custom entry point, which validates the owner's signature; the owner can also call execute directly (a probe from the owner's address succeeds). Under EIP-8151 the owner key's account taking real code stops the signature validation on the entry-point path, while the owner's direct execute keeps working. transferOwnership lets the owner rotate the key first.

### Checks

- Header facts at block 26,590,000; row 204 of the post-snapshot proxy rows (#524, task #559), family `0xd70ad000`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #559).
- 2026-12-10: confirmed; added the owner's direct transferOwnership probe and the implementation's upgrade selector.
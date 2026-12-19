---
id: sismosdaoregistrar-56566589-rotate-signer-before-migrating
format: 2
title: 'SismoSDaoRegistrar: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Registration is shut at the block: the registrar no longer owns its ENS name. If reopened, a signer with code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  name: SismoSDaoRegistrar
  code: verified
  code_url: https://etherscan.io/address/0x565665898dc43bafc62a5433a0b79afd31020acb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe6acae0d7df3aa27e3a0353c8da8d6a784787249'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateCodeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  file: '@sismo-core/ens-sdao/contracts/sdao/extensions/SDaoRegistrarCodeAccessible.sol'
  line: 92
  has: digest.recover(accessCode) == _codeSigner,
  says: registerWithAccessCode recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  file: '@sismo-core/ens-sdao/contracts/sdao/extensions/SDaoRegistrarCodeAccessible.sol'
  line: 108
  has: function updateCodeSigner
  says: updateCodeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  fn: _codeSigner()(address)
  is: '0x347f1341b91e362b9258fc2addfd498498c33436'
  says: The signer it keeps in storage is 0x347f1341b91e362b9258fc2addfd498498c33436 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x347f1341b91e362b9258fc2addfd498498c33436'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  file: 'ENSRegistryWithFallback.sol'
  line: 58
  has: 'require(owner == msg.sender || operators[owner][msg.sender]);'
  says: 'the ENS registry lets only the owner of a name, or its operator, create subnames under it'
  for: [what, justification, evidence-3, notes]
- id: shut-call
  source: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  file: '@sismo-core/ens-sdao/contracts/sdao/SDaoRegistrar.sol'
  line: 113
  has: 'ENS_REGISTRY.setSubnodeRecord('
  says: 'every registration creates the subname through the ENS registry, as the registrar'
  for: [what, justification, notes]
- id: shut-root
  call: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  fn: 'ROOT_NODE()(bytes32)'
  is: '0x433c99d8edd0cf295e2314840cf7f62ca9b23c2d6004e72c706022297ae716ab'
  says: 'the ENS name the registrar registers under'
  for: [what, notes]
- id: shut-registry
  call: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  fn: 'ENS_REGISTRY()(address)'
  is: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  says: 'the ENS registry the registrar calls'
  for: [what, notes]
- id: shut-flag
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: 'owner(bytes32)(address)'
  args: ['0x433c99d8edd0cf295e2314840cf7f62ca9b23c2d6004e72c706022297ae716ab']
  is: '0x8ab1760889f26cbbf33a75fd2cf1696bfccdc9e6'
  says: 'at the block the name is owned by another account, not by the registrar'
  for: [what, justification, evidence-3, notes]
- id: shut-flag-operator
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: 'isApprovedForAll(address,address)(bool)'
  args: ['0x8ab1760889f26cbbf33a75fd2cf1696bfccdc9e6', '0x565665898dc43bafc62a5433a0b79afd31020acb']
  is: false
  says: 'the registrar is not an operator of the name''s owner'
  for: [what, justification, evidence-3, notes]
- id: shut-simulated
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: 'setSubnodeRecord(bytes32,bytes32,address,address,uint64)()'
  args: ['0x433c99d8edd0cf295e2314840cf7f62ca9b23c2d6004e72c706022297ae716ab', '0x1111111111111111111111111111111111111111111111111111111111111111', '0x565665898dc43bafc62a5433a0b79afd31020acb', '0x4976fb03c32e5b8cfe2b6ccb31c09ba78ebaba41', 0]
  from: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  reverts: true
  says: 'the registry refuses a subname created by the registrar at the block'
  for: [what, justification, notes]
- id: shut-setter
  source: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  file: 'ENSRegistryWithFallback.sol'
  line: 99
  has: 'function setOwner(bytes32 node, address owner) public authorised(node) {'
  says: 'the name''s owner can hand the name back to the registrar with setOwner'
  for: [what, evidence-3, notes]
- id: shut-setter-operator
  source: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  file: 'ENSRegistryWithFallback.sol'
  lines: [143, 144]
  has: 'function setApprovalForAll(address operator, bool approved) external { operators[msg.sender][operator] = approved;'
  says: 'or make the registrar its operator with setApprovalForAll'
  for: [what, notes]
- id: shut-owner
  code: '0x8ab1760889f26cbbf33a75fd2cf1696bfccdc9e6'
  is: empty
  says: 'the name''s owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-owner-live
  nonce: '0x8ab1760889f26cbbf33a75fd2cf1696bfccdc9e6'
  min: 103
  says: 'the name''s owner has sent transactions'
  for: [what, evidence-3, notes]
- id: shut-owner-can
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  data: '0x5ef2c7f0433c99d8edd0cf295e2314840cf7f62ca9b23c2d6004e72c706022297ae716ab1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000565665898dc43bafc62a5433a0b79afd31020acb0000000000000000000000004976fb03c32e5b8cfe2b6ccb31c09ba78ebaba410000000000000000000000000000000000000000000000000000000000000000'
  from: '0x8ab1760889f26cbbf33a75fd2cf1696bfccdc9e6'
  is: '0x'
  says: 'the same setSubnodeRecord call succeeds from the name''s owner: it controls the name in this registry'
  for: [what, evidence-3, notes]
- id: limit-counter
  call: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  fn: '_counter()(uint256)'
  is: 249
  says: '249 names registered at the block'
  for: [notes]
- id: limit-cap
  call: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  fn: '_registrationLimit()(uint256)'
  is: 250
  says: 'the registration limit is 250: one registration left'
  for: [notes]
- id: limit-setter
  source: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  file: '@sismo-core/ens-sdao/contracts/sdao/extensions/SDaoRegistrarLimited.sol'
  line: 28
  has: 'function updateRegistrationLimit(uint256 registrationLimit)'
  says: 'the owner can raise the limit with updateRegistrationLimit'
  for: [notes]
- id: registrar-owner
  call: '0x565665898dc43bafc62a5433a0b79afd31020acb'
  fn: 'owner()(address)'
  is: '0xe6acae0d7df3aa27e3a0353c8da8d6a784787249'
  says: 'the registrar''s owner'
  for: [notes]
- id: registrar-owner-code
  code: '0xe6acae0d7df3aa27e3a0353c8da8d6a784787249'
  is: empty
  says: 'the registrar''s owner is an account without code'
  for: [notes]
- id: minter-role
  call: '0x222c65d42871f3b68e140f6a0255df523cb8619c'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6', '0x565665898dc43bafc62a5433a0b79afd31020acb']
  is: true
  says: 'the registrar still holds the minter role of the token it mints on registration'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: registerWithAccessCode checks digest.recover == _codeSigner (line 92), no 1271 selectors; owner-only updateCodeSigner (line 108); signer 0x347f\u20263436 has no code"
  claims: "e424d0496edd01d73306e41c718462db0c317327aeb39281042954b57dfcf86c"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerWithAccessCode needs _codeSigner (line 92, no 1271); ENS owner 0x8ab1 is a live EOA (nonce 103) whose setSubnodeRecord succeeds, so it can reopen; updateCodeSigner is onlyOwner"
  claims: "162d34e07bdf01de464bfc94cdee2f10069597882d8c9b7bb97dce2d4d49038c"
related: []
---

## What happens

SismoSDaoRegistrar's registerWithAccessCode needs an ECDSA signature of the signer it keeps in storage. It is shut at the block: the registrar no longer controls its ENS name. That name's owner can hand it back; then a signer with real code is refused. updateCodeSigner replaces the signer first.

## Evidence

- [registerWithAccessCode](https://etherscan.io/address/0x565665898dc43bafc62a5433a0b79afd31020acb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateCodeSigner](https://etherscan.io/address/0x565665898dc43bafc62a5433a0b79afd31020acb#code) changes the signer; only the owner can call it.
- The signer is [0x347f…3436](https://etherscan.io/address/0x347f1341b91e362b9258fc2addfd498498c33436), without code. The ENS name is owned by another account, which can give it back with [setOwner](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e#code).

## Reviewer notes

### Mechanism

registerWithAccessCode (@sismo-core/ens-sdao/contracts/sdao/extensions/SDaoRegistrarCodeAccessible.sol, line 73) recovers a signer on line 92 and tests it on line 92 against the signer it keeps in storage (_codeSigner() returns 0x347f1341b91e362b9258fc2addfd498498c33436). Neither isValidSignature selector is in the code, so that account is never asked. updateCodeSigner (@sismo-core/ens-sdao/contracts/sdao/extensions/SDaoRegistrarCodeAccessible.sol, line 108) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: every registration creates the subname through the ENS registry (SDaoRegistrar.sol line 113), which allows only the name's owner or its operator (ENSRegistryWithFallback.sol line 58). At the block ROOT_NODE is owned by 0x8ab1…c9e6, not by the registrar, and the registrar is not its operator, so the call reverts. That owner, an account without code that has sent transactions, can reopen it with setOwner (line 99) or setApprovalForAll (line 143). 249 of 250 registrations are used; the registrar's owner, an account without code, can raise the limit with updateRegistrationLimit. The registrar still holds the token's minter role.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#515) states the shut signed path and how it reopens; migration notice and rating stand.

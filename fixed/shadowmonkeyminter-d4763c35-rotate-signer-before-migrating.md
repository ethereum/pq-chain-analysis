---
id: shadowmonkeyminter-d4763c35-rotate-signer-before-migrating
format: 2
title: 'ShadowMonkeyMinter: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The allowlist mint is off at the block. If the admin reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  name: ShadowMonkeyMinter
  code: verified
  code_url: https://etherscan.io/address/0xd4763c354ebfefcf470b5d3d46c246fc840d822f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  file: contracts/ShadowMonkeyMinter.sol
  line: 76
  has: address _recovered = _msg.recover(signature);
  says: mintAllowlist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  file: contracts/ShadowMonkeyMinter.sol
  line: 77
  has: 'require(verifier == _recovered, "Minter: Bad signature or invalid data");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  file: contracts/ShadowMonkeyMinter.sol
  line: 46
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  fn: verifier()(address)
  is: '0xad1e7a3316d89d6f6125d819f03fc9ca4ff65f71'
  says: The signer it keeps in storage is 0xad1e7a3316d89d6f6125d819f03fc9ca4ff65f71 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xad1e7a3316d89d6f6125d819f03fc9ca4ff65f71'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  file: 'ShadowMonkeyMinter.sol'
  line: 69
  has: 'require(isAllowlistActive, "Minter: Allowlist mint is closed");'
  says: 'mintAllowlist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  fn: 'isAllowlistActive()(bool)'
  is: false
  says: 'isAllowlistActive at the block: mintAllowlist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  file: 'ShadowMonkeyMinter.sol'
  lines: [62, 63]
  has: 'function setAllowlistActive(bool active) public onlyAdmin { isAllowlistActive = active;'
  says: 'the admin can turn it on with setAllowlistActive'
  for: [what, evidence-2, notes]
- id: shut-admin
  call: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x4e6d63a5d72a3acb6a042e847abb74fe706005fd']
  is: true
  says: '0x4e6d…05fd holds the admin role'
  for: [what, notes]
- id: shut-admin-reopen
  call: '0xd4763c354ebfefcf470b5d3d46c246fc840d822f'
  data: '0x8c00c06c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4e6d63a5d72a3acb6a042e847abb74fe706005fd'
  is: '0x'
  says: 'setAllowlistActive(true) succeeds from that admin, an account without code'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintAllowlist requires recover == stored verifier (lines 76-77) with no 1271 path; setVerifier (line 46) rotates it, callable by 2 admin role holders; verifier 0xad1e\u20265f71 has no code."
  claims: "3e99619d3011d4be31935cda14f83936deedbe027a356279c90a37a8f3c6c09d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowlist is shut at the block (isAllowlistActive() read; ShadowMonkeyMinter.sol:69); the admin can reopen it with setAllowlistActive (line 62); recovery against the signer, no 1271 selector."
  claims: "9dc43323cd17dc5b401bf97cf078526229576b551769e2ed5a5f1958599370c5"
related: []
---

## What happens

ShadowMonkeyMinter's mintAllowlist checks the stored signer's ECDSA signature, and at the block mintAllowlist is shut: the allowlist mint is off. The admin can turn it on; then a signer that takes real code breaks mintAllowlist. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintAllowlist](https://etherscan.io/address/0xd4763c354ebfefcf470b5d3d46c246fc840d822f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier and setAllowlistActive](https://etherscan.io/address/0xd4763c354ebfefcf470b5d3d46c246fc840d822f#code) change the signer and reopen mintAllowlist, which is shut at the block.
- The signer at the block is [0xad1e…5f71](https://etherscan.io/address/0xad1e7a3316d89d6f6125d819f03fc9ca4ff65f71), an account without code.

## Reviewer notes

### Mechanism

mintAllowlist (contracts/ShadowMonkeyMinter.sol, line 68) recovers a signer on line 76 and tests it on line 77 against the signer it keeps in storage (verifier() returns 0xad1e7a3316d89d6f6125d819f03fc9ca4ff65f71). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/ShadowMonkeyMinter.sol, line 46) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isAllowlistActive() is false, so mintAllowlist reverts at line 69. Two admins, accounts without code that have sent transactions, can turn it on with setAllowlistActive (line 62); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.

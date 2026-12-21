---
id: potatozv2-d87026a5-rotate-signer-before-migrating
format: 2
title: 'PotatozV2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The mint has not started at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9'
  name: PotatozV2
  code: verified
  code_url: https://etherscan.io/address/0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1c593c369136264abfb908b4b20e74c9a5949417'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9'
  file: contracts/V2/PotatozV2.sol
  line: 101
  has: require(ECDSA.recover(hash, signature) == signer, "invalid signature");
  says: checkMintValidity recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9'
  file: contracts/V2/PotatozV2.sol
  line: 185
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9'
  file: 'PotatozV2.sol'
  lines: [110, 113]
  has: 'require( mintStartAfter > 0 && block.timestamp >= mintStartAfter, "mint not started" );'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9'
  fn: 'mintStartAfter()(uint256)'
  is: 0
  says: 'mintStartAfter at the block: mint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9'
  file: 'PotatozV2.sol'
  lines: [223, 224]
  has: 'function setMintStartAfter(uint256 timestamp) external onlyOwner { mintStartAfter = timestamp;'
  says: 'the owner can set a start time with setMintStartAfter'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9'
  fn: 'owner()(address)'
  is: '0x1c593c369136264abfb908b4b20e74c9a5949417'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkMintValidity compares ECDSA.recover with stored signer (PotatozV2.sol:101), no 1271 selector in bytecode, owner-only setSigner (line 185) with a live EOA owner"
  claims: "4546c86db4c51bf4d7158f6905c860542369f1be5b0221f6611ef31f8cb6597d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (mintStartAfter() read; PotatozV2.sol:110); the owner can reopen it with setMintStartAfter (line 223); recovery against the signer, no 1271 selector."
  claims: "8cd19b12862e96fb4c0b2603c5ec1c680a118577c13c50c6632adb9d974afa05"
related: []
---

## What happens

PotatozV2's mint checks the stored signer's ECDSA signature, and at the block mint is shut: the mint has no start time. The owner can set a start time; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [checkMintValidity](https://etherscan.io/address/0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9#code) changes the signer; only the owner can call it.
- At the block the mint has no start time; the owner can set a start time with [setMintStartAfter](https://etherscan.io/address/0xd87026a5f3e204bd3825d6c0033437b6fb1bb3a9#code).

## Reviewer notes

### Mechanism

checkMintValidity (contracts/V2/PotatozV2.sol, line 90) recovers a signer on line 101 and tests it on line 101 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/V2/PotatozV2.sol, line 185) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintStartAfter() is 0, so mint reverts at line 110. The owner, an account without code that has sent transactions, can set a start time with setMintStartAfter (line 223); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.

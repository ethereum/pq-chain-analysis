---
id: metapolyido-378336ca-rotate-signer-before-migrating
format: 2
title: 'MetapolyIDO: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The signed phase has ended. If the owner moves phase two later, a signer with real code breaks phase-one mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x378336caec1d1ace92297767258d0794abc76ad6'
  name: MetapolyIDO
  code: verified
  code_url: https://etherscan.io/address/0x378336caec1d1ace92297767258d0794abc76ad6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4844f85ed1628a7ea14320593eb6fdcfef827f2f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x378336caec1d1ace92297767258d0794abc76ad6'
  file: contracts/MetapolyIDO.sol
  line: 66
  has: address recoveredAddr = ECDSA.recover(messageHash, signature);
  says: _mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x378336caec1d1ace92297767258d0794abc76ad6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x378336caec1d1ace92297767258d0794abc76ad6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x378336caec1d1ace92297767258d0794abc76ad6'
  file: contracts/MetapolyIDO.sol
  line: 67
  has: require(recoveredAddr == signer, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x378336caec1d1ace92297767258d0794abc76ad6'
  file: contracts/MetapolyIDO.sol
  line: 108
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x4844f85ed1628a7ea14320593eb6fdcfef827f2f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x378336caec1d1ace92297767258d0794abc76ad6'
  file: 'contracts/MetapolyIDO.sol'
  line: 62
  has: 'if (block.timestamp < phase2Start) {'
  says: 'mintWithETH, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x378336caec1d1ace92297767258d0794abc76ad6'
  fn: 'phase2Start()(uint256)'
  is: 1648987200
  says: 'At the block phase two has started (phase2Start() is 1648987200), so mints skip the signature check'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x378336caec1d1ace92297767258d0794abc76ad6'
  file: 'contracts/MetapolyIDO.sol'
  lines:
  - 98
  - 100
  has: 'function setMintTimestamp(uint _phase1Start, uint _phase2Start, uint _mintEnd) external onlyOwner {'
  says: 'The owner can move phase two later with setMintTimestamp'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x378336caec1d1ace92297767258d0794abc76ad6'
  fn: 'owner()(address)'
  is: '0x4844f85ed1628a7ea14320593eb6fdcfef827f2f'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (block.timestamp < phase2Start) {') that fails at the block ( fn: 'phase2Start()(uint256)'  is: 1648987200 ); the owner, an account without code, can reopen it ('function setMintTimestamp(uint _phase1Start, uint _phase2Start, uint _mintEnd) ext). Every claim is backed by a check that passed on the node."
  claims: "291c1c160a0df4c27fd23612aefe77ce682f7a13501194c36e7f52ef6d972736"
related: []
---

## What happens

MetapolyIDO checks the signer's ECDSA signature for phase-one mints, but phase one ended in April 2022 and mints skip the check. The owner can move phase two later; then a signer that takes real code breaks phase-one mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_mint](https://etherscan.io/address/0x378336caec1d1ace92297767258d0794abc76ad6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setMintTimestamp](https://etherscan.io/address/0x378336caec1d1ace92297767258d0794abc76ad6#code) change the signer and move phase two later; the signed phase ended in April 2022; only the owner can call them.
- The address recovered in its latest signature check on record is [0x4844…7f2f](https://etherscan.io/address/0x4844f85ed1628a7ea14320593eb6fdcfef827f2f), an account without code.

## Reviewer notes

### Mechanism

_mint (contracts/MetapolyIDO.sol, line 57) recovers a signer on line 66 and tests it on line 67 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MetapolyIDO.sol, line 108) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase2Start() is 1648987200, in April 2022, so _mint, behind both mintWithETH and mintWithUSD, skips the phase-one signature check at line 62. The owner, an account without code that has sent transactions, can move phase two later with setMintTimestamp (line 98); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.

---
id: punkrot-327c2daa-rotate-signer-before-migrating
format: 2
title: 'PunkRot: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed phases are over at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  name: PunkRot
  code: verified
  code_url: https://etherscan.io/address/0x327c2daa0c780790fe93ac4d1ddc269a57facbfe#code
  copies: 1
  upgradeable: 'no'
  admin: '0xafe00509c04c5edbe6bd2324f4f7f1c28ce3cd33'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  file: contracts/punkrot.sol
  line: 294
  has: address recovered = ECDSA.recover(
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  file: contracts/punkrot.sol
  line: 298
  has: if (recovered != signer) revert BadSig();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  file: contracts/punkrot.sol
  line: 200
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  fn: signer()(address)
  is: '0xe564fabeed2e198db6e41b5c624e9af1f7de184a'
  says: The signer it keeps in storage is 0xe564fabeed2e198db6e41b5c624e9af1f7de184a at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe564fabeed2e198db6e41b5c624e9af1f7de184a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  file: 'punkrot.sol'
  line: 244
  has: 'if (block.timestamp < gtdStart || block.timestamp >= fcfsStart) revert GtdClosed();'
  says: 'mintSigned reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  fn: 'fcfsStart()(uint256)'
  is: 1781798400
  says: 'fcfsStart at the block: mintSigned is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  file: 'punkrot.sol'
  lines: [184, 196]
  has: 'function setPhaseTimes('
  says: 'the owner can set new phase times with setPhaseTimes'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  fn: 'owner()(address)'
  is: '0xafe00509c04c5edbe6bd2324f4f7f1c28ce3cd33'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  file: 'punkrot.sol'
  line: 263
  has: 'if (block.timestamp < fcfsStart || block.timestamp >= publicStart) revert FcfsClosed();'
  says: 'mintSigned''s FCFS phase, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0x327c2daa0c780790fe93ac4d1ddc269a57facbfe'
  fn: 'publicStart()(uint256)'
  is: 1781802000
  says: 'the switch mintSigned''s FCFS phase needs is off at the block'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintSigned is shut at the block (fcfsStart() read; punkrot.sol:244); the owner can reopen it with setPhaseTimes (line 184); recovery against the signer, no 1271 selector."
  claims: "33f59d7de6b5efed7b31431cffcab2c7b707dc792876b8c5325276595df4786f"
related: []
---

## What happens

PunkRot's mintSigned checks the stored signer's ECDSA signature, and at the block mintSigned is shut: both signed phases are over, since the public phase began in June 2026. The owner can set new phase times; then a signer that takes real code breaks mintSigned. The signer can be replaced first.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x327c2daa0c780790fe93ac4d1ddc269a57facbfe#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPhaseTimes](https://etherscan.io/address/0x327c2daa0c780790fe93ac4d1ddc269a57facbfe#code) change the signer and reopen mintSigned, which is shut at the block.
- The signer at the block is [0xe564…184a](https://etherscan.io/address/0xe564fabeed2e198db6e41b5c624e9af1f7de184a), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/punkrot.sol, line 275) recovers a signer on line 294 and tests it on line 298 against the signer it keeps in storage (signer() returns 0xe564fabeed2e198db6e41b5c624e9af1f7de184a). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/punkrot.sol, line 200) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: fcfsStart() and publicStart() passed in June 2026, so mintSigned reverts in the GTD phase at line 244 and in the FCFS phase at line 263. The owner, an account without code that has sent transactions, can set new times with setPhaseTimes (line 184); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.

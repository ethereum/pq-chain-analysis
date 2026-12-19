---
id: rayguns-e176a13b-rotate-signer-before-migrating
format: 2
title: 'RayGuns: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The sale is closed. If the owner opens stage two, a signer with real code breaks its mints; it can be replaced first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe176a13b59a6ee59348a417607f2881baad402ea'
  name: RayGuns
  code: verified
  code_url: https://etherscan.io/address/0xe176a13b59a6ee59348a417607f2881baad402ea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6b1c6becd66c04bd509b4c3720193b068643ced1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 34
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe176a13b59a6ee59348a417607f2881baad402ea'
  file: contracts/RayGuns.sol
  line: 178
  has: return (_recover(hash, token) == signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe176a13b59a6ee59348a417607f2881baad402ea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe176a13b59a6ee59348a417607f2881baad402ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe176a13b59a6ee59348a417607f2881baad402ea'
  file: contracts/RayGuns.sol
  line: 54
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stage-condition
  source: '0xe176a13b59a6ee59348a417607f2881baad402ea'
  file: contracts/RayGuns.sol
  line: 138
  has: "require(_state == State.StageTwo, \"claim has not started yet\");"
  says: mintStageTwo, the signed mint, runs only in stage two
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state
  storage: '0xe176a13b59a6ee59348a417607f2881baad402ea'
  slot: 13
  is: '0x000000000000000000000002eced2e374649d777377ed15984288b0c635cac1b'
  says: Slot 13 holds the signer and, above it, the state byte 2 (Closed)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: stage-setter
  source: '0xe176a13b59a6ee59348a417607f2881baad402ea'
  file: contracts/RayGuns.sol
  lines:
  - 62
  - 63
  has: "function setStageTwoOpen() external onlyOwner { _state = State.StageTwo;"
  says: The owner can open stage two
  for:
  - what
  - action
  - evidence-2
  - notes
- id: supply
  call: '0xe176a13b59a6ee59348a417607f2881baad402ea'
  fn: totalSupply()(uint256)
  is: '2748'
  says: 2,748 tokens exist
  for:
  - notes
- id: stage-two-supply
  call: '0xe176a13b59a6ee59348a417607f2881baad402ea'
  fn: stageTwoSupply()(uint256)
  is: '5005'
  says: Stage two allows 5,005, so supply leaves room
  for:
  - notes
- id: owner
  call: '0xe176a13b59a6ee59348a417607f2881baad402ea'
  fn: owner()(address)
  is: '0x6b1c6becd66c04bd509b4c3720193b068643ced1'
  says: The owner can open stage two and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0x6b1c6becd66c04bd509b4c3720193b068643ced1'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x6b1c6becd66c04bd509b4c3720193b068643ced1'
  min: 1
  says: The owner has sent transactions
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintStageTwo needs StageTwo and _verify vs signer (RayGuns.sol:138,178); slot 13 state Closed; owner EOA can setStageTwoOpen/setSigner"
  claims: "66119b474de4819a00cf2024b346ea73cffc28f89115bfbf48963722126c8550"
related: []
---

## What happens

RayGuns' stage-two mint, its only signed function, is closed: the sale state is Closed. The owner can open stage two; then mints need the stored signer's ECDSA token, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mintStageTwo](https://etherscan.io/address/0xe176a13b59a6ee59348a417607f2881baad402ea#code) runs only in stage two and checks an ECDSA token against the stored signer.
- [setStageTwoOpen and setSigner](https://etherscan.io/address/0xe176a13b59a6ee59348a417607f2881baad402ea#code) open stage two and replace the signer; only the owner can call them.
- The sale state is Closed; the owner is [0x6b1c…ced1](https://etherscan.io/address/0x6b1c6becd66c04bd509b4c3720193b068643ced1), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/RayGuns.sol, line 173) recovers a signer on line 178 and tests it on line 178 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/RayGuns.sol, line 54) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: slot 13 packs the signer with the state byte 2 (State.Closed), and mintStageTwo (RayGuns.sol, line 138) needs StageTwo. Supply leaves room (2,748 of stageTwoSupply 5,005). Stage one is a Merkle claim, not this path. The owner, an account without code that has sent transactions, can reopen it with setStageTwoOpen (lines 62-63); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed sale state and how it reopens; migration notice and rating stand.

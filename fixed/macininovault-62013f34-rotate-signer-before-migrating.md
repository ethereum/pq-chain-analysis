---
id: macininovault-62013f34-rotate-signer-before-migrating
format: 2
title: 'MacininoVault: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62013f34f358a5673d1e104f203eeec85adf6b37'
  name: MacininoVault
  code: verified
  code_url: https://etherscan.io/address/0x62013f34f358a5673d1e104f203eeec85adf6b37#code
  copies: 2
  family: 6e00b40a345cdfaa0b047429f8fc3ac7
  upgradeable: 'no'
  admin: '0xd1871d18ca17a41aa9e579f18384e6d047534a19'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x62013f34f358a5673d1e104f203eeec85adf6b37'
  file: src/MacininoVault.sol
  line: 575
  has: address recovered = ECDSA.recover(digest, signature);
  says: execute recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x62013f34f358a5673d1e104f203eeec85adf6b37'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x62013f34f358a5673d1e104f203eeec85adf6b37'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x62013f34f358a5673d1e104f203eeec85adf6b37'
  file: src/MacininoVault.sol
  line: 576
  has: if (!hasRole(SIGNER_ROLE, recovered)) revert InvalidSigner(recovered);
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x62013f34f358a5673d1e104f203eeec85adf6b37'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero-assets
  call: '0x62013f34f358a5673d1e104f203eeec85adf6b37'
  fn: totalAssets()(uint256)
  is: 0
  says: The vault has no deployable assets.
  for: [what, evidence-1, notes]
- id: move-budget
  call: '0x62013f34f358a5673d1e104f203eeec85adf6b37'
  fn: maxMovePerEpochBps()(uint16)
  is: 3500
  says: The movement budget is a fraction of the zero asset value.
  for: [what, evidence-1, notes]
- id: positive-moves
  source: '0x62013f34f358a5673d1e104f203eeec85adf6b37'
  file: src/MacininoVault.sol
  lines: [561, 607]
  has: 'if (m.amount == 0) revert ZeroAmount();'
  says: Signed execution requires a nonempty list of positive moves and checks the budget.
  for: [what, evidence-1, notes]
- id: budget-check
  source: '0x62013f34f358a5673d1e104f203eeec85adf6b37'
  file: src/Guardrails.sol
  lines: [234, 243]
  has: 'if (attempted > cap) revert MaxMovePerEpochExceeded(attempted, cap);'
  says: A zero asset value gives a zero budget, rejecting every positive move.
  for: [what, evidence-1, notes]
- id: assets-source
  source: '0x62013f34f358a5673d1e104f203eeec85adf6b37'
  file: src/MacininoVault.sol
  lines: [719, 752]
  has: 'return _asset.balanceOf(address(this));'
  says: Funding the idle token balance can raise deployable assets and the movement budget.
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires ECDSA recovery and SIGNER_ROLE; grantRole permits replacement. Zero totalAssets blocks positive moves, while added idle assets can restore budget; no duplicate is listed."
  claims: "bf48078d04ee6c2c3e45d37af8b50145c82fb96bd7d03f7cfa4bc6dd50b62d0f"
related: []
---

## What happens

MacininoVault has no deployable assets, so its movement budget blocks signed execution. Funding can restore a positive budget. If execution resumes after a signer moves to real code, EIP-8151 refuses its signatures; EIP-7702 delegation still works. grantRole changes who may sign.

## Evidence

- [execute](https://etherscan.io/address/0x62013f34f358a5673d1e104f203eeec85adf6b37#code) requires positive moves within a budget derived from assets. Zero assets leave no movement budget.
- [grantRole](https://etherscan.io/address/0x62013f34f358a5673d1e104f203eeec85adf6b37#code) changes who may sign.

## Reviewer notes

### Mechanism

execute (src/MacininoVault.sol, line 561) recovers a signer on line 575 and tests it on line 576 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- totalAssets is zero and maxMovePerEpochBps3500. execute requires at least one move, and every move has a positive amount. The budget cap is therefore zero and cannot admit a move. Funding increases available idle and NAV; it does not bypass strategy allowlists, destination caps, cooldowns, executor authorization or signature requirements. This is a replenishable budget, not a permanently exhausted allocation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: guard review finds signed execution blocked by the zero deployable-asset budget.

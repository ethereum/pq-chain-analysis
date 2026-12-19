---
id: vizteamvesting-f3d3ca2d-rotate-signer-before-migrating
format: 2
title: 'VizTeamVesting: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale has closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194'
  name: VizTeamVesting
  code: verified
  code_url: https://etherscan.io/address/0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194#code
  copies: 1
  upgradeable: 'no'
  admin: '0x061ea565e9f78f75947c412e52f054f749b0fd8f'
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
  source: '0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194'
  file: VizTeamVesting.sol
  line: 2033
  has: address _signer = _verify(voucher);
  says: purchaseTokens recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194'
  file: VizTeamVesting.sol
  line: 2035
  has: require(_signer == signer, "Signature invalid");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194'
  file: VizTeamVesting.sol
  line: 1995
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194'
  fn: signer()(address)
  is: '0x0076a35889ac98c5055a5b4adba5480eafb93abc'
  says: The signer it keeps in storage is 0x0076a35889ac98c5055a5b4adba5480eafb93abc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0076a35889ac98c5055a5b4adba5480eafb93abc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194'
  file: 'VizTeamVesting.sol'
  line: 2025
  has: 'require(block.timestamp < presaleCloseTimestamp, "Purchase stage is over");'
  says: 'purchaseTokens reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194'
  fn: 'presaleCloseTimestamp()(uint256)'
  is: 1685545200
  says: 'presaleCloseTimestamp at the block: purchaseTokens is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194'
  file: 'VizTeamVesting.sol'
  lines: [2003, 2004]
  has: 'function setPresaleCloseTimestamp(uint256 _timestamp) external onlyOwner { presaleCloseTimestamp = _timestamp;'
  says: 'the owner can set a later close with setPresaleCloseTimestamp'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194'
  fn: 'owner()(address)'
  is: '0x061ea565e9f78f75947c412e52f054f749b0fd8f'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: purchaseTokens checks an ECDSA signature against the stored signer (lines 2033-2035), there is no 1271 path, the owner can call setSigner (1995), and the signer has no code at the block."
  claims: "f91f5554836cd792566cff96902927cd656c8892a3d82f09c47ce44901d3291e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchaseTokens is shut at the block (VizTeamVesting.sol:2025); the owner can reopen it with setPresaleCloseTimestamp (line 2003)."
  claims: "167412324d6172216fa81793e56b2531517a1570f896c7089fb6a02f82869699"
related: []
---

## What happens

VizTeamVesting's purchaseTokens checks the stored signer's ECDSA signature and is shut at the block: the presale closed in May 2023. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [purchaseTokens](https://etherscan.io/address/0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPresaleCloseTimestamp](https://etherscan.io/address/0xf3d3ca2d0b63b32de512a8a91c1915b4dd1ba194#code) change the signer and reopen purchaseTokens, which is shut at the block.
- The signer at the block is [0x0076…3abc](https://etherscan.io/address/0x0076a35889ac98c5055a5b4adba5480eafb93abc), an account without code.

## Reviewer notes

### Mechanism

purchaseTokens (VizTeamVesting.sol, line 2023) recovers a signer on line 2033 and tests it on line 2035 against the signer it keeps in storage (signer() returns 0x0076a35889ac98c5055a5b4adba5480eafb93abc). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (VizTeamVesting.sol, line 1995) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleCloseTimestamp() is 1685545200 (May 2023), so purchaseTokens reverts at line 2025. The owner, an account without code that has sent transactions, can set a later close with setPresaleCloseTimestamp (line 2003); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.

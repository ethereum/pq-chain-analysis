---
id: amartyagate-dcbd9b0b-rotate-signer-before-migrating
format: 2
title: 'AmartyaGate: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is paused. If the owner sets the presale stage, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca'
  name: AmartyaGate
  code: verified
  code_url: https://etherscan.io/address/0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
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
  source: '0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca'
  file: contracts/project/amartya/AmartyaGate.sol
  line: 140
  has: signer == _verify(_msgSender(), _limit, _signature),
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca'
  file: contracts/project/amartya/AmartyaGate.sol
  line: 220
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca'
  fn: signer()(address)
  is: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
  says: The signer it keeps in storage is 0xf4c363b4acfb4526f236b5b8c5168e080a3128d1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf4c363b4acfb4526f236b5b8c5168e080a3128d1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca'
  file: 'contracts/project/amartya/AmartyaGate.sol'
  line: 134
  has: 'require(stage == Stage.Presale, "STAGE_NMATCH");'
  says: 'presaleMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca'
  fn: 'stage()(uint8)'
  is: 0
  says: 'At the block stage() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca'
  file: 'contracts/project/amartya/AmartyaGate.sol'
  lines:
  - 214
  - 215
  has: 'function setStage(Stage _stage) external onlyOwner {'
  says: 'The owner can set the presale stage with setStage'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca'
  fn: 'owner()(address)'
  is: '0x83739a8ec78f74ed2f1e6256fea391db01f1566f'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presaleMint compares ECDSA.recover with stored signer (line 140), no 1271 selector; owner-only setSigner (line 220) by live EOA owner; signer 0xf4c3\u202628d1 has no code."
  claims: "5dd276d8ec95f374f507117eabd88ec816e49a250cfa55ee6a8ef063b15ef934"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: presaleMint, the signed entry, reverts unless this guard holds; At the block stage() is 0, so the guard fails; The owner can set the presale stage with setStage; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "bc7b0a9398dedc3eb7058b4c2b531b042d08b5b3b04b882a303175d5da0f2549"
related: []
---

## What happens

AmartyaGate checks the signer's ECDSA signature for presale mints, but the sale is paused. The owner can set the presale stage; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presaleMint](https://etherscan.io/address/0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setStage](https://etherscan.io/address/0xdcbd9b0b6c31ff796f3a0eee5fab1372f7d180ca#code) change the signer and set the presale stage, which is paused; only the owner can call them.
- The signer at the block is [0xf4c3…28d1](https://etherscan.io/address/0xf4c363b4acfb4526f236b5b8c5168e080a3128d1), an account without code.

## Reviewer notes

### Mechanism

presaleMint (contracts/project/amartya/AmartyaGate.sol, line 129) recovers a signer on line 140 and tests it on line 140 against the signer it keeps in storage (signer() returns 0xf4c363b4acfb4526f236b5b8c5168e080a3128d1). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/project/amartya/AmartyaGate.sol, line 220) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: stage() is 0, Pause, so presaleMint, the signed entry, reverts at line 134. The owner, an account without code that has sent transactions, can set the presale stage with setStage (line 214); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.

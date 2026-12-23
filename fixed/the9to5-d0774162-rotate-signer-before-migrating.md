---
id: the9to5-d0774162-rotate-signer-before-migrating
format: 2
title: 'The9to5: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Free mints are used up for this stage. If owner or paid mints reach the next, a signer with real code breaks them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  name: The9to5
  code: verified
  code_url: https://etherscan.io/address/0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8b108ae4b969edd33a1496df98f251b726440ca8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setFreeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  file: src/The9to5.sol
  line: 154
  has: address recovered = ECDSA.recover(digest, sig);
  says: mintFree recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  file: src/The9to5.sol
  line: 155
  has: require(recovered == freeSigner, "bad sig");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  file: src/The9to5.sol
  line: 176
  has: function setFreeSigner
  says: setFreeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  fn: freeSigner()(address)
  is: '0xa2e4a54f7e9bc65c77639987e0effa61dc6b9951'
  says: The signer it keeps in storage is 0xa2e4a54f7e9bc65c77639987e0effa61dc6b9951 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa2e4a54f7e9bc65c77639987e0effa61dc6b9951'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  file: 'src/The9to5.sol'
  line: 140
  has: 'require(freeMinted[stage] < FREE_PER_STAGE, "free cap");'
  says: 'mintFree, the signed entry, reverts once the stage''s free mints reach the cap, before the signature'
  for:
  - what
  - justification
  - notes
- id: guard-stage
  source: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  file: 'src/The9to5.sol'
  line: 139
  has: 'require(stage == currentStage(), "wrong stage");'
  says: 'mintFree only takes the current stage'
  for:
  - what
  - notes
- id: guard-state
  call: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  fn: 'freeMinted(uint256)(uint256)'
  args:
  - 7
  is: 59
  says: 'At the block stage 7 has used all 59 free mints, so the guard fails'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-stage-state
  call: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  fn: 'currentStage()(uint256)'
  is: 7
  says: 'At the block the current stage is 7'
  for:
  - what
  - notes
- id: stage-rule
  source: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  file: 'src/The9to5.sol'
  line: 82
  has: 'uint256 s = totalMinted / STAGE_SIZE;'
  says: 'The stage follows totalMinted, 1,111 tokens a stage'
  for:
  - what
  - justification
  - notes
- id: stage-size
  source: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  file: 'src/The9to5.sol'
  line: 19
  has: 'uint256 public constant STAGE_SIZE    = 1111;'
  says: 'A stage is 1,111 tokens, fixed in the code'
  for:
  - what
  - notes
- id: total-minted
  call: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  fn: 'totalMinted()(uint256)'
  is: 8549
  says: 'At the block 8,549 tokens are minted; stage 8 starts at 8,888'
  for:
  - what
  - notes
- id: guard-setter
  source: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  file: 'src/The9to5.sol'
  line: 166
  has: 'function ownerMint(address to, uint256 qty) external onlyOwner {'
  says: 'The owner can mint into the next stage with ownerMint'
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: paid-mint
  source: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  file: 'src/The9to5.sol'
  lines:
  - 106
  - 107
  has: 'function mint(uint256 qty) external payable { require(saleActive, "sale off");'
  says: 'Paid mints run while saleActive is true'
  for:
  - what
  - justification
  - notes
- id: sale-active
  call: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  fn: 'saleActive()(bool)'
  is: true
  says: 'At the block the paid sale is on'
  for:
  - what
  - justification
  - notes
- id: owner
  call: '0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5'
  fn: 'owner()(address)'
  is: '0x8b108ae4b969edd33a1496df98f251b726440ca8'
  says: 'The owner can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0x8b108ae4b969edd33a1496df98f251b726440ca8'
  is: empty
  says: 'The owner is an account without code'
  for:
  - notes
- id: owner-nonce
  nonce: '0x8b108ae4b969edd33a1496df98f251b726440ca8'
  min: 1
  says: 'The owner has sent transactions'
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
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintFree checks freeMinted[stage]<59 for currentStage (7, used up); totalMinted 8,549 and paid mint (saleActive true) may reach 8,888 exactly, as may ownerMint, opening stage 8"
  claims: "4506885c8b84bde6f6dc9f5203de77ce9aef23f18bfc1df60096fbb4ce56a636"
related: []
---

## What happens

The9to5 checks the signer's ECDSA signature for free mints, but this stage's free mints are used up. Owner or paid mints that reach the next stage reopen them; then a signer that takes real code breaks free mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintFree](https://etherscan.io/address/0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setFreeSigner and ownerMint](https://etherscan.io/address/0xd0774162f5dbe3d0fed3f355a2396a57d25a4fe5#code) change the signer and mint toward the next stage, which reopens free mints, used up for this one; only the owner can call them.
- The signer at the block is [0xa2e4…9951](https://etherscan.io/address/0xa2e4a54f7e9bc65c77639987e0effa61dc6b9951), an account without code.

## Reviewer notes

### Mechanism

mintFree (src/The9to5.sol, line 136) recovers a signer on line 154 and tests it on line 155 against the signer it keeps in storage (freeSigner() returns 0xa2e4a54f7e9bc65c77639987e0effa61dc6b9951). Neither isValidSignature selector is in the code, so that account is never asked. setFreeSigner (src/The9to5.sol, line 176) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentStage() is 7 and freeMinted(7) is 59, the cap, so mintFree, the signed entry, reverts at line 140, before the signature; it takes only the current stage (line 139). The stage is totalMinted / 1,111 (line 82) and totalMinted() is 8,549, so stage 8 and its free mints open at 8,888. The owner, an account without code that has sent transactions, can mint there with ownerMint (line 166), and with saleActive() true buyers can with mint (lines 106-107); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.

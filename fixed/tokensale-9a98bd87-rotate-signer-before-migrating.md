---
id: tokensale-9a98bd87-rotate-signer-before-migrating
format: 2
title: 'TokenSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed sales are shut at the block (all stages ended). The owner can add one; then a signer with real code breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  name: TokenSale
  code: verified
  code_url: https://etherscan.io/address/0x9a98bd874ec6994f436f0783bf57001d7ecd212f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee2d2655cab0f48009f011da5c2f5ce02ce824e8'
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
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/Signature.sol
  line: 92
  has: _signatureBuyWithPriceWallet(
  says: checkSignatureBuyWithPrice recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/Signature.sol
  line: 95
  has: _userNonce[user],
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/Signature.sol
  line: 143
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  fn: getSigner()(address)
  is: '0xda406e77d34286e5bd1a1a6226e6a88da34fef3d'
  says: The signer it keeps in storage is 0xda406e77d34286e5bd1a1a6226e6a88da34fef3d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xda406e77d34286e5bd1a1a6226e6a88da34fef3d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: stage-current
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/TokenSaleStages.sol
  line: 191
  has: if (stageId != _getCurrentStageIdRaw()) {
  says: a signed sale call must name the current stage
  for:
  - what
  - notes
- id: stage-cap
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/TokenSaleStages.sol
  line: 196
  has: if (stage.sold >= stage.cap) {
  says: the stage must have tokens left
  for:
  - what
  - notes
- id: stage-start
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/TokenSaleStages.sol
  line: 200
  has: if (stage.startAt == 0) {
  says: the stage must have a start time
  for:
  - what
  - notes
- id: stage-window
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/TokenSaleStages.sol
  line: 206
  has: block.timestamp >= (stage.startAt + stage.duration)
  says: the stage must not have ended
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: stage-guard-1
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/TokenSalePurchase.sol
  line: 172
  has: external thenStageIsActive(stageId) whenNotPaused {
  says: release requires the stage to be active
  for:
  - what
  - evidence-1
  - notes
- id: stage-guard-2
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/TokenSalePurchase.sol
  line: 196
  has: external thenStageIsActive(stageId) whenNotPaused {
  says: releaseTo requires the stage to be active
  for:
  - what
  - evidence-1
  - notes
- id: stage-guard-3
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/TokenSalePurchase.sol
  line: 498
  has: private onlyPaymentToken(token) thenStageIsActive(stageId) whenNotPaused {
  says: the purchase at a signed price requires the stage to be active
  for:
  - what
  - evidence-1
  - notes
- id: sale-state
  call: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  fn: getSaleState()(uint256,uint256,uint256)
  is:
  - 2
  - 2
  - 610894160108837911616064
  says: the sale has 2 stages and stage 2 is current at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: stage-ended
  call: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  fn: getSaleStage(uint256)(bool,uint256,uint256,uint256,uint256,address[],uint256[])
  args:
  - 1
  is:
  - false
  - 1729382400
  - 2764800
  - 61000000000000000000000000000
  - 25739863674017264012641
  - - '0xdac17f958d2ee523a2206206994597c13d831ec7'
    - '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
    - '0x0000000000000000000000000000000000000000'
  - - 77
    - 0
    - 0
  says: the last stage started at 1729382400 and ran for 2764800 seconds, long before the block
  for:
  - what
  - evidence-3
  - notes
- id: release-reverts
  call: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  data: '0xc3c027b10000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x768ff9f2'
  says: a release in the current stage reverts with StageIsNotActive() before any signature is read
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: stage-create
  source: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  file: contracts/utils/TokenSaleStages.sol
  lines:
  - 422
  - 430
  has: function createNextSaleStage( uint256 stageId, bool whitelist, uint256 startAt, uint256 duration, uint256 cap, address[] calldata tokens, uint256[] calldata prices ) external onlyOwner {
  says: the owner can add a new stage
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x9a98bd874ec6994f436f0783bf57001d7ecd212f'
  fn: owner()(address)
  is: '0xee2d2655cab0f48009f011da5c2f5ce02ce824e8'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xee2d2655cab0f48009f011da5c2f5ce02ce824e8'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xee2d2655cab0f48009f011da5c2f5ce02ce824e8'
  min: 1
  says: the owner's account has sent transactions, so it can add a stage
  for:
  - what
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkSignatureBuyWithPrice (Signature.sol:83) checks ECDSA.recover against stored _signer with no 1271 path; onlyOwner setSigner (l.143) replaces it, owner is a live EOA; signer has no code"
  claims: "79271dc99496f823127c913c511ce3e6095a379b8dad4765b6e9f672b08c43e9"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signature.sol:158-185 compares ECDSA recovery to _signer with no 1271 path; thenStageIsActive gates all signed calls, both stages ended at the block; onlyOwner setSigner/createNextSaleStage"
  claims: "b5ceb06786dbe14d5218e50e36e38e1ebe62121baa081f1dcba47fb978e6e6d9"
related: []
---

## What happens

TokenSale checks the stored signer's ECDSA signature for signed purchases and releases, but they are shut at the block: its sale stages have all ended. The owner can add a new stage; then a signer that takes real code breaks them. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [Signed purchases and releases](https://etherscan.io/address/0x9a98bd874ec6994f436f0783bf57001d7ecd212f#code) require an active sale stage, then recover the signature with ECDSA against the stored signer.
- [createNextSaleStage and setSigner](https://etherscan.io/address/0x9a98bd874ec6994f436f0783bf57001d7ecd212f#code) add a stage and replace the signer; only the owner can call them.
- At the block both of its sale stages have ended; the owner is [0xee2d…24e8](https://etherscan.io/address/0xee2d2655cab0f48009f011da5c2f5ce02ce824e8), an account without code.

## Reviewer notes

### Mechanism

checkSignatureBuyWithPrice (contracts/utils/Signature.sol, line 83) recovers a signer on line 92 and tests it on line 95 against the signer it keeps in storage (getSigner() returns 0xda406e77d34286e5bd1a1a6226e6a88da34fef3d). Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/utils/Signature.sol, line 302) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: every signed call (TokenSalePurchase.sol, line 172, line 196, line 498) requires the named stage to be current, started, not sold out and not ended (TokenSaleStages.sol, lines 191-206). At the block getSaleState() gives 2 stages with current stage 2: stage 1, the last, ended long before the block, and stage 2 does not exist; a release there reverts with StageIsNotActive(). The owner, an account without code that has sent transactions, can add a stage with createNextSaleStage (line 422); the path is not closed for good.
- Ruled out: No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states that all sale stages have ended and the owner's way to add one; migration notice and rating stand.

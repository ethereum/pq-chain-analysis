---
id: tokensale-05beb3e8-rotate-signer-before-migrating
format: 2
title: 'TokenSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signed sales are shut at the block (no active stage). The owner can reopen; then a signer with real code breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  name: TokenSale
  code: verified
  code_url: https://etherscan.io/address/0x05beb3e8eef142c659b0e2081f9cf734636df1c6#code
  copies: 9
  family: d321114f6deced315ec991f585e22ee6
  upgradeable: 'no'
  admin: '0xcf7eec61170f0441cf4c13a2b1e85b9f39c602a9'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  file: contracts/utils/Signature.sol
  line: 92
  has: _signatureBuyWithPriceWallet(
  says: checkSignatureBuyWithPrice recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  file: contracts/utils/Signature.sol
  line: 95
  has: _userNonce[user],
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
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
  call: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  fn: getSigner()(address)
  is: '0xcf7eec61170f0441cf4c13a2b1e85b9f39c602a9'
  says: The signer it keeps in storage is 0xcf7eec61170f0441cf4c13a2b1e85b9f39c602a9 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xcf7eec61170f0441cf4c13a2b1e85b9f39c602a9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: stage-current
  source: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  file: contracts/utils/TokenSaleStages.sol
  line: 193
  has: if (stageId != _getCurrentStageIdRaw()) {
  says: a signed sale call must name the current stage
  for:
  - what
  - notes
- id: stage-cap
  source: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  file: contracts/utils/TokenSaleStages.sol
  line: 198
  has: if (stage.sold >= stage.cap) {
  says: the stage must have tokens left
  for:
  - what
  - notes
- id: stage-start
  source: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  file: contracts/utils/TokenSaleStages.sol
  line: 202
  has: if (stage.startAt == 0) {
  says: the stage must have a start time
  for:
  - what
  - notes
- id: stage-window
  source: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  file: contracts/utils/TokenSaleStages.sol
  line: 208
  has: block.timestamp >= (stage.startAt + stage.duration)
  says: the stage must not have ended
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: stage-guard-1
  source: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  file: contracts/utils/TokenSalePurchase.sol
  line: 169
  has: external thenStageIsActive(stageId) whenNotPaused {
  says: release requires the stage to be active
  for:
  - what
  - evidence-1
  - notes
- id: stage-guard-2
  source: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  file: contracts/utils/TokenSalePurchase.sol
  line: 473
  has: private onlyPaymentToken(token) thenStageIsActive(stageId) whenNotPaused {
  says: the purchase at a signed price requires the stage to be active
  for:
  - what
  - evidence-1
  - notes
- id: sale-state
  call: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  fn: getSaleState()(uint256,uint256,uint256)
  is:
  - 5
  - 3
  - 2550000000000000000000
  says: the sale has 5 stages and stage 3 is current at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: stage-ended
  call: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  fn: getSaleStage(uint256)(bool,uint256,uint256,uint256,uint256,address[],uint256[])
  args:
  - 2
  is:
  - false
  - 1727791200
  - 172800
  - 37500000000000000000000
  - 0
  - - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - - 26670
  says: stage 2 started at 1727791200 and ran for 172800 seconds, long before the block
  for:
  - what
  - evidence-3
  - notes
- id: stage-next
  call: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  fn: getSaleStage(uint256)(bool,uint256,uint256,uint256,uint256,address[],uint256[])
  args:
  - 3
  is:
  - false
  - 0
  - 25200
  - 108000000000000000000000
  - 0
  - - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - - 46670
  says: stage 3 has no start time, so it can only take the end of stage 2, which is past
  for:
  - what
  - notes
- id: release-reverts
  call: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  data: '0xc3c027b10000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x768ff9f2'
  says: a release in the current stage reverts with StageIsNotActive() before any signature is read
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: stage-setter
  source: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  file: contracts/utils/TokenSaleStages.sol
  lines:
  - 486
  - 494
  has: function updateSaleStage( uint256 stageId, bool whitelist, uint256 startAt, uint256 duration, uint256 cap, address[] memory tokens, uint256[] memory prices ) external stageExists(stageId) onlyOwner {
  says: the owner can reschedule an existing stage
  for:
  - what
  - action
  - evidence-2
  - notes
- id: stage-create
  source: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  file: contracts/utils/TokenSaleStages.sol
  lines:
  - 424
  - 432
  has: function createNextSaleStage( uint256 stageId, bool whitelist, uint256 startAt, uint256 duration, uint256 cap, address[] calldata tokens, uint256[] calldata prices ) external onlyOwner {
  says: the owner can add a new stage
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x05beb3e8eef142c659b0e2081f9cf734636df1c6'
  fn: owner()(address)
  is: '0xcf7eec61170f0441cf4c13a2b1e85b9f39c602a9'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xcf7eec61170f0441cf4c13a2b1e85b9f39c602a9'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xcf7eec61170f0441cf4c13a2b1e85b9f39c602a9'
  min: 1
  says: the owner's account has sent transactions, so it can add or reschedule a stage
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release and buyWithPrice need thenStageIsActive, then ECDSA.recover != _signer (Signature.sol:179,213); stage 3 is shut (release reverts), owner=signer is live and has setSigner/updateSaleStage"
  claims: "6168d431022604b83039ebe216c659065b5740e2a5007f99b97119a1867e401b"
related: []
---

## What happens

TokenSale checks the stored signer's ECDSA signature for signed purchases and releases, but they are shut at the block: no sale stage is active. The owner can add or reschedule a stage; then a signer that takes real code breaks them. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [Signed purchases and releases](https://etherscan.io/address/0x05beb3e8eef142c659b0e2081f9cf734636df1c6#code) require an active sale stage, then recover the signature with ECDSA against the stored signer.
- [createNextSaleStage, updateSaleStage and setSigner](https://etherscan.io/address/0x05beb3e8eef142c659b0e2081f9cf734636df1c6#code) add or reschedule a stage and replace the signer; only the owner can call them.
- At the block the current stage has no start time and the one before it ended long ago; the owner is [0xcf7e…02a9](https://etherscan.io/address/0xcf7eec61170f0441cf4c13a2b1e85b9f39c602a9), an account without code.

## Reviewer notes

### Mechanism

checkSignatureBuyWithPrice (contracts/utils/Signature.sol, line 83) recovers a signer on line 92 and tests it on line 95 against the signer it keeps in storage (getSigner() returns 0xcf7eec61170f0441cf4c13a2b1e85b9f39c602a9). Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/utils/Signature.sol, line 302) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: every signed call (TokenSalePurchase.sol, line 169, line 473) requires the named stage to be current, started, not sold out and not ended (TokenSaleStages.sol, lines 193-208). At the block getSaleState() gives 5 stages with stage 3 current; stage 2 ended long before the block and stage 3 has no start time, so it would start at the end of stage 2, also past; a release there reverts with StageIsNotActive(). The owner, an account without code that has sent transactions, can add a stage with createNextSaleStage (line 424) or reschedule one with updateSaleStage (line 486); the path is not closed for good.
- Ruled out: No signature recovery by this address is on record; 0 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states that no sale stage is active and the owner's way to add or reschedule one; migration notice and rating stand.

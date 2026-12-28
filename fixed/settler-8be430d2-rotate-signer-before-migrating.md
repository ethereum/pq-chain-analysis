---
id: settler-8be430d2-rotate-signer-before-migrating
format: 2
title: Mimic settler refuses validators and signers whose accounts move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator or proposal-signer account takes real code; the controller's owner can
  allow new keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8be430d29a2c5692f9345a28506b849c6a99edaa'
  name: Settler
  project: mimic
  code: verified
  code_url: https://etherscan.io/address/0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce#code
  proxy_of: '0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce'
  copies: 1
  upgradeable: 'yes'
  admin: '0xff7723f03958b0e457b132657849b62811d53ae3'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Allow new keys with setAllowedValidators and setAllowedProposalSigners before any validator or proposal
  signer moves to real code.
evidence_level: source
checks:
- id: team
  source: '0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce'
  file: contracts/Settler.sol
  line: 95
  has: __EIP712_init('Mimic Protocol Settler', '1');
  says: the settler's own EIP-712 domain names Mimic Protocol
  for:
  - project
  - what
- id: val-rec
  source: '0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce'
  file: contracts/Settler.sol
  line: 469
  has: address validator = ECDSA.recover(typedDataHash, intent.validations[i]);
  says: each validation is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: val-cmp
  source: '0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce'
  file: contracts/Settler.sol
  lines:
  - 474
  - 475
  has: bool isValidatorNotAllowed = !IController(controller).isValidatorAllowed(validator); if (isValidatorNotAllowed)
    revert SettlerValidatorNotAllowed(validator);
  says: a recovered validator not in the controller's list makes the execution revert
  for:
  - evidence-1
  - what
- id: minv
  source: '0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce'
  file: contracts/Settler.sol
  lines:
  - 458
  - 463
  has: uint8 minValidations = IController(controller).minValidations();
  says: the number of validations required comes from the controller
  for:
  - what
- id: minv-call
  call: '0x6002825babc837776a08799404fa55f15dceda6b'
  fn: minValidations()(uint8)
  is: 1
  says: the controller requires at least one validation at the block
  for:
  - what
- id: sig-rec
  source: '0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce'
  file: contracts/Settler.sol
  line: 478
  has: address signer = ECDSA.recover(_hashTypedDataV4(proposal.hash(intent, _msgSender())), signature);
  says: the proposal signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: sig-cmp
  source: '0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce'
  file: contracts/Settler.sol
  lines:
  - 479
  - 480
  has: bool isProposalSignerNotAllowed = !IController(controller).isProposalSignerAllowed(signer) && !simulated;
    if (isProposalSignerNotAllowed) revert SettlerProposalSignerNotAllowed(signer);
  says: a recovered proposal signer not in the controller's list makes a real execution revert
  for:
  - evidence-1
  - what
- id: ctrl
  call: '0x8be430d29a2c5692f9345a28506b849c6a99edaa'
  fn: controller()(address)
  is: '0x6002825babc837776a08799404fa55f15dceda6b'
  says: this settler uses controller 0x6002825b
  for:
  - action
  - evidence-2
  - what
- id: rot-v
  source: '0x6002825babc837776a08799404fa55f15dceda6b'
  file: contracts/Controller.sol
  lines:
  - 100
  - 103
  has: function setAllowedValidators(address[] memory validators, bool[] memory alloweds) external override onlyOwner
    {
  says: the controller's owner adds and removes validators
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rot-p
  source: '0x6002825babc837776a08799404fa55f15dceda6b'
  file: contracts/Controller.sol
  lines:
  - 90
  - 93
  has: function setAllowedProposalSigners(address[] memory signers, bool[] memory alloweds) external override onlyOwner
    {
  says: the controller's owner adds and removes proposal signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctrl-owner
  call: '0x6002825babc837776a08799404fa55f15dceda6b'
  fn: owner()(address)
  is: '0x3a0ce8115b4913f42c4928d6bc3f554e9a81468b'
  says: the controller's owner is 0x3a0ce811
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x3a0ce8115b4913f42c4928d6bc3f554e9a81468b'
  is: 48
  says: the controller's owner is a live account that has sent 48 transactions
  for:
  - action
  - justification
- id: val-allowed
  call: '0x6002825babc837776a08799404fa55f15dceda6b'
  fn: isValidatorAllowed(address)(bool)
  args:
  - '0xc76b16fa2fa75d93e08099dc16413d9a083404a1'
  is: true
  says: 0xc76b16fa is an allowed validator at the block
  for:
  - justification
- id: val-code
  code: '0xc76b16fa2fa75d93e08099dc16413d9a083404a1'
  is: empty
  says: the allowed validator 0xc76b16fa has no code at the block
  for:
  - justification
- id: ps-allowed
  call: '0x6002825babc837776a08799404fa55f15dceda6b'
  fn: isProposalSignerAllowed(address)(bool)
  args:
  - '0x3f4c47e37a94caee31d0b585f54f3ffa1f2294c9'
  is: true
  says: 0x3f4c47e3 is an allowed proposal signer at the block
  for:
  - justification
- id: ps-code
  code: '0x3f4c47e37a94caee31d0b585f54f3ffa1f2294c9'
  is: empty
  says: the allowed proposal signer 0x3f4c47e3 has no code at the block
  for:
  - justification
- id: whose-swap
  source: '0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce'
  file: contracts/Settler.sol
  line: 309
  has: _transferFrom(tokenIn.token, operation.user, swapProposal.executor, tokenIn.amount, isSmartAccount);
  says: an executed swap moves the user's own tokens
  for:
  - whose
- id: whose-pull
  source: '0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce'
  file: contracts/Settler.sol
  line: 667
  has: IERC20(token).safeTransferFrom(from, to, amount);
  says: tokens are pulled from the user's account at execution
  for:
  - whose
- id: use-tx
  tx: '0x021d7df23931c51a4fda0bfb3b3a6299101e11aef3f8161041e407a8f240c87d'
  to: '0x8be430d29a2c5692f9345a28506b849c6a99edaa'
  ok: true
  says: a settlement through this address succeeded shortly before the block
  for:
  - evidence-3
- id: use-logs
  logs: '0x8be430d29a2c5692f9345a28506b849c6a99edaa'
  topic: '0x7b1bcf1ccf901a11589afff5504d59fd0a53780eed2a952adade0348985139e0'
  from: 26437000
  count: 2
  says: two proposals were executed here in the 2,000 blocks to the block
  for:
  - evidence-3
- id: safeguard-1271
  source: '0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce'
  file: contracts/Settler.sol
  lines:
  - 710
  - 714
  has: return SignatureChecker.isValidERC1271SignatureNow(user, hash, signature);
  says: safeguard signatures fall back to ERC-1271 for users whose accounts have code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8be430d2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Mimic Settler proxy: intents execute only with ECDSA signatures from validators and a proposal signer
    listed by controller 0x6002825b (recovered at Settler.sol lines 469 and 478; ERC-1271 only for user safeguards);
    the controller''s owner 0x3a0ce811, a live codeless account, can replace both lists. Two proposals executed
    in the last 2,000 blocks, so the path is live. INFORMATIONAL PQ-17, project mimic. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateIntent (Settler.sol:469-480) ECDSA-recovers validators and proposal signer against controller lists the live owner sets (Controller.sol:90-103); path in use (tx 0x021d7df2)"
  claims: "9054daf3b7029ef3119eb4681bd30d1ea1390847bea5beabcb1a4c6a2378db6d"
related: []
---

## What happens

Mimic's settler executes users' intents only when allowed validators and an allowed proposal signer sign them with ECDSA; the controller's owner keeps both lists. A validator or proposal signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [_validateIntent](https://etherscan.io/address/0x4773878c6cb3a1318a8c8d97edab3cc38320e9ce#code) recovers each validation and the proposal signature with ECDSA and checks the controller's allow lists.
- The [controller](https://etherscan.io/address/0x6002825babc837776a08799404fa55f15dceda6b#code)'s owner replaces these keys with setAllowedValidators and setAllowedProposalSigners.
- [A settlement](https://etherscan.io/tx/0x021d7df23931c51a4fda0bfb3b3a6299101e11aef3f8161041e407a8f240c87d) through this address succeeds with these checks.

## Reviewer notes

### Mechanism

The proxy runs Settler (implementation 0x4773878c). execute (onlySolver) calls _validateIntent, which reads minValidations from the controller (1 at the block) and requires at least that many validations (lines 458-463). Each validation is recovered with ECDSA.recover over the EIP-712 Validation(intent hash) digest (line 469) and must be in the controller's isValidatorAllowed list (lines 474-475). The proposal signature is recovered with ECDSA.recover over the proposal hash bound to the solver (line 478) and must be in isProposalSignerAllowed (lines 479-480; skipped only in simulate, which always reverts). The controller 0x6002825b is not a proxy; its owner 0x3a0ce811, a plain account with 48 sent transactions, sets both lists with setAllowedValidators and setAllowedProposalSigners (Controller.sol lines 90-103). Recovering the signatures of transaction 0x021d7df2 off-chain gives validator 0xc76b16fa and proposal signer 0x3f4c47e3; both are allowed at the block and are accounts without code that never sent a transaction (off-chain signing keys).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for validators or proposal signers: _validateIntent has none (lines 465-480); only ECDSA.recover.
- Ruled out: a break with nobody migrating: the validator and proposal signer seen in use have no code at the block, and OpenZeppelin ECDSA.recover forwards all gas to the precompile.
- Ruled out: setSafeguardWithSignature: a user whose account has code falls back to ERC-1271 (lines 710-714), and setSafeguard is a direct call; no notice there.
- Ruled out: a direct path around the signatures: execute and simulate both run _validateIntent; the owner could lower minValidations to 0 but the proposal signer check stays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass probed setSafeguardWithSignature, a user-safeguard function this card already rules out as unrelated to its validator/proposal-signer finding; the actual replacing calls, the controller's setAllowedValidators and setAllowedProposalSigners, are onlyOwner. Holds.

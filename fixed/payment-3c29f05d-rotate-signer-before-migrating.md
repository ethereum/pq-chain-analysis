---
id: payment-3c29f05d-rotate-signer-before-migrating
format: 2
title: 'Payment: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract holds no AITECH at the block, so withdraw is shut. After a deposit, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  name: Payment
  code: verified
  code_url: https://etherscan.io/address/0x3c29f05d6eb1f4724552318755209ac65fae4719#code
  copies: 1
  upgradeable: 'no'
  admin: '0x450c565581207927bb2c8a99e25fd70924d3dce9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWithdrawSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  file: project/contracts/Payment.sol
  line: 478
  has: return ECDSA.recover(digest, signature) == withdrawSigner();
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  file: project/contracts/Payment.sol
  line: 178
  has: function setWithdrawSigner
  says: setWithdrawSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  fn: withdrawSigner()(address)
  is: '0xd851edca623472854584d0a6f9b9c65a8c2f5d19'
  says: The signer it keeps in storage is 0xd851edca623472854584d0a6f9b9c65a8c2f5d19 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd851edca623472854584d0a6f9b9c65a8c2f5d19'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  file: 'project/contracts/Payment.sol'
  lines: [587, 588]
  has: 'SafeERC20.safeTransfer(_aitechToken, _feeWallet, feeAmount); SafeERC20.safeTransfer(_aitechToken, to, transferAmount);'
  says: 'a withdraw in AITECH pays the fee and the amount out of the contract''s own balance, after the signature check'
  for: [what, justification, notes]
- id: shut-condition-2
  source: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  file: 'project/contracts/Payment.sol'
  line: 549
  has: 'uint256 _amountIn = _router.exactOutputSingle(params);'
  says: 'a withdraw in another token swaps the contract''s AITECH through the router it approved'
  for: [what, justification, notes]
- id: shut-flag-token
  call: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  fn: 'getAiTechToken()(address)'
  is: '0x3e76dd57e649a263a532cc9bcc58b32a065fb2a4'
  says: 'the token it pays from is 0x3e76dd57e649a263a532cc9bcc58b32a065fb2a4'
  for: [what, evidence-1, notes]
- id: shut-flag
  call: '0x3e76dd57e649a263a532cc9bcc58b32a065fb2a4'
  fn: 'balanceOf(address)(uint256)'
  args: ['0x3c29f05d6eb1f4724552318755209ac65fae4719']
  is: 0
  says: 'the contract holds none of that token at the block: withdraw is shut'
  for: [what, evidence-1, notes]
- id: shut-setter
  source: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  file: 'project/contracts/Payment.sol'
  lines: [414, 419]
  has: 'SafeERC20.safeTransferFrom( _aitechToken, msg.sender, address(this), transferAmount );'
  says: 'deposit moves a holder''s tokens into the contract'
  for: [what, evidence-1, notes]
- id: shut-holder
  call: '0x3e76dd57e649a263a532cc9bcc58b32a065fb2a4'
  fn: 'balanceOf(address)(uint256)'
  args: ['0x1a9d699aee3a56ca49d0cc3b542ae3a37885a3e1']
  is: 21902785478303603641268440
  says: 'holders of the token exist: this account, which received it in the last 2,000 blocks, holds about 21.9 million at the block'
  for: [what, evidence-1, notes]
- id: shut-holder-code
  code: '0x1a9d699aee3a56ca49d0cc3b542ae3a37885a3e1'
  is: empty
  says: 'that holder is an account without code, so it can approve and call deposit itself'
  for: [what, evidence-1, notes]
- id: shut-setter-pause
  source: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  file: 'project/contracts/Payment.sol'
  lines: [387, 389]
  has: 'function deposit(uint256 amountAITECH, bytes memory extraData) external { if (_isPaused) { revert ContractIsPaused();'
  says: 'anyone can deposit while the contract is not paused'
  for: [what, evidence-1, notes]
- id: shut-pause
  call: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  fn: 'isPaused()(bool)'
  is: false
  says: 'the contract is not paused at the block: deposit is open'
  for: [what, evidence-1, notes]
- id: shut-pause-setter
  source: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  file: 'project/contracts/Payment.sol'
  lines: [377, 378]
  has: 'function setPaused(bool paused) external virtual onlyOwner { _isPaused = paused;'
  says: 'only the owner can pause or unpause'
  for: [what, notes]
- id: shut-owner
  call: '0x3c29f05d6eb1f4724552318755209ac65fae4719'
  fn: 'owner()(address)'
  is: '0x450c565581207927bb2c8a99e25fd70924d3dce9'
  says: 'the owner is 0x450c565581207927bb2c8a99e25fd70924d3dce9'
  for: [what, notes]
- id: shut-owner-code
  code: '0x450c565581207927bb2c8a99e25fd70924d3dce9'
  is: empty
  says: 'the owner is an account without code'
  for: [what, notes]
- id: shut-owner-nonce
  nonce: '0x450c565581207927bb2c8a99e25fd70924d3dce9'
  is: 0
  says: 'the owner has never sent a transaction: a key presumed live'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Payment.sol:478 compares ECDSA.recover with stored withdrawSigner (code-less 0xd851\u2026), no 1271 selectors; owner-only setWithdrawSigner (line 178) can rotate it."
  claims: "57dd1878b6ead47c1cdb1ec86e50d5959c3b2ade92556a12be9bcf7f293529d5"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw checks only ECDSA.recover == withdrawSigner (Payment.sol:478, no 1271 selector), signer 0xd851 has no code, owner-only setWithdrawSigner (:178) replaces it"
  claims: "03b03dd73c2420ee49a44e06001f0f3418f9d5dcc31ce6dab23d980de1aec0f4"
related: []
---

## What happens

Payment's withdraw checks the stored signer's ECDSA signature; at the block it is shut, as the contract holds no AITECH. A holder's deposit refills it while the owner keeps it unpaused; then a signer with real code breaks withdraw. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x3c29f05d6eb1f4724552318755209ac65fae4719#code) checks an ECDSA signature against the stored signer and never asks that account; withdraw pays from a balance that is empty at the block until someone calls [deposit](https://etherscan.io/address/0x3c29f05d6eb1f4724552318755209ac65fae4719#code).
- [setWithdrawSigner](https://etherscan.io/address/0x3c29f05d6eb1f4724552318755209ac65fae4719#code) changes the signer; only the owner can call it.
- The signer at the block is [0xd851…5d19](https://etherscan.io/address/0xd851edca623472854584d0a6f9b9c65a8c2f5d19), an account without code.

## Reviewer notes

### Mechanism

verifySignature (project/contracts/Payment.sol, line 474) recovers a signer on line 478 and tests it on line 478 against the signer it keeps in storage (withdrawSigner() returns 0xd851edca623472854584d0a6f9b9c65a8c2f5d19). Neither isValidSignature selector is in the code, so that account is never asked. setWithdrawSigner (project/contracts/Payment.sol, line 178) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: every signed withdraw pays out of the contract's own AITECH (getAiTechToken() is 0x3e76…b2a4), directly (lines 587-588) or through the router's swap (line 549), and the contract's balance of it is 0 at the block, so withdraw reverts after the signature check. Any holder can refill it with deposit (line 414) while isPaused() is false (line 388). The owner, an account without code that has never sent a transaction, can pause or unpause with setPaused (line 377). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.

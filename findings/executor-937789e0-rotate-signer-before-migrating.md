---
id: executor-937789e0-rotate-signer-before-migrating
format: 2
title: Flash-loan executor stops running plans for signers who move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the governance Safe can add a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  name: Executor
  code: verified
  code_url: https://etherscan.io/address/0x937789e0bfdf7c8671cd1d92886907c9b70a1156#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new plain EOA signer with addSigners and revoke the old one before any signer moves its account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  file: src/execution/FlashLoanHandler.sol
  line: 33
  has: address signer = _recoverIntentSigner(intent, signature);
  says: executeAaveFlashloan takes its signer from the intent's signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  file: src/core/SignatureVerifier.sol
  line: 57
  has: signer = ECDSA.recover(_intentDigest(intent), signature);
  says: the intent signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  file: src/execution/FlashLoanHandler.sol
  line: 34
  has: if (!allowedSigners[signer]) revert IExecutor.UnauthorizedSigner();
  says: the recovered address must be on the stored allow-list
  for:
  - evidence-1
  - what
- id: sender
  source: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  file: src/execution/FlashLoanHandler.sol
  line: 35
  has: if (msg.sender != signer) revert IExecutor.SignerCallerMismatch(msg.sender, signer);
  says: the signer must also send the transaction
  for:
  - evidence-1
  - what
- id: add
  source: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  file: src/management/AdminFunctions.sol
  lines:
  - 27
  - 31
  has: function addSigners(address[] calldata signers) external onlyGovernance {
  says: governance adds signers to the allow-list
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  file: src/management/AdminFunctions.sol
  lines:
  - 46
  - 58
  has: allowedSigners[signer] = false;
  says: governance removes signers from the allow-list
  for:
  - action
  - evidence-2
- id: nocode
  source: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  file: src/management/AdminFunctions.sol
  line: 78
  has: signer.code.length != 0
  says: a new signer must have no code at all
  for:
  - action
- id: gov
  source: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  file: src/core/ExecutorBase.sol
  line: 27
  has: if (msg.sender != governanceSafe) revert IExecutor.Unauthorized();
  says: only the governance Safe calls the signer setters
  for:
  - action
  - evidence-2
  - justification
- id: govsafe
  call: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  fn: governanceSafe()(address)
  is: '0xd8c09ce24aad26d3c623e2691a3d6a037c33b433'
  says: the governance Safe at the block
  for:
  - action
  - evidence-2
  - justification
- id: owners
  call: '0xd8c09ce24aad26d3c623e2691a3d6a037c33b433'
  fn: getOwners()(address[])
  is:
  - '0x98b88e6e33d4f3d24b11fe3483eb1713449a261e'
  - '0xb0dece31a756087dc159df7f471ffe0137162e35'
  - '0x0a719d6d62f6a5de9264a2e930f868cc09f3f280'
  says: the governance Safe has three owners
  for:
  - evidence-2
- id: threshold
  call: '0xd8c09ce24aad26d3c623e2691a3d6a037c33b433'
  fn: getThreshold()(uint256)
  is: 2
  says: two of them must approve
  for:
  - evidence-2
- id: paused
  call: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  fn: paused()(bool)
  is: false
  says: the executor is not paused at the block
  for:
  - what
- id: signer
  call: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  fn: getAllowlistStatus(address)(bool)
  args:
  - '0x4f0191fbf7189829eab3c21c69b86f1322a57bec'
  is: true
  says: the signer set at deployment is allow-listed at the block
  for:
  - notes
- id: signer-code
  code: '0x4f0191fbf7189829eab3c21c69b86f1322a57bec'
  is: empty
  says: that signer has no code
  for:
  - notes
- id: signer-nonce
  call: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  fn: nonces(address)(uint256)
  args:
  - '0x4f0191fbf7189829eab3c21c69b86f1322a57bec'
  is: 0
  says: that signer has not run a plan
  for:
  - notes
- id: signer-sent
  nonce: '0x4f0191fbf7189829eab3c21c69b86f1322a57bec'
  is: 0
  says: that signer has sent no transaction
  for:
  - notes
- id: deploy
  logs: '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  topic: '0xb7f50575f77831e2c898d15b3fac1c14fb7fcf3e325b163f3a7488d37ff96bb2'
  from: 25703020
  to: 25703020
  count: 1
  has: 4f0191fbf7189829eab3c21c69b86f1322a57bec
  says: the deployment allow-listed signer 0x4f01…7bec
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  is: 0
  says: the executor holds no ETH
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  is: 0
  says: the executor holds no WETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  is: 0
  says: the executor holds no USDC
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x937789e0bfdf7c8671cd1d92886907c9b70a1156'
  is: 0
  says: the executor holds no USDT
  for:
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
- who: r-937789e0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: this flash-loan Executor runs a plan only on a plain ECDSA signature from
    an allow-listed signer that also sends it (no ERC-1271); the governance Safe can add a new signer.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeAaveFlashloan needs an ECDSA-recovered allow-listed signer as sender (FlashLoanHandler.sol:33-35); only the 2-of-3 governance Safe edits signers; node reads match"
  claims: "2bbfff234a00be9897b6ef5255f9090af80e26cb5ef37aa3820ccdada0abf65c"
related: []
---

## What happens

This flash-loan executor runs a trading plan only when an allow-listed signer signs it with ECDSA and sends the transaction itself. A signer whose account takes real code no longer recovers and cannot run plans; an EIP-7702 delegation keeps working. At the block it is not paused.

## Evidence

- [executeAaveFlashloan](https://etherscan.io/address/0x937789e0bfdf7c8671cd1d92886907c9b70a1156#code) recovers the signer with ECDSA, requires it on the allow-list and requires it to be the sender.
- Its [governance Safe](https://etherscan.io/address/0xd8c09ce24aad26d3c623e2691a3d6a037c33b433) (2 of 3 owners) adds signers with addSigners and removes them with revokeSigners.

## Reviewer notes

### Mechanism

executeAaveFlashloan (FlashLoanHandler.sol, lines 21-82) validates the plan, then _recoverIntentSigner (SignatureVerifier.sol, lines 51-59) recovers the EIP-712 intent signer with OpenZeppelin ECDSA.recover. Line 34 requires allowedSigners[signer], line 35 requires msg.sender == signer, line 36 the signer's nonce. There is no ERC-1271 branch. The signer list is changed only by the immutable governanceSafe (onlyGovernance, ExecutorBase.sol line 27): addSigners (AdminFunctions.sol line 27) and revokeSigners (line 46). _validateSigner (line 78) refuses any new signer with code, so a replacement must be a plain EOA without an EIP-7702 delegation. At block 26,438,999 the governance Safe 0xd8c0…b433 is a Safe 1.4.1 with 3 owners and threshold 2; the contract is not paused, holds no ETH and no WETH, USDC or USDT (its three protected tokens). The signer set at deployment, 0x4f01…7bec, is allow-listed, has no code, has sent no transaction and its executor nonce is 0, so it has not run a plan.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch that would let a signer with code count: executeAaveFlashloan has none (FlashLoanHandler.sol lines 33-36).
- Ruled out: a direct path without a signature: the sender must also be the recovered signer (line 35), and no other function runs a plan.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas (ECDSA.sol line 190), so nothing breaks under the change with nobody migrating.
- Ruled out: a proxy: the tool found no proxy slots; the address runs its own code, and its signer list was first set at block 25,703,020.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

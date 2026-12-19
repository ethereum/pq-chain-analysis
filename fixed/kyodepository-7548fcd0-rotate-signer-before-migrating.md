---
id: kyodepository-7548fcd0-rotate-signer-before-migrating
format: 2
title: KyoDepository's settlement signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner, the same account, can then add a
  new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  name: KyoDepository
  code: verified
  code_url: https://etherscan.io/address/0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
value:
  usd: 10458
  basis: held
activity:
  txs_90d: 18067
impact: liveness
action: Add a new settlement signer with setSettlementSigner and remove 0x7b99bed4…d3a3 before that account takes
  real code.
evidence_level: executed
checks:
- id: router-only
  source: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  file: KyoDepository.sol
  line: 220
  has: external onlySettlementRouter whenNotPaused nonReentrant {
  says: withdraw runs only when the stored router calls it
  for:
  - what
- id: recover
  source: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  file: KyoDepository.sol
  line: 304
  has: return ecrecover(digest, v, r, s);
  says: the withdrawal signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: signer-check
  source: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  file: KyoDepository.sol
  lines:
  - 234
  - 236
  has: if (!settlementSigners[signer]) revert InvalidSigner();
  says: the recovered address must be a stored settlement signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  file: KyoDepository.sol
  lines:
  - 148
  - 168
  has: function setSettlementSigner(address signer, bool allowed) external onlyOwner {
  says: the owner adds or removes settlement signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-eoa
  source: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  file: KyoDepository.sol
  line: 150
  has: if (signer.code.length != 0) revert SignerMustBeEOA();
  says: a new signer must be an account without code
  for:
  - action
- id: signer
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: settlementSigners(address)(bool)
  args:
  - '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: true
  says: 0x7b99bed4...d3a3 is a settlement signer
  for:
  - action
  - justification
  - what
- id: count
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: settlementSignerCount()(uint256)
  is: '1'
  says: one settlement signer is set
  for:
  - what
- id: owner
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: owner()(address)
  is: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  says: the owner is the same account as the signer
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 42
  says: the signer and owner has nonce 42, a live key
  for:
  - notes
- id: router
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: settlementRouter()(address)
  is: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  says: the stored router is 0xdd17d921...ccd7
  for:
  - what
- id: paused
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: paused()(bool)
  is: false
  says: the depository is not paused
  for:
  - notes
- id: not-identity
  call: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  fn: identitySigners(address)(bool)
  args:
  - '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: false
  says: the signer is not one of the router's identity signers
  for:
  - notes
- id: tx
  tx: '0x6ad25d8c7552ad9a8296c73dee68a6df92a08160d5c77e4379a5557b89bed187'
  to: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  ok: true
  says: a real withdrawAndTransfer through the router succeeded
  for:
  - evidence-2
- id: r-today
  replay: '0x6ad25d8c7552ad9a8296c73dee68a6df92a08160d5c77e4379a5557b89bed187'
  run: today
  ok: true
  says: the withdrawal succeeds replayed as sent
  for:
  - evidence-2
- id: router-owner
  call: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  fn: owner()(address)
  is: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  says: the router's owner is the same account
  for:
  - notes
- id: r-8151
  replay: '0x6ad25d8c7552ad9a8296c73dee68a6df92a08160d5c77e4379a5557b89bed187'
  run: eip8151
  ok: true
  says: it still succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-2
- id: r-code
  replay: '0x6ad25d8c7552ad9a8296c73dee68a6df92a08160d5c77e4379a5557b89bed187'
  run: eip8151_signer_code
  ok: false
  says: it reverts under EIP-8151 with real code at the signer
  for:
  - evidence-2
  - what
- id: r-deleg
  replay: '0x6ad25d8c7552ad9a8296c73dee68a6df92a08160d5c77e4379a5557b89bed187'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds with an EIP-7702 delegation at the signer
  for:
  - evidence-2
  - what
- id: emergency
  source: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  file: KyoDepository.sol
  lines:
  - 250
  - 270
  has: function emergencyWithdrawERC20(
  says: the owner moves ETH and tokens out with no signature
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
- who: r-7548fcd0, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KyoDepository: router-only withdraw requires the ECDSA signature of a stored settlement signer;
    the only signer 0x7b99...d3a3 is also the owner (no code); the owner adds a new signer then removes the old
    one with setSettlementSigner (an account with code cannot be removed once migrated; order matters). Replay reverts
    only with signer code. Emergency withdrawals need no signature (liveness). LOW -> INFORMATIONAL PQ-17. Refuter
    agreed with no objection.'
related: []
---

## What happens

KyoDepository pays a withdrawal from its router only on an ECDSA signature of a stored settlement signer; one signer is set. If that account takes real code, withdrawals stop until the owner, the same account, adds a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw](https://etherscan.io/address/0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5#code) requires the ecrecover result to be a settlement signer; setSettlementSigner lets the owner add or remove one.
- [A real withdrawal](https://etherscan.io/tx/0x6ad25d8c7552ad9a8296c73dee68a6df92a08160d5c77e4379a5557b89bed187) succeeds replayed under EIP-8151 and reverts with real code at the signer.

## Reviewer notes

### Mechanism

withdraw (KyoDepository.sol, lines 210-248) runs only for settlementRouter (onlySettlementRouter, line 89), builds the EIP-712 Withdraw digest, gets the signer from _recoverEOASigner (284-305: 65 bytes, low s, v 27 or 28, then ecrecover, line 304), and requires settlementSigners[signer] (236) before paying ETH or tokens. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so withdraw reverts InvalidSignature; an EIP-7702 delegation still recovers. At the block one signer is set (settlementSignerCount 1): 0x7b99bed47a9faba58a431d5456d5edfde012d3a3, no code, nonce 42, which is also the owner (pendingOwner zero) and the router's owner. setSettlementSigner (148-168, onlyOwner, a caller check) adds a signer that has no code (line 150 refuses any code, so an EIP-7702-delegated account cannot be added) and removes one while another stays (157-159). The owner can call it even after its own account takes code. The contract is not paused. The router 0xdd17d9216bd1683c8076b13b045bd1331aadccd7 passes the depository signature through withdrawAndTransfer (selector 0x6b892923); the replayed transaction is one such call, and the signer is not one of the router's identity signers, so its revert with code at the signer comes from this check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _recoverEOASigner calls only ecrecover (line 304), and the setter refuses signers with code (line 150).
- Ruled out: a failure with nobody migrating: the replay under EIP-8151 alone succeeds with 94,274 gas against 91,174 today, below its sender's limit of 119,353; the recovery has no fixed gas amount.
- Ruled out: locked funds: the owner moves ETH and tokens out with emergencyWithdrawNative and emergencyWithdrawERC20 (lines 250-270), with no signature, so a dead signer stops withdrawals but locks nothing.
- Ruled out: another step checking the same signer in the replay: the router also recovers signatures (its identity signers, and its own isValidSignature), but 0x7b99bed47a9faba58a431d5456d5edfde012d3a3 is not an identity signer there; the router is the separate filed card dd17d921-rotate-signer-before-migrating.
- Ruled out: the filed format-1 card rated this LOW; a key holder that must move its own account to real code first makes it a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.

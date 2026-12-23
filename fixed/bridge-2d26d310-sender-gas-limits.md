---
id: bridge-2d26d310-sender-gas-limits
format: 2
title: Bridge withdrawal requests with gas limits set before EIP-8151 run out of gas
status: candidate
severity: LOW
justification: Requests whose limit was estimated before activation run out of gas; the validator sending them sets
  the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61#code
  copies: 2
  family: 7d5f7af80a3d382036afdb9872912209
  upgradeable: 'no'
value:
  usd: 684
  whose: users
  basis: held
activity:
  txs_90d: 252
impact: liveness
action: Validator wallets sending withdrawal requests, and 0xce7b...0a46 sending cold-signed changes, should re-estimate
  gas after activation.
evidence_level: source
checks:
- id: rec
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: Signature.sol
  lines:
  - 37
  - 42
  has: address signerRecovered = ecrecover( digest, sig.v, bytes32(sig.r), bytes32(sig.s) );
  says: each signature is recovered with a plain ecrecover, no gas amount set in code
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: Bridge.sol
  lines:
  - 540
  - 547
  has: address signer = SignatureLib.recoverSigner( message, signatures[signatureIdx], domainSeparator ); if ( signer
    == activeValidatorSet.validators[activeValidatorSetIdx] ) {
  says: the bridge recovers the next signature for each validator in turn and compares it with that validator
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: Bridge.sol
  lines:
  - 562
  - 565
  has: 3 * cumulativePower > 2 * totalValidatorPower,
  says: the signers must hold more than two thirds of the power
  for:
  - what
- id: entry
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: Bridge.sol
  lines:
  - 413
  - 433
  has: function batchedRequestWithdrawals( WithdrawalRequest[] memory withdrawalRequests, ValidatorSet calldata
    hotValidatorSet ) external nonReentrant whenNotPaused {
  says: anyone may send withdrawal requests; each item goes through requestWithdrawal
  for:
  - action
  - evidence-1
  - what
- id: payout
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: Bridge.sol
  lines:
  - 462
  - 466
  has: IERC20(withdrawal.token).safeTransfer( withdrawal.destination, withdrawal.amount );
  says: a finalized withdrawal pays the user's destination from the bridge's balance
  for:
  - whose
- id: not-paused
  call: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  is: '684865270'
  says: the bridge holds 684.87 USDT
  for:
  - whose
- id: tx
  tx: '0x8e8c70f885a01d67a134a9bbf3c2b9f6ba7ff9f4de6c01e1c70eb364b8188bf3'
  to: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  ok: true
  says: a real withdrawal request sent directly to this bridge succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-b
  tx: '0x03b2494309fcbb213ca41aa1848ecb56ccd3f62b37745627a69eca0693190e66'
  to: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  ok: true
  says: a request from a second validator, 0x1ecd...34b2, with the same kind of limit, succeeded
  for:
  - action
  - what
- id: tx-c
  tx: '0xdd2982fdcc4190aff713fdb4dfe01f1110a893febd7a5a9ebe30d2fb74360710'
  to: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  ok: true
  says: a request from a third validator, 0xdc7e...7700, with the same kind of limit, succeeded
  for:
  - action
  - what
- id: user
  logs: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  topic: '0x6188a1db6e3e44fa683d03383b49bbe96178887d5c9d0174718f03ea6193b5ad'
  topics:
  - '0x00000000000000000000000041217d94f1684b68508bcfa51f0ffe4740d3413e'
  from: 26382875
  to: 26382875
  count: 1
  says: that request recorded a withdrawal for user 0x4121...413e, not for the validator that sent it
  for:
  - evidence-2
  - whose
- id: sender-code
  code: '0xbd6ead25ac8abf0f76dc7d63e76c01420949e5e9'
  is: empty
  says: the sending validator 0xbd6e...e5e9 has no code and sets its own gas limit
  for:
  - evidence-2
  - justification
- id: tx-dp
  tx: '0x4bd41b0664051e6e803f8b9c996fb872a7564aa108963ec6970839cddf4ecc33'
  to: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  ok: true
  says: a real dispute-period change sent to this bridge succeeded
  for:
  - evidence-3
- id: dp-rec
  source: '0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61'
  file: Bridge.sol
  lines:
  - 815
  - 821
  has: checkValidatorSignatures( message, activeColdValidatorSet, signatures, coldValidatorSetHash );
  says: a dispute-period change checks the cold wallets' signatures the same way
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2d26d310, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: evidence-3''s sender of cold-signed changes, 0xce7bd51f757bb9f33235c286ce17243d05850a46
    (it deployed the bridge and sent changeDisputePeriodSeconds 0x4bd4 with a limit 909 above the minimum), is not
    addressed. Fix: ''Validator wallets that send withdrawal requests, and 0xce7b...0a46, which sends the cold-signed
    changes: estimate gas limits again after activation and resend any request that ran out.'' Otherwise drop evidence-3.
    (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Bridge (2 addresses): batchedRequestWithdrawals recovers 4 validator signatures (2 cold, 2 warm:
    +6,600) with no fixed gas; all 56 requests had limits under 6,600 above the least that passes (bisects 1,604-1,605,
    author''s and refuter''s); the deployer''s cold-signed dispute-period change had 909. LOW PQ-18, liveness, candidate
    (no replay). Refuter''s action fix (name the deployer sender) applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

This bridge records a user's withdrawal when validators with over two thirds of the power sign it, each signature recovered by ecrecover with no fixed gas amount. Each of the 56 requests found left less spare gas than the 6,600 more its four recoveries cost under EIP-8151.

## Evidence

- [batchedRequestWithdrawals](https://etherscan.io/address/0x2d26d31052c7d4696b6522a5f680b2c3dfc7bd61#code) recovers validator signatures in order with ecrecover, with no gas amount in code, before it records a withdrawal.
- [A real request](https://etherscan.io/tx/0x8e8c70f885a01d67a134a9bbf3c2b9f6ba7ff9f4de6c01e1c70eb364b8188bf3) from a validator for another user's withdrawal set a 235,188 limit, 1,605 above the least that passes.
- [A dispute-period change](https://etherscan.io/tx/0x4bd41b0664051e6e803f8b9c996fb872a7564aa108963ec6970839cddf4ecc33) with three cold-wallet signatures set an 83,024 limit, 909 above the least that passes.

## Reviewer notes

### Mechanism

batchedRequestWithdrawals (Bridge.sol 413-433), open to anyone, calls requestWithdrawal per item; an item already requested emits FailedWithdrawal before any signature check (387-390). checkValidatorSignatures (518-566) walks the active set and recovers signatures[signatureIdx] for each validator (540; SignatureLib line 37, plain ecrecover, no gas amount in code), moving to the next signature only on a match, until 3 x power > 2 x total (551). The set has five validators, powers 200,200,200,200,1. Blocks 25,859,645 (deployment, 2026-08-29) to 26,538,999: 158 such transactions; 56 recorded a withdrawal and recovered four times (signatures of 0xdc7e...7700, 0x1ecd...34b2 and 0xbd6e...e5e9, the third recovered twice), checked by decoding calldata and recovering offline; the 102 others recovered nothing. Under EIP-8151 the sender's own key is warm (+200 twice) and the two others cold (+3,100 each): 6,600 more. All 56 set limit = used + 6,605 or 6,606. eth_call bisect at the block before, same sender, calldata, value 0: six give 1,604 or 1,605 above the least that passes (0x8e8c: 235,188 vs 233,583); the other 50 pass at limit - 1,604 and fail at limit - 6,600. Last request found: 0x8e8c, 2026-11-10. changeDisputePeriodSeconds 0x4bd4 (deployer 0xce7b...0a46) recovered three cold keys (+9,300); least 82,115, limit 83,024. No replay exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: SignatureLib line 37 is Solidity's plain ecrecover, with no fixed gas amount.
- Ruled out: a bundled step checking the same signers: these transactions call this bridge directly and their receipts log only from it.
- Ruled out: a lasting stop: the validators' limits track the estimate (limit = used + 6,605), so limits estimated after activation include the new cost.
- Ruled out: a paused bridge: paused() is false at the block.
- Ruled out: the validator keys' migration notice is the separate card bridge-2d26d310-rotate-signer-before-migrating, not folded here.
- Ruled out: the family's other address: the study lists one more address running this code, with nothing priced at the block; this card is about this address only.

### Questions

- A replay of 0x8e8c70f885a01d67a134a9bbf3c2b9f6ba7ff9f4de6c01e1c70eb364b8188bf3 under eip8151 and eip8151_more_gas would confirm the failure and that more gas fixes it; the dossier holds none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.

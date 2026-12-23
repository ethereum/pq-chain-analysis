---
id: universalbridgev1-da864364-sender-gas-limits
format: 2
title: Thirdweb bridge transfers estimated before EIP-8151 run out of gas after it
status: candidate
severity: LOW
justification: Each transfer's limit is its own estimate, 756-1,274 above need; one estimated before EIP-8151 and
  mined after fails.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  name: UniversalBridgeV1
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0x1ae003e6d996e83c31ee870b56487b3c441bdb1d#code
  proxy_of: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  copies: 2
  family: 5ed13761466b5b85a4a02c2b3efefa98
  upgradeable: 'yes'
  admin: '0xa3cb56292e5c4c2180a4a0635f5fbd49c0cc64b5'
value:
  usd: 139
  basis: held
activity:
  txs_90d: 1507
impact: liveness
action: Have thirdweb's bridge app add 3,100 gas to initiateTransaction estimates made before EIP-8151 activates,
  or re-estimate after it.
evidence_level: executed
checks:
- id: thirdweb
  source: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  file: src/UniversalBridgeV1.sol
  lines:
  - 164
  - 166
  has: The purpose of initiateTransaction is to be the entrypoint for all thirdweb pay swap / bridge
  says: initiateTransaction is the entry point for thirdweb's swap and bridge transactions
  for:
  - action
  - project
  - what
- id: verify
  source: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  file: src/UniversalBridgeV1.sol
  lines:
  - 173
  - 175
  has: if (!_verifyTransactionReq(req, signature)) {
  says: initiateTransaction reverts unless the signed request verifies
  for:
  - what
- id: ecdsa
  source: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  file: src/UniversalBridgeV1.sol
  line: 318
  has: address recovered = digest.recover(signature);
  says: the request's signer is recovered with Solady ECDSA
  for:
  - evidence-3
  - justification
  - what
- id: role
  source: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  file: src/UniversalBridgeV1.sol
  line: 319
  has: bool valid = hasAllRoles(recovered, _OPERATOR_ROLE);
  says: the recovered address must hold the operator role
  for:
  - evidence-3
  - what
- id: gas
  source: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  file: lib/solady/src/utils/ECDSA.sol
  line: 63
  has: gas(), // Amount of gas left for the transaction.
  says: the staticcall to the precompile passes the gas left, no fixed amount
  for:
  - evidence-3
  - what
- id: delegate
  bytecode: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  has: 545af4
  says: the proxy delegatecalls its implementation with the gas left
  for:
  - what
- id: signer-role
  call: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  fn: hasAllRoles(address,uint256)(bool)
  args:
  - '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
  - '1'
  is: true
  says: 0x1629ce9d holds the operator role at the block
  for:
  - what
- id: signer-code
  code: '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
  is: empty
  says: the operator key's account has no code
  for:
  - what
- id: unpaused
  call: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  fn: isPaused()(bool)
  args: []
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: r-today
  replay: '0xcf7218e75c2989470d1e9953b4ce740b26b19f8f7dbac754187968d9ac0ea16d'
  run: today
  ok: true
  says: the transfer succeeds on the fork engine under today's rules
  for:
  - evidence-1
  - justification
- id: r-eip
  replay: '0xcf7218e75c2989470d1e9953b4ce740b26b19f8f7dbac754187968d9ac0ea16d'
  run: eip8151
  ok: false
  says: the same transfer reverts under EIP-8151 with its sender's gas limit
  for:
  - evidence-1
  - justification
  - what
- id: t-cf72
  tx: '0xcf7218e75c2989470d1e9953b4ce740b26b19f8f7dbac754187968d9ac0ea16d'
  to: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  ok: true
  says: 'from 0x44a36e22: limit 215,067, least that passes 214,273 (eth_call bisect at the block before)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: t-cc22
  tx: '0xcc228fe21cbba2ed0ed4b6ae267bb855d3ef0e80747dce4b798b4df65a984a65'
  to: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  ok: true
  says: 'from 0x2e43bcec: limit 135,822, least that passes 135,048 (eth_call bisect at the block before)'
  for:
  - action
  - evidence-2
  - what
- id: t-39a4
  tx: '0x39a4612a27dbee9852d0a56d33c431219851dd415a51f6646a765759534d6a28'
  to: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  ok: true
  says: 'from 0x317ac317: limit 135,761, least that passes 134,988 (eth_call bisect at the block before)'
  for:
  - action
  - what
- id: t-min
  tx: '0xf6640acc83e4cd451684495c6e2837007bd735e6cdd294fc109620acd0724d00'
  to: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  ok: true
  says: 'from 0x2e43bcec: limit 156,901, least that passes 156,145, the smallest margin found'
  for:
  - justification
  - what
- id: t-max
  tx: '0xe50d9e12ebb1d513bb736317535d751654058a53ab2947db255d47f7ad68d783'
  to: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  ok: true
  says: 'from 0x2da40ce7: limit 836,903, least that passes 835,629, the largest tight margin'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-da864364-g, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: every tight limit is its own transaction''s estimate (busiest sender 0x2e43bcec: 180 tight
    transactions, 17 limits from 131,529 to 210,616, each 756-795 above need), so only estimates made before activation
    fail. Use ''Thirdweb bridge transactions with gas limits estimated before EIP-8151 run out of gas''.; what-2:
    the counts check out (I bisected all 895: 421 tight, 137 senders, margins 756-1,274; none between 1,275 and
    3,300), but the sentence must narrow the failure. Append ''each limit is (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: thirdweb UniversalBridgeV1: initiateTransaction recovers the operator key (cold, +3,100) with no
    fixed gas; 421 of 895 direct transactions (137 senders) had limits 756-1,274 above the least that passes (all
    895 re-tested by the refuter); replay 0xcf7218e7 reverts under EIP-8151. Each limit is a per-transaction estimate,
    so narrowed to estimates made before activation. LOW PQ-18, liveness, candidate. Refuter''s title, justification,
    what-2 and action fixes applied by the reader; resubmitted ACCEPTED. EntryPoint v0.6 front (392 transfers, unmeasured)
    added as its own gas row.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team thirdweb rests on `thirdweb`: src/UniversalBridgeV1.sol lines 164-166: @notice The purpose of initiateTransaction is to be the entrypoint for all thirdweb p..."
  claims: "a331a5f2885ccc9095c26fa96106d23b177fefaff01b14d59ee12c72afb644f5"
related: []
---

## What happens

Thirdweb's bridge runs a transfer only on a request its operator key signed, recovered at no fixed gas. 421 of 895 transactions sent to it in 90 days, by 137 senders, had limits 756-1,274 above the least that passes; each is its own estimate, so one estimated before activation and mined after fails.

## Evidence

- [A bridge transfer on 15 Nov 2026](https://etherscan.io/tx/0xcf7218e75c2989470d1e9953b4ce740b26b19f8f7dbac754187968d9ac0ea16d) had a limit 794 above the least that passes; replayed, it succeeds today and reverts under EIP-8151.
- [A transfer by the busiest sender on 15 Nov 2026](https://etherscan.io/tx/0xcc228fe21cbba2ed0ed4b6ae267bb855d3ef0e80747dce4b798b4df65a984a65) had a limit 774 above the least that passes.
- The [implementation](https://etherscan.io/address/0x1ae003e6d996e83c31ee870b56487b3c441bdb1d#code) recovers the request's signer with Solady ECDSA, which gives the precompile no fixed gas amount.

## Reviewer notes

### Mechanism

ERC-1967 proxy (delegatecall with the gas left) running UniversalBridgeV1 0x1ae003e6. initiateTransaction (line 168) calls _verifyTransactionReq (173): it hashes the request under EIP-712, recovers it with Solady ECDSA.recover (318), whose staticcall to the precompile passes gas() (ECDSA.sol 63), and requires the recovered address to hold the operator role (319). The operator 0x1629ce9d holds it, has no code, and is not the sender, so the recovery reads a cold account: 3,100 more under EIP-8151. TransactionInitiated logs of this proxy over blocks 25,790,999-26,438,999 (2,000-block eth_getLogs) gave 1,373 transactions; 895 were sent straight to it by 416 senders. Each was eth_call'ed at the block before, from its sender with the same calldata and value: 421, from 137 senders, fail at their limit minus 3,100 and pass at their limit. Bisecting each gives margins of 756 to 1,274 (least 0xf6640acc, 756; most 0xe50d9e12, 1,274). Busiest tight senders: 0x2e43bcec (180), 0x317ac317 (30), 0xa3b6bcb3 (14). The full list with limits and least passing gas is tight.json in this row's folder. The replay of 0xcf7218e7 (limit 215,067, least that passes 214,273) succeeds today and reverts under EIP-8151 at the sender's limit; its other calls (USDC transferFrom and approve, a forward call to 0x4cd00e38) carry no signature check of the same signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed-gas-recovery: Solady ECDSA.recover passes gas() to the precompile and the proxy delegates with the gas left; the code fixes no gas amount.
- Ruled out: a pause: isPaused is false at the block.
- Ruled out: 478 more of the 1,373 transactions reach this bridge through other contracts: 392 through the ERC-4337 EntryPoint 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789 (gas limits set in user operations, not measured here) and 23 through DelegationManager 0xdb9b1e94 (its own sender-gas-limits row); their cards belong to those contracts.
- Ruled out: the signer's own migration notice is the separate card on this address's rotate-signer-before-migrating row, not folded here.

### Questions

- No eip8151_more_gas run is listed for 0xcf7218e7; that a higher limit lets it pass under EIP-8151 rests on the recovery taking no fixed gas amount.
- Whether thirdweb's app estimates the gas limits its users' wallets send is not shown on chain; the margins cluster at 756 to 1,274 across 137 senders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.

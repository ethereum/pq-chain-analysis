---
id: cctpclaimexecutor-424a31a5-sender-gas-limits
format: 2
title: USDC claims sent with tight gas limits fail once signature checks cost more
status: candidate
severity: LOW
justification: A real claim fails on its sender's gas limit alone; whoever sends claims can raise the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  name: CctpClaimExecutor
  code: verified
  code_url: https://etherscan.io/address/0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2165
impact: liveness
action: Re-estimate the gas limit of claim transactions under EIP-8151 and raise it before the fork.
evidence_level: executed
checks:
- id: recover
  source: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  file: src/common/lib/AuthenticationLib.sol
  line: 27
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signature is recovered with Solidity's built-in ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  file: src/executors/CctpClaimExecutor.sol
  lines:
  - 84
  - 102
  has: revert InvalidSigner();
  says: claim reverts unless the recovered address equals SOLVER_SIGNER
  for:
  - evidence-1
  - what
- id: receive
  source: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  file: src/executors/CctpClaimExecutor.sol
  line: 106
  has: MESSAGE_TRANSMITTER.receiveMessage(message, attestation);
  says: claim then has Circle's MessageTransmitter mint the USDC
  for:
  - evidence-1
  - what
- id: forward
  source: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  file: src/executors/CctpClaimExecutor.sol
  lines:
  - 112
  - 117
  has: recipient,
  says: the fee goes to the fee taker and the rest of the minted USDC to the user's recipient
  for:
  - evidence-1
  - what
  - whose
- id: tx
  tx: '0x03fb1cd3f944600171b0a0ac17993cae5d8cb8e040ba81e914802638efe25d2b'
  to: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  ok: true
  says: a real claim to this contract succeeded
  for:
  - evidence-2
  - justification
  - what
- id: today
  replay: '0x03fb1cd3f944600171b0a0ac17993cae5d8cb8e040ba81e914802638efe25d2b'
  run: today
  ok: true
  says: the fork engine reproduces the claim's success today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: e8151
  replay: '0x03fb1cd3f944600171b0a0ac17993cae5d8cb8e040ba81e914802638efe25d2b'
  run: eip8151
  ok: false
  says: under EIP-8151 with the sender's gas limit the claim reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deleg
  replay: '0x03fb1cd3f944600171b0a0ac17993cae5d8cb8e040ba81e914802638efe25d2b'
  run: eip8151_signer_delegated
  ok: false
  says: with the signer holding a delegation the claim fails the same way
  for:
  - action
  - justification
  - what
- id: solver
  code: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  is: empty
  at: 26409634
  says: the solver signer recovered in the claim had no code at the claim's block
  for:
  - justification
  - what
- id: att1
  code: '0x725b06f73ff761ef5390e39315e2bfbf60d33f96'
  is: empty
  at: 26409634
  says: Circle's first enabled attester had no code at the claim's block
  for:
  - justification
  - what
- id: att2
  code: '0x52ed4cbff8dce6a19748043f3240ec03c834bcef'
  is: empty
  at: 26409634
  says: Circle's second enabled attester had no code at the claim's block
  for:
  - justification
  - what
- id: signer
  call: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  fn: SOLVER_SIGNER()(address)
  is: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  says: the stored solver key is the address recovered in the claims
  for:
  - notes
- id: attn
  call: '0x81d40f21f12a8f0e3252bccb954d722d4c464b64'
  fn: getNumEnabledAttesters()(uint256)
  is: '2'
  says: Circle's MessageTransmitter has two enabled attesters
  at: 26409634
  for:
  - notes
- id: attx
  call: '0x81d40f21f12a8f0e3252bccb954d722d4c464b64'
  fn: getEnabledAttester(uint256)(address)
  args:
  - '0'
  is: '0x725b06f73ff761ef5390e39315e2bfbf60d33f96'
  says: the first enabled attester
  at: 26409634
  for:
  - notes
- id: atty
  call: '0x81d40f21f12a8f0e3252bccb954d722d4c464b64'
  fn: getEnabledAttester(uint256)(address)
  args:
  - '1'
  is: '0x52ed4cbff8dce6a19748043f3240ec03c834bcef'
  says: the second enabled attester
  at: 26409634
  for:
  - notes
- id: setter
  source: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  file: src/executors/CctpClaimExecutor.sol
  lines:
  - 58
  - 65
  has: SOLVER_SIGNER = _solverSigner;
  says: the owner can replace the solver key
  for:
  - notes
- id: thr
  call: '0x81d40f21f12a8f0e3252bccb954d722d4c464b64'
  fn: signatureThreshold()(uint256)
  is: '2'
  at: 26409634
  says: Circle requires two attester signatures
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57g-424a31a5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: CCTPClaimExecutor: a real claim, tx 0x03fb1cd3, succeeds today (207,110 gas) and reverts under EIP-8151
    at its sender''s 229,719 limit (229,301 used), while the solver signer and both Circle attesters have no code;
    a rejected signer would stop at about 42,590 gas, so the gas price causes it. No gas amount is fixed in the
    code (Solidity ecrecover; claim passes all gas to Circle''s receiveMessage). PQ-18, LOW kept: the sender raises
    its limit; candidate, no eip8151_more_gas replay on record. whose: users (claim forwards minted USDC to the
    recipient). Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and node reads; replays, where cited, from the study record"
  claims: "1072add110e22b6ddb0aa9c1cbe589afabe2d4dffda08ee0ed6d697714279453"
related: []
---

## What happens

This contract mints bridged USDC through Circle and forwards it to the recipient when a stored solver key signs the claim. A real claim succeeds today and reverts when replayed under EIP-8151 with the gas its sender gave, though its signer and Circle's attesters are plain accounts.

## Evidence

- [claim](https://etherscan.io/address/0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2#code) recovers the solver's signature with ecrecover, then calls Circle's receiveMessage and forwards the USDC.
- [A real claim](https://etherscan.io/tx/0x03fb1cd3f944600171b0a0ac17993cae5d8cb8e040ba81e914802638efe25d2b) succeeds today and reverts when replayed under EIP-8151 with the same gas limit.

## Reviewer notes

### Mechanism

claim (CctpClaimExecutor.sol, lines 76-119) hashes its parameters, recovers the signer with ecrecover through AuthenticationLib (line 27, Solidity's built-in call, which forwards all remaining gas) and reverts InvalidSigner unless it equals SOLVER_SIGNER (lines 84-102). It then calls Circle's MessageTransmitter receiveMessage, which checks the attesters' signatures (threshold 2 of 2 enabled), and transfers the fee and the net USDC (lines 104-118). Transaction 0x03fb1cd3 (gas limit 229,719, used 207,110) succeeds today; under EIP-8151 the replay reverts after 229,301 gas, and the run with the signer delegated gives the same result. The solver signer and both attesters have no code at the transaction's block, so EIP-8151's code rule does not apply and only the higher recovery price changes: the failure comes from the sender's gas limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a code-based refusal: the recovered solver signer 0xf76e7372 and Circle's two enabled attesters have no code at block 26,409,634, and the replay with the signer delegated fails the same way as the plain EIP-8151 run.
- Ruled out: a fixed gas amount in this contract: ecrecover is Solidity's built-in (AuthenticationLib line 27), which forwards all gas.
- Ruled out: a migration notice beside it: the solver key is a stored value the owner can replace with setSolverSigner (lines 58-65); the replay with the signer given real code reverts early. That is a separate notice, not folded in here.
- Ruled out: the transaction calls this contract's claim directly (selector 0xba959571), from an account without code.

### Questions

- No replay of this transaction with a higher gas limit is in the study's record, so that more gas makes it pass rests on the code forwarding all gas and on every recovered address being a plain account; a replay with run eip8151_more_gas would settle it and give the number for the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

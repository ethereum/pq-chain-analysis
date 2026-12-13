---
id: cctpclaimexecutor-424a31a5-rotate-signer-before-migrating
format: 2
title: USDC claims stop if the solver signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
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
action: Replace the solver signer with setSolverSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  file: src/common/lib/AuthenticationLib.sol
  line: 27
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the claim signature is recovered with ecrecover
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
  - justification
  - what
- id: forward
  source: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  file: src/executors/CctpClaimExecutor.sol
  lines:
  - 104
  - 118
  has: MESSAGE_TRANSMITTER.receiveMessage(message, attestation);
  says: claim mints USDC through Circle's MessageTransmitter and forwards it to the fee taker and recipient
  for:
  - what
  - whose
- id: recipient-doc
  source: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  file: src/executors/CctpClaimExecutor.sol
  line: 71
  has: '@param recipient End-user USDC recipient.'
  says: the minted USDC goes to end users
  for:
  - whose
- id: signer-doc
  source: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  file: src/executors/CctpClaimExecutor.sol
  line: 31
  has: Transmitter/backend signer that authorises claim calls
  says: the signer is the team's backend key
  for:
  - action
- id: rotate
  source: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  file: src/executors/CctpClaimExecutor.sol
  lines:
  - 58
  - 65
  has: SOLVER_SIGNER = _solverSigner;
  says: setSolverSigner, owner only, replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  fn: SOLVER_SIGNER()(address)
  is: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  says: the stored solver signer at the block
  for:
  - notes
- id: signer-code
  code: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - notes
- id: owner
  call: '0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2'
  fn: owner()(address)
  is: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
  says: the owner that can call setSolverSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53'
  is: 2715
  says: the owner account has sent 2,715 transactions, so its key is live
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-424a31a5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CCTPClaimExecutor (verified): claims need an ECDSA signature from the stored solver signer (Solidity
    ecrecover, no ERC-1271); the replay with code at the signer reverts at the signer check (about 42,590 gas).
    Re-rated LOW to INFORMATIONAL, PQ-17: claims stop only if that signer''s account takes real code, and the owner,
    a live key, can replace it with setSolverSigner first. The replay that reverts under EIP-8151 alone at the sender''s
    limit is this address''s sender-gas-limits row, filed separately. project left empty (Bungee and SocketDotTech
    appear only in borrowed-code comments). Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and node reads; replays, where cited, from the study record"
  claims: "fcfdaa808563ecfa915f3275e0c429e4eabe6ec1390194b07dda8a8cc6139987"
related: []
---

## What happens

This contract mints USDC from Circle's cross-chain messages and forwards it to the recipient, once a stored solver signer has signed the claim with ECDSA. If that signer's account takes real code, every claim reverts until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x424a31a57f7c63918ecaa2fac38016a8af5a6ec2#code) recovers the signature with ecrecover and reverts unless it matches the stored solver signer.
- The [owner](https://etherscan.io/address/0x0e1b5ab67af1c99f8c7ebc71f41f75d4d6211e53) can replace the signer with setSolverSigner.

## Reviewer notes

### Mechanism

claim (CctpClaimExecutor.sol, lines 76-119) hashes the chain id, this address, the Circle message, attestation, recipient, fee taker and fee, wraps it with the personal-sign prefix and recovers the signer with ecrecover (AuthenticationLib.sol, line 158). If the result differs from SOLVER_SIGNER it reverts InvalidSigner (lines 84-102). Otherwise it calls the MessageTransmitter's receiveMessage, pays the fee to feeTaker and forwards the rest of the minted USDC to recipient. setSolverSigner (lines 58-65, onlyOwner) replaces SOLVER_SIGNER. At the block SOLVER_SIGNER is 0xf76e...4bd5, an account with no code and nonce 328, and the owner is 0x0e1b...1e53, an account with no code and nonce 2,715; no nominee is pending. The constructor comment calls the signer the transmitter/backend signer that authorises claim calls, so the key is the team's own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claim has none (lines 84-102), and AuthenticationLib only calls ecrecover.
- Ruled out: a fixed gas amount for the recovery: Solidity's ecrecover here forwards the available gas.
- Ruled out: a replay of transaction 0x03fb1cd3f944600171b0a0ac17993cae5d8cb8e040ba81e914802638efe25d2b reverts under EIP-8151 alone with the signer unchanged (gas used 229,301 against the sender's limit of 229,719; 207,110 today). It looks like the sender's gas limit, a separate rated issue for the reader; no run with more gas is listed, so it is not settled here and not cited.
- Ruled out: the signer is not already a contract: it holds no code at the block (signer-code).
- Ruled out: the contract holds no USDC or ETH at the block; the money at stake is the users' USDC in flight through claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

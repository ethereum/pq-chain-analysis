---
id: rewardsvault-ed40d268-rotate-signer-before-migrating
format: 2
title: 'RewardsVault: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  name: RewardsVault
  code: verified
  code_url: https://etherscan.io/address/0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf#code
  copies: 1
  admin: '0xfe0b9de4390a5d1d787cfc71521109a5a8b2b855'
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
  source: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  file: contracts/RewardsVault.sol
  line: 85
  has: require(_recover(digest, sig) == signer, "invalid signature");
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  file: contracts/RewardsVault.sol
  line: 136
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf'
  fn: signer()(address)
  is: '0x91744ae25db308c9b8694f6c0a7eff18512aac81'
  says: The signer it keeps in storage is 0x91744ae25db308c9b8694f6c0a7eff18512aac81 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x91744ae25db308c9b8694f6c0a7eff18512aac81'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim (RewardsVault.sol:85) checks the ecrecover result against the stored signer and has no 1271 path; owner-only setSigner (line 136) replaces it; signer 0x9174\u2026ac81 has no code; owner is live"
  claims: "ee58f7ca34cddc72e949e61eb9d16f8d830b514737fcdfe25d78949ed5ea13dc"
related: []
---

## What happens

RewardsVault accepts a call to claim only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [claim](https://etherscan.io/address/0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xed40d2680940e0d4ad0be27df5b01fdeac0e74cf#code) changes the signer; only the owner can call it.
- The signer at the block is [0x9174…ac81](https://etherscan.io/address/0x91744ae25db308c9b8694f6c0a7eff18512aac81), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/RewardsVault.sol, line 67) recovers a signer on line 85 and tests it on line 85 against the signer it keeps in storage (signer() returns 0x91744ae25db308c9b8694f6c0a7eff18512aac81). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/RewardsVault.sol, line 136) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

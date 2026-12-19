---
id: aegisminting-c4df68e5-sender-gas-limits
format: 2
title: Aegis income deposits sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all but 1/64 of the remaining gas, so a new estimate fixes
  it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  name: AegisMinting
  code: verified
  code_url: https://etherscan.io/address/0xc4df68e592245ca5202fe8b7c438d2b799820fc2#code
  copies: 7
  family: 64a75ea6dffdd89dbaa0ecea39a2cc13
  upgradeable: 'no'
  admin: '0x4fe78ef65bd8edded480efab030ba680646503c8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 210
impact: liveness
action: Re-estimate the gas limit of depositIncome calls, and of mint and requestRedeem calls, after EIP-8151 activates.
evidence_level: executed
checks:
- id: deposit-fn
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/AegisMinting.sol
  line: 454
  has: function depositIncome(
  says: depositIncome is an entry point of this contract
  for:
  - what
- id: deposit-role
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/AegisMinting.sol
  line: 457
  has: onlyRole(FUNDS_MANAGER_ROLE)
  says: only a FUNDS_MANAGER_ROLE holder can call depositIncome
  for:
  - what
- id: deposit-verify
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/AegisMinting.sol
  line: 461
  has: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
  says: depositIncome checks the order against the trusted signer
  for:
  - action
  - evidence-1
  - what
- id: mint-verify
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/AegisMinting.sol
  line: 271
  has: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
  says: mint checks the order against the trusted signer the same way
  for:
  - action
- id: redeem-verify
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/AegisMinting.sol
  line: 310
  has: order.verify(getDomainSeparator(), aegisConfig.trustedSigner(), signature);
  says: requestRedeem checks the order against the trusted signer the same way
  for:
  - action
- id: lib-recover
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/lib/OrderLib.sol
  line: 66
  has: address signer = ECDSA.recover(orderHash, signature);
  says: verify recovers the signer with ECDSA.recover
  for:
  - evidence-1
  - what
- id: lib-compare
  source: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  file: contracts/lib/OrderLib.sol
  line: 69
  has: if (signer != expectedSigner) revert InvalidSignature();
  says: a recovered address other than the trusted signer reverts
  for:
  - what
- id: ec-gas
  bytecode: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  has: 60015afa15
  says: the recovery is a STATICCALL to address 1 given GAS, not a fixed amount
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00'
  fn: trustedSigner()(address)
  is: '0xb28c97e348c3078fc1f6fcc61b79c8a0da35008e'
  says: the trusted signer at the block is the address recovered in the replayed transaction
  for:
  - what
- id: tx-ok
  tx: '0x8a8eddc3666bb885c4489d17113e566cd0de30d17d628641fede4a108f67c905'
  to: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  ok: true
  says: the income deposit was sent straight here and succeeded
  for:
  - action
  - evidence-2
  - what
- id: replay-today
  replay: '0x8a8eddc3666bb885c4489d17113e566cd0de30d17d628641fede4a108f67c905'
  run: today
  ok: true
  says: the deposit replays as sent under today's rules
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x8a8eddc3666bb885c4489d17113e566cd0de30d17d628641fede4a108f67c905'
  run: eip8151
  ok: false
  says: the same deposit fails under EIP-8151 alone
  for:
  - action
  - evidence-2
  - what
- id: replay-delegated
  replay: '0x8a8eddc3666bb885c4489d17113e566cd0de30d17d628641fede4a108f67c905'
  run: eip8151_signer_delegated
  ok: false
  says: it fails the same way with the signer delegated, so the gas limit decides it
  for:
  - justification
  - what
- id: sender-role
  call: '0xc4df68e592245ca5202fe8b7c438d2b799820fc2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9d98d3d08f0062b192694645e127c98e5f96f3bbec331d061acaac3ace2327f9'
  - '0x32bd61608702aa0dcc7c205404b05cea2221b3ce'
  is: true
  says: the deposit's sender holds FUNDS_MANAGER_ROLE at the block
  for:
  - what
- id: sender-code
  code: '0x32bd61608702aa0dcc7c205404b05cea2221b3ce'
  is: empty
  says: the deposit's sender has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c4df68e5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: AegisMinting: a real depositIncome (gas limit 197,779, used 191,613) fails in the EIP-8151 replay
    on its sender''s tight limit; the recovery gets all remaining gas, so a higher limit fixes it. PQ-18, LOW, candidate
    (no more-gas replay). Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositIncome verifies via ECDSA.recover with GAS-forwarded STATICCALL to 0x1; eth_call of tx 0x8a8eddc3 at block 26377609 succeeds at 197,779 gas and runs out of gas at 194,679"
  claims: "2f6c8f533f09544060449c5c539a8d8d1a7e8b62e5e26532b714abde1688d3a5"
related: []
---

## What happens

AegisMinting mints YUSD income when a funds manager sends an order the trusted signer signed, recovered with no fixed gas amount. A real deposit sent here succeeds, and runs out of gas under EIP-8151 on its sender's gas limit.

## Evidence

- [depositIncome](https://etherscan.io/address/0xc4df68e592245ca5202fe8b7c438d2b799820fc2#code) checks the order against the trusted signer with ECDSA, which gives the precompile all but 1/64 of the remaining gas.
- [A real income deposit](https://etherscan.io/tx/0x8a8eddc3666bb885c4489d17113e566cd0de30d17d628641fede4a108f67c905) sent here succeeds as sent and runs out of gas when replayed under EIP-8151.

## Reviewer notes

### Mechanism

depositIncome (AegisMinting.sol lines 454-461) is restricted to FUNDS_MANAGER_ROLE and calls OrderLib.verify with aegisConfig.trustedSigner(). verify (OrderLib.sol line 66) recovers the signer with OpenZeppelin ECDSA.recover, which calls the ecrecover builtin; the runtime code calls address 1 with STATICCALL given GAS (PUSH1 1 GAS STATICCALL), so no gas amount is fixed in the code. At block 26,438,999 aegisConfig is 0x90ccf2c4b3dee7aeac9af5950a7c60f89af1db00 and its trustedSigner is 0xb28c97e348c3078fc1f6fcc61b79c8a0da35008e (no code), the address recovered in the replayed transaction. Transaction 0x8a8eddc3 (block 26,377,610) from 0x32bd61608702aa0dcc7c205404b05cea2221b3ce (no code, holds FUNDS_MANAGER_ROLE at the block) had a gas limit of 197,779 and receipt gasUsed 191,613. The replay's today run succeeds with 191,613; the eip8151 run fails with OutOfGasError having used all 197,779; the eip8151_signer_delegated run fails identically, so the gas limit decides it, not the signer's account. mint and requestRedeem (lines 271 and 310) recover the trusted signer the same way; no failing transaction of theirs is in the dossier.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: a gas amount fixed in the code: the only call to address 1 in the runtime code is given GAS.
- Ruled out: a failure from code at the signer: the eip8151_signer_delegated run fails with the same OutOfGasError and the same gas used as the eip8151 run.
- Ruled out: a bundled signed step: the transaction calls this contract directly; its logs are YUSD mints, the rewards contract's deposit event and this contract's DepositIncome event; the rewards contract's runtime code has no call to address 1.
- Ruled out: a closed path: at the block mint and redeem are not paused and the sender still holds FUNDS_MANAGER_ROLE.
- Ruled out: the trusted signer's own migration notice (rotate-signer-before-migrating on this address): a separate issue, not folded here.

### Questions

- Replay 0x8a8eddc3666bb885c4489d17113e566cd0de30d17d628641fede4a108f67c905 with run eip8151_more_gas: the dossier has none, so that more gas fixes it rests on the code forwarding all but 1/64 of the gas, and how much more this transaction uses is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

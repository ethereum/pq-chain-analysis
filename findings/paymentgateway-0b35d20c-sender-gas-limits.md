---
id: paymentgateway-0b35d20c-sender-gas-limits
format: 2
title: Payment gateway calls sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: A real payment runs out of gas at its sender's limit under the change; a limit its sender sets.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b35d20c9b45f1312f408768bee75150b2b8a80e'
  name: PaymentGateway
  code: verified
  code_url: https://etherscan.io/address/0x0b35d20c9b45f1312f408768bee75150b2b8a80e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xef16618254340dcdbba23540dc58938b96616893'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 149
impact: liveness
action: 'Re-estimate gas limits for payments under EIP-8151: this payment used 96,297 of its 101,328 limit today
  and ran out under the change.'
evidence_level: executed
checks:
- id: tx
  tx: '0x3d433eb87b166e91454b52e82c97971a24f45d15ce469fe66900d9d3541886a5'
  to: '0x0b35d20c9b45f1312f408768bee75150b2b8a80e'
  ok: true
  says: a real pay transaction to this address succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-today
  replay: '0x3d433eb87b166e91454b52e82c97971a24f45d15ce469fe66900d9d3541886a5'
  run: today
  ok: true
  says: the replay reproduces the real receipt, using 96,297 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-8151
  replay: '0x3d433eb87b166e91454b52e82c97971a24f45d15ce469fe66900d9d3541886a5'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit of 101,328, it runs out of gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0b35d20c9b45f1312f408768bee75150b2b8a80e'
  file: src/PaymentGateway.sol
  lines:
  - 250
  - 252
  has: if (recovered != _signer) revert WrongSigner();
  says: the payment signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x0b35d20c9b45f1312f408768bee75150b2b8a80e'
  file: src/PaymentGateway.sol
  line: 86
  has: IERC20(token).safeTransferFrom(msg.sender, receiver, amount);
  says: pay moves the payer's own tokens straight to the receiver
  for:
  - what
  - whose
- id: signer
  call: '0x0b35d20c9b45f1312f408768bee75150b2b8a80e'
  fn: getSigner()(address)
  is: '0x0986ad674f9d0b9af3e6895bdceeb3c7a71e4007'
  says: a signer is set at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0b35d20c9b45f1312f408768bee75150b2b8a80e'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0b35d20c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: PaymentGateway: a real pay used 96,297 of a 101,328 limit and runs out of gas under EIP-8151 in the
    study''s replay; the sender sets the limit, so LOW PQ-18, candidate until a more-gas replay is recorded. Refuter
    agreed; check accepted. Its signer issue is the existing confirmed card paymentgateway-0b35d20c-rotate-signer-before-migrating.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay recovers with ECDSA and requires the stored signer (PaymentGateway.sol 250-252); tx 0x3d433eb8 succeeded with 96,297 of 101,328 gas; the study's replay runs out under EIP-8151"
  claims: "ae4d2f232337b99e09a65c73dd702e21247daa55ec69dca4c2b96a9967dea1a5"
related: []
---

## What happens

The payment gateway moves a payer's tokens to a receiver once the stored signer's ECDSA signature over the payment checks out. A real payment that succeeded today runs out of gas at its sender's limit when replayed under EIP-8151, where a recovery costs more.

## Evidence

- [This payment](https://etherscan.io/tx/0x3d433eb87b166e91454b52e82c97971a24f45d15ce469fe66900d9d3541886a5) used 96,297 of its 101,328 gas limit; replayed under EIP-8151 it runs out of gas.
- [_verifyPayment](https://etherscan.io/address/0x0b35d20c9b45f1312f408768bee75150b2b8a80e#code) recovers the signer with ECDSA and requires it to equal the stored signer.

## Reviewer notes

### Mechanism

pay (PaymentGateway.sol, lines 70-90) checks the token is allowed, calls _verifyPayment, then pulls the amount from msg.sender to the receiver with safeTransferFrom. _verifyPayment (lines 223-256) builds the EIP-712 digest, recovers it with OpenZeppelin ECDSA.recover (the ecrecover builtin, which forwards the remaining gas) and requires the result to equal _signer (getSigner() is 0x0986ad67..., an account with no code at the block). Transaction 0x3d433eb8 from 0x121890d5 called pay for 100 USDC with a gas limit of 101,328 and used 96,297. On the fork engine under EIP-8151 it fails with out-of-gas at that limit. It makes one recovery; the only other call is USDC transferFrom, which checks no signature, so the failure comes from this contract's recovery cost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery uses the ecrecover builtin through OpenZeppelin ECDSA (line 139), which forwards the remaining gas; no replay with more gas is recorded to show it.
- Ruled out: another signed step in the failing transaction: its logs show only a USDC Transfer and this contract's PaymentExecuted; USDC transferFrom checks no signature.
- Ruled out: a separate migration notice on the same contract: the replay with the signer's account given real code reverts, because the recovered address no longer matches; the owner 0xef166182 (an account without code) can replace the signer with updateSigner (lines 167-176). That is its own finding, not this one.
- Ruled out: funds held: the contract holds no ETH at the block; payments go straight from payer to receiver.

### Questions

- No replay of this transaction with more gas (eip8151_more_gas) is recorded; that more gas alone makes it succeed rests on the code forwarding all gas to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

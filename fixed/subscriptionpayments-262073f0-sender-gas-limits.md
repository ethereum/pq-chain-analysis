---
id: subscriptionpayments-262073f0-sender-gas-limits
format: 2
title: Invoice collections sent with a tight gas limit fail once recovery costs more
status: candidate
severity: LOW
justification: A real collect runs out of gas at its sender's limit under EIP-8151; the sender can raise its limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  name: SubscriptionPayments
  code: verified
  code_url: https://etherscan.io/address/0x262073f0f5d14863edc257aa527561301ad5a36d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x408444aa9a0a51da8f267937422b60b17b9ef7e8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Re-estimate under EIP-8151 the gas limit the invoice signer gives collect transactions; today's margin is
  too small.
evidence_level: executed
checks:
- id: sender-src
  source: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 144
  - 146
  has: if (msg.sender != invoiceSigner) { revert UnauthorizedCollector();
  says: collect accepts only the stored invoice signer as its sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 185
  - 190
  has: ECDSA.recover(digest, signature) != invoiceSigner ) { revert InvalidSignature();
  says: collect requires the invoice to be signed by the invoice signer with ECDSA
  for:
  - evidence-1
  - what
- id: all-gas
  source: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which forwards all remaining gas to the precompile
  for:
  - action
  - justification
- id: tx-real
  tx: '0x82268d56a4b74c4945e2bb0bf8a85bbae3206e2d3629626afd2da01bc1c8dac4'
  to: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  ok: true
  says: the collect transaction was sent to this address and succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0x82268d56a4b74c4945e2bb0bf8a85bbae3206e2d3629626afd2da01bc1c8dac4'
  run: today
  ok: true
  says: the replay under today's rules succeeds as the real transaction did
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x82268d56a4b74c4945e2bb0bf8a85bbae3206e2d3629626afd2da01bc1c8dac4'
  run: eip8151
  ok: false
  says: under EIP-8151 with its own gas limit the transaction runs out of gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replay-eth
  replay: '0x3854b4fafb903e024232480926c51a394fcef5642eeba1d9ffadf2c557915ac9'
  run: eip8151
  ok: true
  says: a subscriber's collectETH transaction still succeeds under EIP-8151 with its own gas limit
  for:
  - notes
- id: signer-set
  call: '0x262073f0f5d14863edc257aa527561301ad5a36d'
  fn: invoiceSigner()(address)
  args: []
  is: '0x5cd4b1ea51a0904433843ea42c30ae56ade90fee'
  says: the invoice signer at the block is the account recovered in the real collect transactions
  for:
  - what
- id: signer-eoa
  code: '0x5cd4b1ea51a0904433843ea42c30ae56ade90fee'
  is: empty
  says: the invoice signer's account has no code, so it can still sign and send collect
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-262073f0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: SubscriptionPayments: a real collect, sent only by the invoice signer, runs out of gas under EIP-8151
    at its own gas limit in the published replay, and the code forwards all gas to the recovery. Kept at LOW (PQ-18);
    a candidate, since the record has no run with more gas. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: collect needs the invoice signer as sender and its ECDSA signature (sender-src, recover-src); a real collect runs out of gas under EIP-8151 (tx-real, replay-8151); all gas forwarded (all-gas)"
  claims: "15e26c382855055cfed3b4b7598e575020bec6be68ffe6d7a675bd4a82b44dbf"
related: []
---

## What happens

SubscriptionPayments lets its invoice signer, a plain account, collect subscribers' token payments with its own ECDSA signature. A real collect that succeeded runs out of gas under EIP-8151 at the gas limit its sender gave.

## Evidence

- [collect](https://etherscan.io/address/0x262073f0f5d14863edc257aa527561301ad5a36d#code) accepts only the invoice signer as sender and requires its ECDSA signature.
- [This collect](https://etherscan.io/tx/0x82268d56a4b74c4945e2bb0bf8a85bbae3206e2d3629626afd2da01bc1c8dac4) succeeded; replayed under EIP-8151 with its own gas limit, it runs out of gas.

## Reviewer notes

### Mechanism

collect (lines 125-209) requires msg.sender to be the stored invoiceSigner (line 144), checks deadline, token support and that the amount equals the subscriber's allowance times paymentBps, then recovers the EIP-712 invoice signature with OpenZeppelin ECDSA.recover and requires it to equal invoiceSigner (lines 185-190), and finally pulls the tokens with SafeERC20. The recovery is Solidity's ecrecover (ECDSA.sol line 148), which forwards all remaining gas, and SafeERC20 forwards all gas to the token (line 177): no gas amount is fixed in the code, so the only limit is the one the sender sets. The invoice signer is both the only allowed sender and the signer, so it sets the gas limit of every collect. Transaction 0x82268d56 (block 26,427,022, collect) succeeds as sent and runs out of gas in the EIP-8151 replay with the same limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery uses Solidity ecrecover (ECDSA.sol line 148) and the token call uses call(gas(), ...) (SafeERC20.sol line 177); the scanner found no constant gas on the recovery.
- Ruled out: a failure from the signer's account taking real code: the sender of collect is the signer itself, a plain account; what the signer must do before moving its account to code belongs to this address's separate key-rotation notice, not this card.
- Ruled out: collectETH, which subscribers send themselves: its replayed transaction 0x3854b4fa succeeds under EIP-8151 with its own gas limit.
- Ruled out: another signed step in the failing transaction: it calls collect on this address directly and recovers only the invoice signer.

### Questions

- The published replay record has no run of 0x82268d56 with more gas, so that a higher gas limit makes it succeed rests on the code forwarding all remaining gas to the recovery and the token transfer, not on a replay.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

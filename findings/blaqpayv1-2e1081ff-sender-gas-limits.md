---
id: blaqpayv1-2e1081ff-sender-gas-limits
format: 2
title: BLAQPay payments sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: 'A sender''s gas limit: the recovery gets all the gas left, so a new estimate by the sender fixes
  it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  name: BLAQPayV1
  project: blaqclouds
  code: verified
  code_url: https://etherscan.io/address/0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe53b6f29bc832f1fa6901aed411f770b070ee0f2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Re-estimate the gas limit of processPayment, processPaymentWithPermit2 and processNativePayment calls under
  EIP-8151.
evidence_level: executed
checks:
- id: recover
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 269
  has: address signer = ethSignedMessageHash.recover(signature);
  says: processPayment recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - what
- id: match
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 271
  has: if (signer != trustedSigner) revert InvalidSignature();
  says: the recovered address must be the stored signer
  for:
  - what
- id: transfer
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 281
  has: IERC20(token).safeTransferFrom(msg.sender, merchantWallet, merchantAmount);
  says: the payment moves the customer's own tokens to the merchant
  for:
  - what
  - whose
- id: recover-permit2
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 350
  has: address signer = ethSignedMessageHash.recover(signature);
  says: processPaymentWithPermit2 recovers the signer the same way
  for:
  - action
- id: recover-native
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 457
  has: address signer = ethSignedMessageHash.recover(signature);
  says: processNativePayment recovers the signer the same way
  for:
  - action
- id: oz-ecrecover
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin, which forwards all remaining gas
  for:
  - evidence-1
  - justification
- id: team
  source: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  file: src/ZEUSxPayV1.sol
  line: 67
  has: '@author Blaqclouds, Inc'
  says: the verified source names Blaqclouds as its author
  for:
  - project
- id: paused
  call: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  fn: paused()(bool)
  is: 'false'
  says: payments are not paused at the block
  for:
  - what
- id: tx
  tx: '0x100a1dd1e36b2caa2e911dde3b8379f12f3fa485b789a26e39c41d09169bf3ef'
  to: '0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b'
  ok: true
  says: a real payment called this contract directly and succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0x100a1dd1e36b2caa2e911dde3b8379f12f3fa485b789a26e39c41d09169bf3ef'
  run: today
  ok: true
  says: the replay as sent today succeeds
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x100a1dd1e36b2caa2e911dde3b8379f12f3fa485b789a26e39c41d09169bf3ef'
  run: eip8151
  ok: false
  says: the same transaction with its sender's gas limit fails under EIP-8151
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2e1081ff, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BLAQPayV1: real processPayment 0x100a1dd1 runs out of gas under EIP-8151 at its own limit; ecrecover
    gets all gas; project blaqclouds from the verified @author line; candidate until a more-gas replay; refuter
    agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processPayment recovers via OZ ECDSA (line 269) and compares trustedSigner (271); not paused; replay as in the dossier"
  claims: "dde7ead70f3eff7c9e72edbc6e418a022eb60fa8f70cb00c38befffa47dea441"
- who: "skylenet:T-01a2645f-2eb8-7158-bd60-437e93290338, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth_call of tx 0x100a1dd1 at its parent block succeeds at its 102,306 limit and runs out of gas at 100,306, so +3,100 for a cold recovery breaks it; OZ ecrecover forwards all gas"
  claims: "dde7ead70f3eff7c9e72edbc6e418a022eb60fa8f70cb00c38befffa47dea441"
- who: "skylenet:T-01a26608-2e5f-7085-9286-4aa73d0398a9, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: eth_call at the parent block: the payment succeeds at the sender's 102,306 limit and runs out of gas at 100,306, so its margin is under the study's +3,100 cold recovery; OZ ecrecover forwards all remaining gas"
  claims: "dde7ead70f3eff7c9e72edbc6e418a022eb60fa8f70cb00c38befffa47dea441"
related: [blaqpayv1-2e1081ff-rotate-signer-before-migrating]
---

## What happens

BLAQPayV1 is not paused and moves a customer's tokens to a merchant when the call carries an ECDSA signature of its stored signer. Under EIP-8151 that recovery costs more, and a real payment sent with little gas to spare runs out of gas.

## Evidence

- [processPayment](https://etherscan.io/address/0x2e1081ffb8e4e1467cc4d89e39d19c5044685d5b#code) recovers the signature with ECDSA, which gives the recovery all the gas left.
- [A real payment](https://etherscan.io/tx/0x100a1dd1e36b2caa2e911dde3b8379f12f3fa485b789a26e39c41d09169bf3ef) succeeds today and runs out of gas under EIP-8151 with the limit its sender set.

## Reviewer notes

### Mechanism

processPayment (src/ZEUSxPayV1.sol, lines 236-300) builds the payment hash, recovers the signer with OpenZeppelin ECDSA.recover on line 269 and requires it to equal trustedSigner on line 271, then pulls the customer's tokens to the merchant (line 281). ECDSA.tryRecover calls the ecrecover builtin (ECDSA.sol line 148), which forwards all remaining gas, so no gas amount is fixed in the code. The real transaction 0x100a1dd1... (block 26,386,292) called processPayment directly with a gas limit of 102,306 and used 97,264 (after the refund from the reentrancy guard). On the fork engine it succeeds as sent today and fails with OutOfGasError under EIP-8151 with the same limit; the signer 0xe53b...e0f2 has no code, so the failure is the dearer recovery, not the signer. processPaymentWithPermit2 (line 350) and processNativePayment (line 457) recover the same way.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery goes through the ecrecover builtin (ECDSA.sol line 148), which forwards all gas; no constant gas is given.
- Ruled out: another signed step in the failing transaction: it is a direct call to processPayment; its logs are only a USDT transfer and this contract's PaymentReceived event, and the signer's account has no code.
- Ruled out: the contract being paused: paused() is false at the block.
- Ruled out: the replay run with the signer given real code reverts on the signature check; that is the separate migration notice for the stored signer (setTrustedSigner), already filed as its own card, not this issue.

### Questions

- No replay with more gas (eip8151_more_gas) is in the record for 0x100a1dd1...; that a higher gas limit fixes it rests on the code forwarding all gas to the recovery. A replay with more gas would confirm it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

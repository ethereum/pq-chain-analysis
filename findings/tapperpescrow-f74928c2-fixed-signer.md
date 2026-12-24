---
id: tapperpescrow-f74928c2-fixed-signer
format: 2
title: 'Perp traders lose their profit if the fixed operator key takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Traders need the fixed operator to close or settle at a price; they can''t make it vouch. Collateral still returns.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf74928c22132e904302d71a70666500b88031e6a'
  name: TapPerpEscrow
  code: verified
  code_url: https://etherscan.io/address/0xf74928c22132e904302d71a70666500b88031e6a#code
  copies: 2
  family: 398e53d180d4f102f167cb0e8d2f63db
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the operator account free of real code (an EIP-7702 delegation keeps working), or deploy a new escrow
  with a new operator first.
evidence_level: source
checks:
- id: recover
  source: '0xf74928c22132e904302d71a70666500b88031e6a'
  file: TapPerpEscrow.sol
  line: 1046
  has: if (_recover(digest, cert.signature) != operator) revert InvalidSignature();
  says: certificates must recover to the operator
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xf74928c22132e904302d71a70666500b88031e6a'
  file: TapPerpEscrow.sol
  line: 251
  has: address public immutable operator;
  says: the operator is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0xf74928c22132e904302d71a70666500b88031e6a'
  file: TapPerpEscrow.sol
  lines:
  - 430
  - 437
  has: function cancel(bytes32 groupId) external {
  says: anyone cancels a group after its deadline without a certificate
  for:
  - justification
  - what
- id: refund
  source: '0xf74928c22132e904302d71a70666500b88031e6a'
  file: TapPerpEscrow.sol
  lines:
  - 583
  - 598
  has: _pay(group.token, position.refund, position.collateral);
  says: refund pays collateral back without a certificate
  for:
  - justification
  - what
- id: fallback
  source: '0xf74928c22132e904302d71a70666500b88031e6a'
  file: TapPerpEscrow.sol
  lines:
  - 439
  - 443
  has: if (block.number <= group.fallbackBlock) revert TooEarly();
  says: fallbackSettleGroup settles an active group after its fallback block without a certificate
  for:
  - justification
  - what
- id: claim
  source: '0xf74928c22132e904302d71a70666500b88031e6a'
  file: TapPerpEscrow.sol
  lines:
  - 570
  - 581
  has: _pay(group.token, position.payout, payout);
  says: claim pays out without a certificate
  for:
  - justification
  - what
- id: pull
  source: '0xf74928c22132e904302d71a70666500b88031e6a'
  file: TapPerpEscrow.sol
  line: 405
  has: _pullExact(group.token, msg.sender, input.collateral, msg.value);
  says: collateral comes from the users who open positions
  for:
  - whose
- id: op
  call: '0xf74928c22132e904302d71a70666500b88031e6a'
  fn: operator()(address)
  is: '0x5de5c0acfb9efbb380ab256431b14b2de532d931'
  says: the operator at the block
  for:
  - notes
- id: op-code
  code: '0x5de5c0acfb9efbb380ab256431b14b2de532d931'
  is: empty
  says: the operator has no code today
  for:
  - action
- id: who-sends
  source: '0xf74928c22132e904302d71a70666500b88031e6a'
  file: 'TapPerpEscrow.sol'
  line: 520
  has: 'position.owner != msg.sender'
  says: 'the position''s owner sends the close'
  for:
  - what
  - justification
  - notes
- id: settle-cert
  source: '0xf74928c22132e904302d71a70666500b88031e6a'
  file: 'TapPerpEscrow.sol'
  line: 485
  has: '_verifyAndConsumeCertificate('
  says: 'settling at a price needs the operator''s certificate'
  for:
  - what
  - justification
  - evidence-1
- id: fallback-equity
  source: '0xf74928c22132e904302d71a70666500b88031e6a'
  file: 'TapPerpEscrow.sol'
  line: 446
  has: 'group.longOpenEquity = group.longOpenCollateral;'
  says: 'the fallback values open positions at their collateral, with no price'
  for:
  - what
  - justification
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-f74928c2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TapPerpEscrow: the operator is fixed at deployment and each certificate is checked in the same
    call that uses it (not PQ-15); if the operator takes code, users still get their collateral (2,005 USDT units)
    out after the deadlines: liveness, a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: closePosition and settleGroup need the immutable operator's certificate; the unsigned fallback values positions at collateral, so profits are lost"
  claims: "a80f0a6832385839ef9973e7ea9a3857c158682e27f6252a0519446defdb5957"
related: []
---

## What happens

Traders here close and settle positions only with a price signed by an operator key set at deployment, which no function replaces. If that key's account takes real code, traders can't take a profit: after a deadline a fallback only returns collateral. Traders can't make the operator vouch.

## Evidence

- [closePosition and settleGroup](https://etherscan.io/address/0xf74928c22132e904302d71a70666500b88031e6a#code) require a certificate whose ECDSA signature recovers to the immutable operator.
- [fallbackSettleGroup](https://etherscan.io/address/0xf74928c22132e904302d71a70666500b88031e6a#code) needs no signature after its deadline, and counts each open position at its collateral, with no profit or loss.

## Reviewer notes

### Mechanism

_verifyAndConsumeCertificate (TapPerpEscrow.sol lines 1023-1048) recovers the certificate with ecrecover (_recover, 1058-1074) and requires operator, an immutable set in the constructor (251, 269). createGroup, openPosition, activate, settleGroup, closePosition and liquidatePosition call it. cancel (430-437), refund (583-598), fallbackSettleGroup (439+) and claim (570-581) take no certificate and rely only on block deadlines, so collateral can leave without the operator. closePosition is the position owner's own call and settleGroup anyone's; neither calls the operator, so its code cannot run first and vouch: third-party. The fallback sets each side's equity to its open collateral, so a winner loses its gain but nothing locks: impact stays liveness.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for the operator: _recover uses ecrecover only.
- Ruled out: funds locked: cancel/refund and fallbackSettleGroup/claim need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: traders lose and cannot make the key vouch, and no direct call replaces it.

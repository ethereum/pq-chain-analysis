---
id: zklinkfastpool-bdc4dd4d-sender-gas-limits
format: 2
title: zkLink fast pool transfers estimated before EIP-8151 run out of gas
status: candidate
severity: LOW
justification: Transfers estimated before activation and mined after it run out of gas; later estimates carry the
  new cost.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  name: ZklinkFastPool
  project: zklink
  code: verified
  code_url: https://etherscan.io/address/0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1423325
  whose: operator
  basis: held
activity:
  txs_90d: 482
impact: liveness
action: Have the sender 0x1304...1e9b re-estimate each fast transfer after activation and resend any that ran out
  of gas.
evidence_level: source
checks:
- id: zk
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: contracts/core/ZklinkFastPool.sol
  line: 215
  has: require(to == ZKLINK_ADDRESS,"invalid zklink address");
  says: a fast transfer goes only to the stored zkLink contract
  for:
  - what
- id: zkaddr
  call: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  fn: ZKLINK_ADDRESS()(address)
  args: []
  is: '0x35d173cdfe4d484bc5985fda55fabad5892c7b82'
  says: the pool serves the zkLink contract 0x35d1...7b82
  for:
  - what
- id: two
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: contracts/core/ZklinkFastPool.sol
  line: 216
  has: require(allSigners.length >=2, "invalid allSigners length");
  says: at least two signatures are needed
  for:
  - what
- id: recover
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: contracts/core/ZklinkFastPool.sol
  line: 226
  has: address signer = ECDSA.recover(operationHash, signatures[index]);
  says: fastTransferErc20 recovers each signature in a loop
  for:
  - evidence-3
  - justification
  - what
- id: allowed
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: contracts/core/ZklinkFastPool.sol
  line: 228
  has: require(isAllowedSigner(signer),"not allowed signer");
  says: each recovered address must be one of the pool's signers
  for:
  - what
- id: oz-ecr
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recover is a plain ecrecover with no gas amount set in code
  for:
  - evidence-3
  - justification
  - what
- id: guard
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: '@openzeppelin/contracts/security/ReentrancyGuard.sol'
  lines:
  - 65
  - 68
  has: _status = _NOT_ENTERED;
  says: the reentrancy guard restores its slot, which refunds gas, so gas used is below the peak
  for:
  - evidence-1
  - justification
- id: fast-pay
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: contracts/core/ZklinkFastPool.sol
  line: 239
  has: require(IERC20(params.token).balanceOf(address(this)) >= params.amount
  says: fast transfers pay from the pool's own balance
  for:
  - whose
- id: autoclaim
  source: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  file: contracts/core/ZklinkFastPool.sol
  line: 253
  has: IZkLink(to).withdrawPendingBalance(payable(address(this)), tokenId, actualPendingBalance);
  says: the pool claims the repaid balance back to itself
  for:
  - whose
- id: sender
  code: '0x1304d7cb5e86266ed02d4a766dd56bd57a571e9b'
  is: empty
  says: the account that sends the fast transfers has no code and sets its own gas limits
  for:
  - action
  - evidence-2
  - what
- id: sender-nonce
  nonce: '0x1304d7cb5e86266ed02d4a766dd56bd57a571e9b'
  is: 7264
  says: the sender has nonce 7264 at the block
  for:
  - action
- id: notsigner
  call: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  fn: isAllowedSigner(address)(bool)
  args:
  - '0x1304d7cb5e86266ed02d4a766dd56bd57a571e9b'
  is: false
  says: the sender is not one of the pool's signers
  for:
  - action
  - what
- id: c0
  code: '0xa783ac7cb07f4750cacf51757bf51e27124faf6c'
  is: empty
  says: the first recovered signer has no code
  for:
  - notes
- id: c1
  code: '0x6b4c1234b4d58f014a401311aed28b4e8085f9eb'
  is: empty
  says: the second recovered signer has no code
  for:
  - notes
- id: tx1
  tx: '0x59f8291d3269c00a6a1709dc384e312566907c6492fb1f679f5a188533cde379'
  to: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  ok: true
  says: a real fast transfer (limit 238,049, used 231,409) sent to this pool succeeds today
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0x27a1f56ea2c30852aee50149204a8d91f9ed77d23560ab715e45e5e4be9ce7d6'
  to: '0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1'
  ok: true
  says: the latest fast transfer before the block (limit 220,721, used 214,285) succeeds today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 raises the price of a recovery
  for:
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
- who: r-bdc4dd4d, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ZklinkFastPool (operator''s money: pays from its own 1,424,723 USDT and claims repayments). fastTransferErc20
    has no caller check and recovers two stored signers (signers(0), signers(1)) with plain ecrecover given all
    gas; both cold (+6,200 under EIP-8151). LOW PQ-18, impact liveness, candidate (no replay in the dossier). The
    sender 0x1304...1e9b (EOA, not a signer) estimates each transfer (gap 6,436-6,640 above use); the reentrancy
    guard refunds 2,800, so peak headroom is at most ~3,600-5,700, below 6,200: transfers estimated before activation
    and mined after it run out of gas; the card is narrowed to those. Consistent with the filed zkLink cards. Refuter
    agreed with no objection; on its note the reader attached the guard check to evidence-1 and the justification
    and resubmitted ACCEPTED.'
related: []
---

## What happens

This zkLink pool pays a fast withdrawal once two of its three signers sign it; an account that is not a signer sends each one and sets its gas limit. Under EIP-8151 each of the two recoveries costs more: transfers estimated before activation and mined after it run out of gas.

## Evidence

- [A real fast transfer](https://etherscan.io/tx/0x59f8291d3269c00a6a1709dc384e312566907c6492fb1f679f5a188533cde379) from this pool, sent with a gas limit close to what it used, succeeds today.
- [The latest one before the block](https://etherscan.io/tx/0x27a1f56ea2c30852aee50149204a8d91f9ed77d23560ab715e45e5e4be9ce7d6) is sent the same way by the same account and succeeds today.
- [fastTransferErc20](https://etherscan.io/address/0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1#code) recovers each signature with ecrecover given all gas.

## Reviewer notes

### Mechanism

fastTransferErc20 (ZklinkFastPool.sol 205-257) requires to == ZKLINK_ADDRESS (215) and at least two signatures (216), recovers each with ECDSA.recover (226), a plain ecrecover given all remaining gas (ECDSA.sol 139), requires an allowed signer (228), then calls zkLink's acceptERC20 from the pool's own balance (239-240) and may claim the repaid balance back (253). No caller check: 0x1304...1e9b (no code, not a signer, has nonce 7264) sends them. Six of its fast transfers in blocks 26,410,748-26,438,455 had limits 6,435-6,640 above the gas used (e.g. 0x59f8...e379: 238,049 for 231,409; 0x27a1...e7d6: 220,721 for 214,285) at different used gas: it estimates each transfer. Each recovers two signatures of signers with no code (2 recoveries per transaction in the trace window). Under EIP-8151 a cold recovery costs 3,100 more, so 6,200 more per transfer. Gas used is after refunds, and the nonReentrant guard restores its slot (ReentrancyGuard.sol 65-68), which refunds gas; so less than 6,640 was spare at the peak, and a limit estimated before activation is too low after it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: ECDSA.sol line 139 is a plain ecrecover given all gas; no literal gas in the pool's source.
- Ruled out: a bundled step that checks the same signer: the cited transactions call fastTransferErc20 on this address directly; the inner zkLink call (acceptERC20) is sent by the pool itself and the trace window shows two recoveries per transaction, both by this code, of the pool's signers.
- Ruled out: code at a signer: the two signers recovered (0xa783...af6c, 0x6b4c...f9eb) have no code; the shortfall is the recovery's price alone, so an EIP-7702 delegation changes nothing.
- Ruled out: a lasting stop: limits track each transfer's own use (6 transfers, 6,435-6,640 above), so the sender estimates each one and later estimates include the new price.
- Ruled out: the signers' migration notice is the separate card zklinkfastpool-bdc4dd4d-fixed-signer (whose: operator), consistent with this one; zkLink's own contract has its card zklink-35d173cd-signature-rechecked; not folded here.
- Ruled out: the old card's claim that 0x59f8...e379 was executed: no replay of it is in the dossier, so the card cites none and stays a candidate.

### Questions

- No replay of this pool's transactions is in the dossier. That 0x59f8...e379 (limit 238,049, used 231,409) and 0x27a1...e7d6 (limit 220,721, used 214,285) run out of gas under EIP-8151 as sent rests on their receipts, the price of two cold recoveries (6,200 more) and the reentrancy guard's refund; that a higher limit makes them pass rests on the code forwarding all gas. A replay (today, eip8151, eip8151_more_gas) would settle both and measure how much more gas they need.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

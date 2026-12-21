---
id: localcoinswapethereumescrow-da8b21b9-own-signature-only-exit
format: 2
title: Escrow parties who take real code cannot authorise the arbitrator's ruling
status: confirmed
severity: INFORMATIONAL
justification: Only the arbitrator sends resolveDispute, which needs a party's ECDSA signature, so that party cannot vouch
  first.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  name: LocalCoinSwapEthereumEscrow
  project: localcoinswap
  code: verified
  code_url: https://etherscan.io/address/0xda8b21b94668300ddbc0ecbaf57530d396287848#code
  copies: 1
  upgradeable: 'no'
  admin: '0x665f3e7a712c470c7c5036ed0f762f936dfe36a7'
value:
  usd: 2215
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Tell buyers and sellers to finish open trades, by release or cancel, before moving their accounts to real code.
evidence_level: source
checks:
- id: relay-seller
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  lines:
  - 419
  - 426
  has: return doSellerCancel(_tradeID, _seller, _buyer, _value, _fee, _additionalGas);
  says: a seller's cancel runs only when the relayed signature recovers the seller
  for:
  - what
  - notes
- id: no-direct
  selector: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  fn: sellerCancel(bytes16,address,address,uint256,uint16)
  absent: true
  says: there is no direct sellerCancel function in the runtime code
  for:
  - notes
- id: resolve
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  line: 158
  has: require(_signature == _buyer || _signature == _seller, "Must be buyer or seller");
  says: the arbitrator resolves a dispute only with a signature that recovers the buyer or the seller
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: ecrecover
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  line: 694
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: every signature is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: buyer-cancel
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  lines:
  - 229
  - 238
  has: return doBuyerCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: the buyer can cancel by a direct call, which returns the ETH to the seller
  for:
  - action
  - what
  - notes
- id: release
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  lines:
  - 193
  - 202
  has: return doRelease(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: the seller can release to the buyer by a direct call
  for:
  - action
  - what
  - notes
- id: fund
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  line: 123
  has: require(msg.value == _value && msg.value > 0, "Incorrect ether sent");
  says: each escrow is funded with the trade's ETH when it is created
  for:
  - whose
- id: fees
  call: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  fn: feesAvailableForWithdraw()(uint256)
  is: '0'
  says: none of the held ETH is counted as the operator's fees
  for:
  - evidence-2
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  is: '1227367344531644789'
  says: the escrow holds about 1.23 ETH
  for:
  - evidence-2
  - what
  - whose
- id: team
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  line: 3
  has: /// @title localcoinswap.com
  says: the verified source names LocalCoinSwap as its author
  for:
  - project
- id: arb-gate
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  line: 74
  has: require(msg.sender == arbitrator, "Must be arbitrator");
  says: onlyArbitrator admits only the stored arbitrator as the sender
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: resolve-gate
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  line: 153
  has: ) external onlyArbitrator {
  says: resolveDispute carries the onlyArbitrator modifier
  for:
  - evidence-1
  - justification
  - what
  - notes
- id: batch-open
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  lines:
  - 271
  - 284
  has: 'uint128 _additionalGas = uint128(msg.sender == relayer ? GAS_batchRelayBaseCost / _tradeID.length : 0);'
  says: batchRelay is public and admits any sender; the relayer only gets a gas allowance
  for:
  - what
  - notes
- id: dispute-pay
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  lines:
  - 179
  - 182
  has: _buyer.transfer(_buyerAmount);
  says: a ruling pays the parties with 2,300-gas transfers the arbitrator sends
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus
    3,100 cold or 200 warm
  for:
  - justification
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da8b21b9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: What happens: it should say the escrow is dormant (no signed instruction after block 11,058,587
    in 2020, no call in the 90 days to the block) and that the live relayer key could still open new escrows; the
    rules require a restartable dormant contract''s notice to state its dormancy'
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LocalCoinSwap ETH escrow: a seller cancels only through a relayed signature, and the arbitrator
    settles a dispute only with the buyer''s or seller''s signature; direct calls cover neither. Moved to own-signature-only-exit,
    PQ-16 INFORMATIONAL: a party whose account takes real code unprepared loses both. The relayer key''s own notice
    is ruled out, not filed. Refuter''s only objection was that the card should call the escrow dormant: overruled,
    the card claims no activity and the live relayer key can still open escrows, so no guard shuts the signed paths.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: doSellerCancel is reached only from relay (line 425) after ecrecover-only recoverAddress (686-695) returns the seller; resolveDispute line 158 needs the buyer's or seller's signature"
  claims: "9565402b41663824278e4983caaa135d40a656f9ac5dac4fa7302f8eae02bcb9"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveDispute is onlyArbitrator (lines 74, 153) and needs a buyer or seller ecrecover (158, 694); the seller sends its own cancel via batchRelay; node reads pass"
  claims: "13dc3631a21554ca6d1c1d3a6a42c8b8cd54d71f960fd3fd8d24a8b8cf0f82aa"
related: []
---

## What happens

The arbitrator settles a disputed trade only with the buyer's or seller's ECDSA signature, and only the arbitrator sends that call. A party with real code could vouch only if that transaction called its wallet first, which nothing makes happen. The seller can send its own cancel.

## Evidence

- [resolveDispute](https://etherscan.io/address/0xda8b21b94668300ddbc0ecbaf57530d396287848#code) runs only for the arbitrator and only with a signature that recovers the buyer or the seller.
- The [escrow](https://etherscan.io/address/0xda8b21b94668300ddbc0ecbaf57530d396287848) holds about 1.23 ETH, none of it counted as the operator's fees.

## Reviewer notes

### Mechanism

resolveDispute (lines 143-184) is onlyArbitrator (lines 74, 153). It recovers a signature over (tradeID, 6) with a plain ecrecover (line 694), requires it to be the buyer or the seller (line 158), and pays the parties by 2,300-gas transfers (lines 179, 182). Under the amended text a party whose account has real code recovers only if its own code vouched earlier in the same transaction. The sender is always the arbitrator, never the party, so the party's code runs first only if the arbitrator's transaction calls it, which nothing in the contract makes happen. Warming does not help: the recovery fails on the missing vouch, not on its cost. The seller's cancel has no direct function and runs only through a relayed seller signature (lines 419-426), but batchRelay is public and admits any sender (lines 271-284), so a seller with real code can send it itself after its own code vouches: that path is covered. Release by the seller (193-202) and cancel by the buyer (229-238) stay direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the party sending the ruling itself: resolveDispute admits only the arbitrator (lines 74, 153).
- Ruled out: the seller's cancel as a lock: batchRelay admits any sender (lines 271-284), so the seller can send it and vouch first.
- Ruled out: an ERC-1271 path: recoverAddress is a plain ecrecover (line 694).
- The 2,300-gas payouts of a ruling (lines 179, 182) are a second lock for a receiver whose code cannot take the stipend; it is not rated here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: #3673: kept in findings/ with unfixed: no-vouch under the lead's ruling: only the arbitrator sends resolveDispute, so the signing party cannot vouch.

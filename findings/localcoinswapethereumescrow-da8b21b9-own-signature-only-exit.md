---
id: localcoinswapethereumescrow-da8b21b9-own-signature-only-exit
format: 2
title: Escrow parties moving to real code lose seller cancel and disputes
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a buyer or seller moves to real code before acting; a seller's ETH then waits on the
  buyer.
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
action: Tell sellers and buyers to cancel, release or authorise a dispute before they move their accounts to real
  code.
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
  - action
  - evidence-1
  - justification
  - what
- id: no-direct
  selector: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  fn: sellerCancel(bytes16,address,address,uint256,uint16)
  absent: true
  says: there is no direct sellerCancel function in the runtime code
  for:
  - what
- id: resolve
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  line: 158
  has: require(_signature == _buyer || _signature == _seller, "Must be buyer or seller");
  says: the arbitrator resolves a dispute only with a signature that recovers the buyer or the seller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  line: 694
  has: return ecrecover(_prefixedHash, _v, _r, _s);
  says: every signature is recovered with ecrecover only
  for:
  - evidence-1
  - what
- id: buyer-cancel
  source: '0xda8b21b94668300ddbc0ecbaf57530d396287848'
  file: LocalCoinSwapEthereumEscrow.sol
  lines:
  - 229
  - 238
  has: return doBuyerCancel(_tradeID, _seller, _buyer, _value, _fee, 0);
  says: the buyer can cancel by a direct call, which returns the ETH to the seller
  for:
  - justification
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
related: []
---

## What happens

This escrow holds 1.23 ETH, none of it counted as fees. A seller cancels only by a relayed signature, and the arbitrator settles a dispute only with the buyer's or seller's signature. A party whose account takes real code loses both; an EIP-7702 delegation keeps working.

## Evidence

- [relay](https://etherscan.io/address/0xda8b21b94668300ddbc0ecbaf57530d396287848#code) runs a seller's cancel only when the signature recovers the seller.
- [resolveDispute](https://etherscan.io/address/0xda8b21b94668300ddbc0ecbaf57530d396287848#code) requires that the signature recover the buyer or the seller.

## Reviewer notes

### Mechanism

batchRelay (lines 271-301) passes each signed instruction to relay (389-435), which recovers the signer with ecrecover over a prefixed hash (recoverAddress, 686-695). If it is the seller, instruction 3 runs doSellerCancel (424-426), which returns the escrowed ETH to the seller after the payment window. No external function calls doSellerCancel directly: the direct functions are release and sellerRequestCancel for the seller, disableSellerCancel and buyerCancel for the buyer. resolveDispute (143-184) is callable only by the arbitrator and requires a signature over (tradeID, 6) that recovers the buyer or the seller (line 158). Under EIP-8151 a party whose account has real code no longer recovers, so a seller loses its own cancel and a party cannot authorise arbitration. The seller's ETH can still leave by the buyer's buyerCancel, by the seller releasing to the buyer, or by the arbitrator with the other party's signature. Every payout is a 2,300-gas transfer (line 462, 179, 182), so new code that cannot take such a transfer receives nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-19 (the row's old issue): it needs the same act open by a direct call; a seller's cancel and a dispute authorisation have none, while release, sellerRequestCancel, disableSellerCancel and buyerCancel do (lines 193-256).
- Ruled out: ERC-1271 or a code-size branch: recoverAddress uses ecrecover only (lines 686-695).
- Ruled out: Upgrade: the contract is not a proxy and has no upgrade path; the owner can only change the arbitrator, relayer, owner and cancellation time (lines 315-337).
- Ruled out: Opening an escrow needs the relayer's signature (line 119); the owner can replace the relayer with setRelayer (line 327). That is a separate rotate-before-migrating notice for the relayer key, not this card. The relayer and arbitrator are the same EOA, 0x877cf5f02497607e0b4e4e6aaf6c275648cd5ce5, with no code at the block.
- Ruled out: Breaks by itself: the recovery is plain ecrecover with all gas, no fixed gas amount; no replays are listed in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: csdusdcsettlement-8863f0c4-signature-rechecked
format: 2
title: CSD sellers lose payment if a buyer's account takes real code after the lock
status: confirmed
severity: CRITICAL
justification: Settlement re-checks the buyer's signature; a buyer with real code voids it and the USDC refunds.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  name: CsdUsdcSettlement
  code: verified
  code_url: https://etherscan.io/address/0x8863f0c477a30bb5a2077c813f42250d7fbefcb9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 143
impact: funds-loss
action: Deploy a settlement that does not re-check the buyer's ECDSA signature at settlement, and move trading to
  it.
evidence_level: source
checks:
- id: lockrecover
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  line: 319
  has: if (_recover(authHash, authSig) != auth.buyer) revert BadSignature();
  says: the lock requires the buyer's ECDSA signature on the authorization
  for:
  - justification
  - what
- id: settlewindow
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  lines:
  - 479
  - 480
  has: block.timestamp > lockedUntil[authHash]
  says: settlement is possible only until lockedUntil
  for:
  - justification
- id: settlerecover
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  line: 483
  has: if (_recover(authHash, authSig) != auth.buyer) revert BadSignature();
  says: settlement recovers the buyer's signature again
  for:
  - action
  - evidence-1
  - justification
  - what
- id: settlepay
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  line: 504
  has: auth.sellerUsdcRecipient, auth.usdcAmount
  says: settlement pays the seller's recipient
  for:
  - what
  - whose
- id: earlyrecover
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  line: 429
  has: _recover(hashCsdUsdcEarlyRelease(release), releaseSig) != auth.buyer
  says: early release also needs the buyer's ECDSA signature
  for:
  - what
- id: refundtime
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  line: 372
  has: if (block.timestamp <= lockedUntil[authHash])
  says: the refund opens only after lockedUntil
  for:
  - justification
  - what
- id: refundbuyer
  source: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  file: contracts/CsdUsdcSettlement.sol
  line: 385
  has: transfer(auth.buyer, amount)
  says: the refund pays the buyer
  for:
  - evidence-1
  - justification
  - what
- id: total
  call: '0x8863f0c477a30bb5a2077c813f42250d7fbefcb9'
  fn: totalLocked()(uint256)
  is: '0'
  says: no USDC was locked at the block
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-8863f0c4, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: CsdUsdcSettlement: a buyer''s ECDSA-signed authorization locks USDC; the seller pays CSD on its chain
    and settleCsdUsdc re-recovers the buyer''s signature (line 483) before paying the seller. A buyer that moves
    to real code after the lock voids it, and refundExpiredLock returns the USDC to the buyer. PQ-15, CRITICAL:
    no admin, no proxy, the seller loses. No USDC locked at the block (stated). Fix: a settlement that does not
    re-check the buyer''s signature. Refuter agreed with no objection; no correction. The replays are not cited
    (one bundles the same signer, one fails on gas: the address''s sender-gas-limits row).'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleCsdUsdc is open to anyone and re-recovers the buyer (settlerecover, line 483) by plain ecrecover with all gas; the seller loses and only the buyer's code could vouch"
  claims: "aee4e3df668829dc335286db940231e520b9b3ee450f5fac97943a4c1ea4764c"
related: []
---

## What happens

A buyer's signature locks USDC; the seller then pays CSD on its chain and settleCsdUsdc pays the seller. If the buyer's account takes real code, settlement fails. No USDC was locked at the block. Only the buyer's own code could vouch, which the seller cannot make it do.

## Evidence

- [settleCsdUsdc](https://etherscan.io/address/0x8863f0c477a30bb5a2077c813f42250d7fbefcb9#code) requires the recovered buyer signature before it pays the seller; [refundExpiredLock](https://etherscan.io/address/0x8863f0c477a30bb5a2077c813f42250d7fbefcb9#code) pays the buyer once the lock ends.

## Reviewer notes

### Mechanism

_lock (lines 307-349) requires _recover(authHash, authSig) == auth.buyer (line 319), pulls USDC from the buyer and sets lockedUntil. The seller then pays CSD to sellerCsdScriptHash on the CSD chain. settleCsdUsdc (lines 471-512) runs only while block.timestamp <= lockedUntil (line 479), recovers the same authSig again and requires the buyer (line 483), checks an SPV proof that the payment came after the lock, and transfers usdcAmount to sellerUsdcRecipient. releaseEarly (line 429) also needs a fresh signature from the buyer. _recover (line 790) is a plain ecrecover with no ERC-1271 path. Under EIP-8151 a buyer whose account holds real code recovers to nothing, so both seller paths revert. After lockedUntil, anyone can call refundExpiredLock (lines 367-386), which sends the USDC to auth.buyer. The contract has no owner and no upgrade path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an admin or upgrade path that could rescue a stuck trade: the source has no owner or admin role, and the tool reads it as not upgradeable.
- Ruled out: citing replay 0xcb5a8fb4… (fails only with code at the signer): the transaction is sent to its own sender's address (a delegated account batch), so other steps may check the same signer; not cited.
- Ruled out: replay 0xebe1ecc7… fails under EIP-8151 alone, a gas-limit issue covered by the separate sender-gas-limits card on this address.
- Ruled out: the buyer taking the USDC back without migrating while the seller can settle: refundExpiredLock requires block.timestamp > lockedUntil, and settlement is allowed only up to lockedUntil.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.

---
id: swatx-dc18b6be-signed-shortcut-lost
format: 2
title: SWATX exchange makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker whose account takes real code loses signed orders; placing the order on chain still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc18b6bee2cc3b77924ac828f28bfdda542d90e8'
  name: SWATX
  code: verified
  code_url: https://etherscan.io/address/0xdc18b6bee2cc3b77924ac828f28bfdda542d90e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48850f503412d8a6e3d63541f0e225f04b13a544'
value:
  usd: 369
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to place orders on chain with order() before moving their accounts to real code.
evidence_level: source
checks:
- id: sigtrade
  source: '0xdc18b6bee2cc3b77924ac828f28bfdda542d90e8'
  file: SWATX.sol
  line: 264
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user)
  says: trade accepts an on-chain order or an ECDSA signature by the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0xdc18b6bee2cc3b77924ac828f28bfdda542d90e8'
  file: SWATX.sol
  line: 256
  has: orders[msg.sender][hash] = true;
  says: order() lets the maker place the order on chain by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sigcancel
  source: '0xdc18b6bee2cc3b77924ac828f28bfdda542d90e8'
  file: SWATX.sol
  line: 316
  has: orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts the on-chain order or an ECDSA signature by the caller
  for:
  - justification
  - what
- id: deposit
  source: '0xdc18b6bee2cc3b77924ac828f28bfdda542d90e8'
  file: SWATX.sol
  line: 223
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: deposits are credited to each user's own balance
  for:
  - what
  - whose
- id: withdraw
  source: '0xdc18b6bee2cc3b77924ac828f28bfdda542d90e8'
  file: SWATX.sol
  lines:
  - 227
  - 230
  has: if (!msg.sender.call.value(amount)()) throw;
  says: withdraw pays the caller its own ETH balance with all gas and takes no signature
  for:
  - what
- id: withdrawtoken
  source: '0xdc18b6bee2cc3b77924ac828f28bfdda542d90e8'
  file: SWATX.sol
  lines:
  - 242
  - 246
  has: if (!Token(token).transfer(msg.sender, amount)) throw;
  says: withdrawToken pays the caller its own token balance and takes no signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dc18b6be, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SWATX (EtherDelta copy): trade and cancelOrder accept an order stored with order() or the maker''s
    ECDSA signature; a maker with real code keeps order() and signature-free withdrawals. PQ-19, INFORMATIONAL (re-rated
    from LOW). Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SWATX.sol:264 accepts orders[user][hash] or ecrecover==user; order() (256) stores by direct call; cancelOrder (316) same test; withdraw/withdrawToken (227-246) take no signature."
  claims: "dc1e0b39ba91c4c070ddfea77da08f391e9ca2039e0774640504fe69fccc733c"
related: []
---

## What happens

This exchange fills a maker's order when the maker placed it on chain or signed it with ECDSA. A maker whose account takes real code loses signed orders and cancels; orders placed on chain still trade, and an EIP-7702 delegation keeps working. Withdrawals need no signature.

## Evidence

- [trade](https://etherscan.io/address/0xdc18b6bee2cc3b77924ac828f28bfdda542d90e8#code) accepts an order stored by order() or one whose ECDSA signature recovers to the maker.

## Reviewer notes

### Mechanism

trade (SWATX.sol line 264) accepts the order when orders[user][hash] is set or ecrecover of the signed hash equals user; tradeBalances then moves balances between maker and taker. order (lines 254-258) sets orders[msg.sender][hash] by a direct call. availableVolume (line 300) uses the same test as a view. cancelOrder (line 316) accepts the stored order or an ECDSA signature by msg.sender, so a maker with real code cancels by calling order() and then cancelOrder. deposit, withdraw, depositToken and withdrawToken (lines 222-248) are direct calls by the user; withdraw forwards all gas with call.value. The admin (0x4885...a544 at the block) can only change the admin, fee account, account-levels contract and lower fees; it cannot change the order check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: trade, availableVolume and cancelOrder compare ecrecover with the user and ask no contract (lines 264, 300, 316).
- Ruled out: funds locked: withdraw and withdrawToken are direct calls by the depositor with no signature (lines 227-248); withdraw forwards all gas.
- Ruled out: fixed gas: ecrecover is called with all gas from Solidity source; no constant gas amount.
- Ruled out: a rated signature finding: a taker holding a signed order has not acted on it until trade runs, and the maker can already cancel it without migrating.
- Ruled out: dormancy: the dossier shows no call in the 90 days to the block and recoveries only in 2019 (blocks 7,906,944 to 7,986,057); the address still holds about 0.2 ETH credited to depositors, and the path stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

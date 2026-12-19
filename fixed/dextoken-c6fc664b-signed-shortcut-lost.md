---
id: dextoken-c6fc664b-signed-shortcut-lost
format: 2
title: DexToken exchange stops taking signed orders from makers with real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed orders of makers whose accounts take real code stop counting; posting orders on chain
  keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6fc664bc7ff345298871bd59c2598e537566fc9'
  name: DexToken
  code: verified
  code_url: https://etherscan.io/address/0xc6fc664bc7ff345298871bd59c2598e537566fc9#code
  copies: 3
  family: c5fe41e2276fb738dc961923289a2a71
  upgradeable: 'no'
  admin: '0x66527c1ca4d42b5134eb68dccd84cd731c683a09'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to post orders on chain with order() instead of signing them before their accounts take real
  code.
evidence_level: source
checks:
- id: signed-order
  source: '0xc6fc664bc7ff345298871bd59c2598e537566fc9'
  file: DexToken.sol
  line: 257
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade() takes an order posted on chain or one signed with ECDSA by the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: post-order
  source: '0xc6fc664bc7ff345298871bd59c2598e537566fc9'
  file: DexToken.sol
  lines:
  - 247
  - 250
  has: orders[msg.sender][hash] = true;
  says: order() lets a maker post an order on chain with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0xc6fc664bc7ff345298871bd59c2598e537566fc9'
  file: DexToken.sol
  line: 309
  has: orders[msg.sender][hash] ||
  says: cancelOrder accepts the caller's own posted order without a signature
  for:
  - what
- id: withdraw
  source: '0xc6fc664bc7ff345298871bd59c2598e537566fc9'
  file: DexToken.sol
  lines:
  - 220
  - 225
  has: msg.sender.call.value(amount)()
  says: withdraw pays the caller its own balance with all gas and takes no signature
  for:
  - what
- id: deposits
  source: '0xc6fc664bc7ff345298871bd59c2598e537566fc9'
  file: DexToken.sol
  line: 216
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: what the contract holds is credited to its depositors
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc6fc664bc7ff345298871bd59c2598e537566fc9'
  is: '0'
  says: the address holds no ether at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6fc664b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DexToken (verified exchange): trade, availableVolume and cancelOrder fall back to an ECDSA recovery
    of the maker only when the order was not posted on chain, and order() posts it with no signature; withdraw and
    withdrawToken need none. A maker whose account takes real code loses only signed orders: a migration notice
    (PQ-19), re-rated from the old LOW to INFORMATIONAL. It holds no ether at the block and the explorer shows only
    its creation, which the card does not call dormant without a check. Its copy in use, Afrodex 0xe8fff15b, gets
    a row added from this one. The refuter agreed. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade() (DexToken.sol:257) fills orders posted via order() (247-250) or ECDSA-signed by the maker; order, cancelOrder (309), withdraw and withdrawToken need no signature; no ERC-1271"
  claims: "e4a63db468616405a55ea75c21dd71c9325392da43726e70c6256962af1385ef"
related: []
---

## What happens

This exchange fills a maker's order if the maker posted it on chain or signed it with ECDSA. A maker whose account takes real code can no longer sign orders; posting them on chain, cancelling and withdrawing still work. An EIP-7702 delegation keeps working. It holds no ether at the block.

## Evidence

- [trade()](https://etherscan.io/address/0xc6fc664bc7ff345298871bd59c2598e537566fc9#code) accepts an order posted with order() or one whose ECDSA signature recovers the maker.

## Reviewer notes

### Mechanism

trade() (lines 253-264) hashes the order with sha256(this, ...) and fills it if orders[user][hash] is set, which order() (lines 247-251) does for msg.sender without a signature, or if ecrecover over the eth_sign prefix of the hash equals user. availableVolume (line 293) uses the same test. cancelOrder (line 309) accepts the caller's posted order or its signature. Under EIP-8151 the recovery returns nothing for a maker with real code, so its signed orders stop filling; order(), cancelOrder for posted orders, withdraw (call with all gas) and withdrawToken take no signature. No ERC-1271. The admin can change the admin, fee account, account-levels contract and lower fees; nothing touches order verification.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: none in the source; the only signature test is ecrecover == user (lines 257, 293, 309).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas (no fixed gas), and a signed order is checked in the same call that fills it, so no party holds a signature it already acted on.
- Ruled out: a locked exit: withdraw (lines 220-225) pays with call and all gas, withdrawToken needs no signature.
- Ruled out: use: Blockscout lists only the creation transaction (block 7,359,537, by the admin) and no logs for this address; a copy of the same code, 0xe8fff15bb5e14095bfdfa8bb85d83cc900c23c56, holds about 0.357 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

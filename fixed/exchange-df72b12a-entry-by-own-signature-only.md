---
id: exchange-df72b12a-entry-by-own-signature-only
format: 2
title: Exchange traders whose accounts take real code can no longer place orders
status: confirmed
severity: INFORMATIONAL
justification: Trades need the maker's and taker's own ECDSA signatures; no direct call places an order.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf72b12a5f7f5a02e9949c475a8d90694d10f198'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xdf72b12a5f7f5a02e9949c475a8d90694d10f198#code
  copies: 1
value:
  usd: 54
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Trade before moving the account to real code; an EIP-7702 delegation keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xdf72b12a5f7f5a02e9949c475a8d90694d10f198'
  file: Exchange.sol
  line: 1257
  has: return recoveredAddr == _signer;
  says: the recovered address must equal the trader named in the order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: maker
  source: '0xdf72b12a5f7f5a02e9949c475a8d90694d10f198'
  file: Exchange.sol
  lines:
  - 589
  - 596
  has: Maker signature is invalid
  says: executeOrder rejects an order without the maker's signature
  for:
  - evidence-1
  - justification
  - what
- id: taker
  source: '0xdf72b12a5f7f5a02e9949c475a8d90694d10f198'
  file: Exchange.sol
  lines:
  - 598
  - 605
  has: Taker signature is invalid
  says: executeOrder rejects an order without the taker's signature
  for:
  - evidence-1
  - justification
  - what
- id: book
  source: '0xdf72b12a5f7f5a02e9949c475a8d90694d10f198'
  file: Exchange.sol
  line: 852
  has: if (msg.sender != orderBookAccount_)
  says: only the order book account submits orders
  for:
  - justification
  - what
- id: bookset
  storage: '0xdf72b12a5f7f5a02e9949c475a8d90694d10f198'
  slot: '0x0'
  is: '0x0000000000000000000000008725e59eef18409273fa50662e7c1b671e368a86'
  says: the order book account is set
  for:
  - notes
- id: bookeoa
  code: '0x8725e59eef18409273fa50662e7c1b671e368a86'
  is: empty
  says: the order book account has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df72b12a-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what: the card does not state the dormancy: no recovery since block 7,031,727 (2019) and no call
    in 90 days; it should say the exchange has been dormant since early 2019, restartable by the live order book
    key'
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to entry-by-own-signature-only (PQ-21): a trade fills only when the order book account submits
    both traders'' ECDSA signatures, and no direct call places an order, so a trader whose account takes real code
    can no longer trade; an EIP-7702 delegation keeps working. INFORMATIONAL migration notice. The refuter agreed
    with every fact and the rating, and asked only that the card call the exchange dormant; declined, as on other
    rows: no check at the card''s block backs dormancy without a wide log read.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms executeOrder is gated to the order book account and requires ecrecover of maker and taker to equal the named traders, with no direct or ERC-1271 path, so PQ-21 INFORMATIONAL fits; checks pass and wording follows the rules."
  claims: "4ea0283aee3adb997bb6a1aa1688dbf862987bd251831c14107f676c2a28771f"
related: []
---

## What happens

This exchange fills a trade only when the order book account submits it with both traders' ECDSA signatures. A trader whose account moves to real code no longer recovers, so its orders fail; an EIP-7702 delegation keeps working.

## Evidence

- [executeOrder](https://etherscan.io/address/0xdf72b12a5f7f5a02e9949c475a8d90694d10f198#code) checks the maker's and the taker's signatures, and the recovered address must equal the named trader.

## Reviewer notes

### Mechanism

executeOrder (lines 560-705) first requires msg.sender to be orderBookAccount_ (line 852), then recovers the maker's and taker's order hashes with ecrecover in __signatureIsValid__ (lines 1242-1258) and requires the recovered address to equal the trader named in the call (line 1257). There is no other function that creates or fills an order. The order book account is set by setOrderBookAcount, callable by owner_ (lines 761-771). At the block, orderBookAccount_ (slot 0) and owner_ (slot 1) are accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: __signatureIsValid__ only compares the ecrecover result with the trader (line 1257).
- Ruled out: fixed gas: the recovery is the Solidity ecrecover builtin, not a call with a constant gas amount.
- Ruled out: a direct path for the same act: executeOrder requires the order book account as sender and both signatures; no function lets a trader place an order by a call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

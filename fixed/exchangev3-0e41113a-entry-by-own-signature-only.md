---
id: exchangev3-0e41113a-entry-by-own-signature-only
format: 2
title: Eidoo exchange traders whose accounts take real code can no longer trade
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trader moves its own account to real code; no direct call places an order.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e41113a63adedc917ba658c790709a87208bf5f'
  name: ExchangeV3
  project: eidoo
  code: verified
  code_url: https://etherscan.io/address/0x0e41113a63adedc917ba658c790709a87208bf5f#code
  copies: 2
  family: 57c924f2a2b3a398944e3e77a9de38e9
  upgradeable: 'no'
value:
  usd: 105
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell traders to finish trading here before moving their accounts to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: team
  source: '0x0e41113a63adedc917ba658c790709a87208bf5f'
  file: ExchangeV3.sol
  line: 774
  has: '@author Eidoo SAGL.'
  says: the verified source names Eidoo as the exchange's author
  for:
  - project
  - what
- id: obonly
  source: '0x0e41113a63adedc917ba658c790709a87208bf5f'
  file: ExchangeV3.sol
  line: 1459
  has: msg.sender == orderBookAccount_ || msg.sender == address(this),
  says: only the order-book account, or the exchange in a batch, can execute an order
  for:
  - justification
  - what
- id: maker
  source: '0x0e41113a63adedc917ba658c790709a87208bf5f'
  file: ExchangeV3.sol
  lines:
  - 1102
  - 1109
  has: Maker signature is invalid
  says: executeOrder reverts unless the maker's signature is valid for the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker
  source: '0x0e41113a63adedc917ba658c790709a87208bf5f'
  file: ExchangeV3.sol
  lines:
  - 1113
  - 1120
  has: Taker signature is invalid
  says: executeOrder reverts unless the taker's signature is valid for the taker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x0e41113a63adedc917ba658c790709a87208bf5f'
  file: ExchangeV3.sol
  line: 1860
  has: address recoveredAddr = ecrecover(
  says: the order signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x0e41113a63adedc917ba658c790709a87208bf5f'
  file: ExchangeV3.sol
  line: 1867
  has: return recoveredAddr == signer;
  says: the recovered address must equal the trader named in the order; there is no other path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: obslot
  storage: '0x0e41113a63adedc917ba658c790709a87208bf5f'
  slot: '0x0'
  is: '0x0000000000000000000000008725e59eef18409273fa50662e7c1b671e368a86'
  says: the order-book account at the block
  for:
  - what
- id: obcode
  code: '0x8725e59eef18409273fa50662e7c1b671e368a86'
  is: empty
  says: the order-book account has no code
  for:
  - notes
- id: obnonceold
  nonce: '0x8725e59eef18409273fa50662e7c1b671e368a86'
  is: 13425
  at: 12200000
  says: the order-book key had sent 13,425 transactions by block 12,200,000
  for:
  - what
- id: obnonce
  nonce: '0x8725e59eef18409273fa50662e7c1b671e368a86'
  is: 13425
  says: the order-book key has sent no transaction since block 12,200,000
  for:
  - what
- id: owner
  call: '0x0e41113a63adedc917ba658c790709a87208bf5f'
  fn: owner_()(address)
  is: '0x033f1bd87afe19d6045ced3cf8baa95b8ad5aec0'
  says: the owner at the block
  for:
  - notes
- id: ownercode
  code: '0x033f1bd87afe19d6045ced3cf8baa95b8ad5aec0'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: setob
  source: '0x0e41113a63adedc917ba658c790709a87208bf5f'
  file: ExchangeV3.sol
  lines:
  - 1238
  - 1242
  has: orderBookAccount_ = account;
  says: the owner can replace the order-book account
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0e41113a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Eidoo''s ExchangeV3 accepts a trade only when each order''s ECDSA signature recovers to its trader,
    and no direct path places or fills an order: moved to entry-by-own-signature-only, INFORMATIONAL under PQ-21
    (was LOW), as dex2-7600977e was. Trading is idle since 2021, and the owner could set a new order-book key. Refuter
    agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeOrder needs order-book caller (line 1459) and ecrecover of each trader's own signature (1102-1121, 1850-1867), no ERC-1271; order-book key nonce unchanged at 13,425"
  claims: "8ed1780f925882ab85d99b5c30d49ac2d877cf8f470bc67f5eec1265cf78afcf"
related: []
---

## What happens

Eidoo's exchange settles a trade only when its order-book key submits it and both orders' ECDSA signatures recover to the named traders. A trader whose account takes real code can trade no more; an EIP-7702 delegation keeps working. Trading is idle: the order-book key has sent nothing in years.

## Evidence

- [executeOrder](https://etherscan.io/address/0x0e41113a63adedc917ba658c790709a87208bf5f#code) reverts unless each order's signature recovers to the maker or taker named in it.

## Reviewer notes

### Mechanism

executeOrder (lines 1076-1182) first requires, in __executeOrderInputIsValid__ (line 1459), that the caller is the stored order-book account or the exchange itself (batchExecuteOrder, also order-book only, line 1007). It then hashes both orders and requires __signatureIsValid__ for the maker (lines 1102-1110) and the taker (lines 1113-1121). __signatureIsValid__ (lines 1850-1868) recovers the Ethereum-signed-message hash with ecrecover and compares it with the trader address named in the call; there is no ERC-1271 path and no function that places or fills an order by the trader's own call. Under EIP-8151 a trader whose account has real code recovers nothing and its orders revert. The order-book account (storage slot 0) is an account without code whose nonce was 13,425 at block 12,200,000 and is still 13,425 at the block, so no trade has been submitted since; the owner (owner_, an account without code) can replace it with setOrderBookAcount (lines 1236-1244), so trading could restart.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct order path: executeOrder and batchExecuteOrder are the only trading functions and both need the order-book caller and both traders' signatures (lines 1007, 1459, 1102-1121).
- Ruled out: an ERC-1271 path for traders with code: __signatureIsValid__ uses ecrecover only (lines 1860-1867).
- Ruled out: a closed path: the owner can set a new order-book key (lines 1240-1242), and the current one is an account without code, presumed live.
- Ruled out: locked user funds: traders' balances sit in their own trading-wallet contracts, whose withdraw checks only msg.sender against the wallet owner (lines 362-375); this exchange's own ETH leaves only by the owner's withdraw (line 1909). The wallet logic behind that delegatecall is not in this source and was not judged, so the card claims no lock.
- Ruled out: the other address running this code, 0x560d5afc42ad137dece2277fd75001c165cb9a22, was deployed earlier (birthBlock_ 8,292,705) with the same order-book key and users manager; it is its own card, not this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

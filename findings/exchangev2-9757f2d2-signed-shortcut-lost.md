---
id: exchangev2-9757f2d2-signed-shortcut-lost
format: 2
title: Rarible makers whose accounts take real code lose ECDSA-signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker loses only the signed way, and only by moving its account to real code; sending the order
  itself still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9757f2d2b135150bbeb65308d4a91804107cd8d6'
  name: ExchangeV2
  project: rarible
  label: 'Rarible: Exchange V2'
  code: verified
  code_url: https://etherscan.io/address/0xa669f302574b7e6b1dd065956ac1d0a9275d3782#code
  proxy_of: '0xa669f302574b7e6b1dd065956ac1d0a9275d3782'
  copies: 2
  family: 710ed8b06324366f51e6646678007f8d
  upgradeable: 'yes'
  admin: '0x80033c932904e077e55a6e43e5e9a796f34d2525'
value:
  usd: 2725
  basis: held
activity:
  txs_90d: 354
impact: liveness
action: Tell makers that ECDSA-signed orders stop once their account takes real code unless it answers ERC-1271;
  direct fills still work.
evidence_level: source
checks:
- id: impl
  storage: '0x9757f2d2b135150bbeb65308d4a91804107cd8d6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a669f302574b7e6b1dd065956ac1d0a9275d3782'
  says: the proxy runs implementation 0xa669f302 at the block
  for:
  - what
- id: team
  source: '0xa669f302574b7e6b1dd065956ac1d0a9275d3782'
  file: '@rarible/exchange-v2/contracts/ExchangeV2.sol'
  line: 9
  has: contract ExchangeV2 is ExchangeV2Core, RaribleTransferManager {
  says: the exchange is built on Rarible's own transfer manager
  for:
  - project
  - what
- id: caller
  source: '0xa669f302574b7e6b1dd065956ac1d0a9275d3782'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 30
  has: if (_msgSender() != order.maker) {
  says: a maker that sends the call itself is not asked for a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: is-contract
  source: '0xa669f302574b7e6b1dd065956ac1d0a9275d3782'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 33
  has: if (order.maker.isContract()) {
  says: a maker with code takes the ERC-1271 branch
  for:
  - evidence-1
  - what
- id: extcodesize
  source: '0xa669f302574b7e6b1dd065956ac1d0a9275d3782'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  lines:
  - 31
  - 34
  has: assembly { size := extcodesize(account) }
  says: isContract is true for any account with code, a delegation included
  for:
  - what
- id: erc1271-first
  source: '0xa669f302574b7e6b1dd065956ac1d0a9275d3782'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  lines:
  - 36
  - 37
  has: try IERC1271(order.maker).isValidSignature(_hashTypedDataV4(hash), signature) returns (bytes4 signatureResult)
    {
  says: a maker with code is asked through ERC-1271 first
  for:
  - action
  - evidence-1
  - what
- id: fallback
  source: '0xa669f302574b7e6b1dd065956ac1d0a9275d3782'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  lines:
  - 42
  - 44
  has: isValid = _hashTypedDataV4(hash).recover(signature) == order.maker;
  says: when ERC-1271 does not return the magic value, an ECDSA signature recovering the maker is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  source: '0xa669f302574b7e6b1dd065956ac1d0a9275d3782'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 18
  has: bytes4 constant internal MAGICVALUE = 0x1626ba7e;
  says: the ERC-1271 answer must be the final standard's magic value
  for:
  - what
- id: entry-match
  source: '0xa669f302574b7e6b1dd065956ac1d0a9275d3782'
  file: '@rarible/exchange-v2/contracts/ExchangeV2Core.sol'
  lines:
  - 168
  - 169
  has: validateFull(orderLeft, signatureLeft);
  says: matchOrders checks each order through validateFull
  for:
  - what
- id: validate-full
  source: '0xa669f302574b7e6b1dd065956ac1d0a9275d3782'
  file: '@rarible/exchange-v2/contracts/ExchangeV2Core.sol'
  lines:
  - 321
  - 323
  has: validate(order, signature);
  says: validateFull ends in OrderValidator.validate
  for:
  - what
- id: cancel
  source: '0xa669f302574b7e6b1dd065956ac1d0a9275d3782'
  file: '@rarible/exchange-v2/contracts/ExchangeV2Core.sol'
  lines:
  - 29
  - 30
  has: require(_msgSender() == order.maker, "not a maker");
  says: cancel is a direct call of the maker
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9757f2d2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rarible ExchangeV2 behind a proxy (verified): OrderValidator asks a maker with code through ERC-1271
    first and falls back to ECDSA (lines 33-44), so a maker whose new code does not answer ERC-1271 loses its ECDSA-signed
    orders; the maker can still fill or cancel by its own call (lines 29-30): migration notice, INFORMATIONAL (PQ-19),
    down from the study''s LOW. The first author proposed removal; the first refuter showed the ECDSA fallback;
    the reader ruled the row affected (feedback.md) and a fresh author wrote this card, which its refuter accepted.
    Reader: no further correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OrderValidator.sol 30-53: maker-sent calls skip signatures; code makers get ERC-1271 then ecrecover fallback (44), lost for real code, kept for 7702 delegation per EIP-8151; cancel maker-only"
  claims: "bfcb3a0e7cee44cb3ed2fc75d9e66741166e1f9d14cd67f45585c1cff2ccdcac"
related: []
---

## What happens

Rarible's exchange fills orders a maker signed, or orders the maker sends itself. A maker with code is asked through ERC-1271 first; if that fails, its ECDSA signature is accepted. A maker whose account takes real code loses that ECDSA path; an EIP-7702 delegation keeps working.

## Evidence

- [validate](https://etherscan.io/address/0xa669f302574b7e6b1dd065956ac1d0a9275d3782#code) asks a maker with code through ERC-1271, then falls back to recovering the maker's ECDSA signature.
- [validate](https://etherscan.io/address/0xa669f302574b7e6b1dd065956ac1d0a9275d3782#code) needs no signature when the maker sends the call itself, and cancel lets a maker withdraw its own orders.

## Reviewer notes

### Mechanism

The proxy runs implementation 0xa669f302 (EIP-1967 slot). matchOrders (ExchangeV2Core 150-158), directPurchase (89) and directAcceptBid (145) call validateFull, which calls OrderValidator.validate (321-323). validate skips the signature when the caller is the maker (line 30). For a maker with code (extcodesize above zero, a delegation included) it calls isValidSignature with the order digest and the full signature and wants 0x1626ba7e (lines 33-40); if that does not return the magic value it recovers the signature with ecrecover and compares it with the maker (lines 42-44). A maker without code is checked by ECDSA alone (lines 51-53). Under EIP-8151 the recovery returns nothing for a maker with real code, so such a maker's ECDSA-signed orders are refused unless its new code answers ERC-1271 for them; a delegated maker still recovers. The maker can still match its own order by sending matchOrders itself, and can cancel its orders (cancel, lines 29-31, maker only).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not affected because ERC-1271 is asked first: no. A maker with code whose ERC-1271 answer fails is accepted today by ECDSA (lines 42-44); EIP-8151 removes that fallback for real code, so the earlier removal did not hold.
- Ruled out: The replay of 0x2bb0b8 with code at the signer reverts, but its run with an EIP-7702 delegation at the signer reverts too, and a delegated account still recovers under EIP-8151; so the revert does not isolate the recovery change and is not cited.
- Ruled out: Gas: a real matchOrders (0xe0e7ff82) replayed under EIP-8151 alone succeeds (245,925 gas vs 245,725 today); LibSignature calls ecrecover with all gas, no fixed amount.
- Ruled out: Meta-transactions: the implementation has no executeMetaTransaction selector, so the meta-transaction recovery in the verified bundle does not run here.
- Ruled out: Recoveries in the two-week window (six, all matchOrders) recovered makers without code; they show the path is in use (354 transactions in the 90 days to the block).
- Ruled out: The dossier counts one more address with this code; it is its own row if filed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

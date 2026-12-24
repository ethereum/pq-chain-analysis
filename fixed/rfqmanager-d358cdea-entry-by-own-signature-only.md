---
id: rfqmanager-d358cdea-entry-by-own-signature-only
format: 2
title: RFQ makers whose accounts take real code can no longer offer quotes
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd358cdea40ecd43162bbccce0f01afb2a7710933'
  name: RFQManager
  code: verified
  code_url: https://etherscan.io/address/0xb2e55c1ddcc03e407741d24df1e65ef356695eb0#code
  proxy_of: '0xb2e55c1ddcc03e407741d24df1e65ef356695eb0'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep quoting from an account without real code (an EIP-7702 delegation keeps working), or give makers an
  ERC-1271 path.
evidence_level: source
checks:
- id: recover
  source: '0xb2e55c1ddcc03e407741d24df1e65ef356695eb0'
  file: src/RFQManager.sol
  line: 74
  has: if (ECDSA.recover(digest, makerSignature) != quote.maker) revert InvalidSignature(quote.maker);
  says: the fill reverts unless the ECDSA-recovered signer is the quote's maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-only
  source: '0xb2e55c1ddcc03e407741d24df1e65ef356695eb0'
  file: src/RFQManager.sol
  line: 68
  has: if (quote.taker != msg.sender) revert Unauthorized(msg.sender);
  says: only the quote's taker can send the call that checks the maker's signature
  for:
  - evidence-1
  - justification
  - what
- id: pull-maker
  source: '0xb2e55c1ddcc03e407741d24df1e65ef356695eb0'
  file: src/RFQManager.sol
  line: 79
  has: _safeTransferFrom(quote.makerToken, quote.maker, msg.sender, quote.makerAmount, 0);
  says: the maker's tokens move from the maker's own wallet to the taker
  for:
  - what
  - whose
- id: pull-taker
  source: '0xb2e55c1ddcc03e407741d24df1e65ef356695eb0'
  file: src/RFQManager.sol
  line: 80
  has: _safeTransferFrom(quote.takerToken, msg.sender, quote.maker, quote.takerAmount, msg.value);
  says: the taker's tokens move from the taker to the maker
  for:
  - what
  - whose
  - justification

- id: impl
  storage: '0xd358cdea40ecd43162bbccce0f01afb2a7710933'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b2e55c1ddcc03e407741d24df1e65ef356695eb0'
  says: the proxy runs RFQManager
  for:
  - notes
- id: init
  storage: '0xd358cdea40ecd43162bbccce0f01afb2a7710933'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy is initialized
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d358cdea, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Moe RFQManager proxy fills a quote only when the signature recovers to the maker (line 74), and only
    the taker sends the fill (line 68); no ERC-1271 path; 0 ETH held; tokens move between the parties'' own wallets.
    Who holds the upgrading admin role is not established (an admin is presumed live). PQ-21 INFORMATIONAL migration
    notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209): the signer loses and someone
    else sends the checking call, so it stays in findings/ until the owner rules (#3673). Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Moe RFQManager proxy fills a quote only when the signature recovers to the maker (line 74), and only the taker sends the fill (line 68); no ERC-1271 path; 0 ETH held; tokens move between the parties' own wallets. Who holds the upgrading admin role is not established (an admin is presumed live). PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Refuter agrees; no corrections."
  claims: "c0c9f718f6156f98ab1bc99b809ee93f05fa07dea788d86856cf28782d71c586"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "cee26efd4a1359be145f3350b1525e6bb9f588ef8781bce1536a5453adce655f"

related: []
---

## What happens

This RFQ manager fills a quote only when its recovered ECDSA signature equals the maker, then moves tokens between the two wallets. Only the taker sends the fill, and it loses the fill if the maker's signature fails, so it can call the maker's wallet first.

## Evidence

- [execute](https://etherscan.io/address/0xb2e55c1ddcc03e407741d24df1e65ef356695eb0#code) requires the taker to be the sender and the ECDSA-recovered signer to be the maker; there is no ERC-1271 path.

## Reviewer notes

### Mechanism

The proxy runs RFQManager (EIP-1967 slot). execute(quote, makerSignature) checks expiry, requires quote.taker == msg.sender (line 68), marks the salt filled, hashes the quote with EIP-712 (domain 'Moe RFQ Manager', version 1) and requires ECDSA.recover(digest, sig) == quote.maker (line 74). It then pulls makerToken from the maker to the taker and takerToken (or ETH) from the taker to the maker (lines 79-80). No function lets the maker place or fill a quote by a direct call, and no ERC-1271 check exists. The taker sends the call and loses by it (the quote fill fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. Nothing the maker holds is locked: its tokens stay in its own wallet and the approval can be revoked directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or direct path for the maker: execute (lines 64-87) is the only state-changing function besides upgrade and role admin; it has none.
- Ruled out: a gas amount fixed in code: recovery uses OpenZeppelin ECDSA with all gas.
- Ruled out: signature rechecked later: the quote is checked in the same call that uses it.
- Ruled out: an unused implementation: the proxy is initialized (Initializable slot = 1) with its own EIP-712 domain.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.

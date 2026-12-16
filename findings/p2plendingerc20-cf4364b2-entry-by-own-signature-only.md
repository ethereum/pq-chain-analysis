---
id: p2plendingerc20-cf4364b2-entry-by-own-signature-only
format: 2
title: Lenders must sign loan offers with their own ECDSA key
status: confirmed
severity: INFORMATIONAL
justification: Offers are checked with ecrecover against the lender; the lender's ERC-1271 answer does not help.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf4364b22266c88b0c3c8b350966451509b872ee'
  name: P2PLendingErc20
  code: verified
  code_url: https://etherscan.io/address/0xcf4364b22266c88b0c3c8b350966451509b872ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5723759d679662cf931d686f129e3296d9545190'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Revoke open offers with revoke_offer before moving a lender account to real code.
evidence_level: source
checks:
- id: name
  source: '0xcf4364b22266c88b0c3c8b350966451509b872ee'
  file: P2PLendingErc20.vy
  line: 4
  has: '@title P2PLendingErc20'
  says: the contract's title line
  for:
  - name
- id: recover
  source: '0xcf4364b22266c88b0c3c8b350966451509b872ee'
  file: P2PLendingErc20.vy
  lines:
  - 1221
  - 1235
  has: return ecrecover(
  says: the offer check returns the ecrecover of the offer's signature compared with the lender
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xcf4364b22266c88b0c3c8b350966451509b872ee'
  file: P2PLendingErc20.vy
  line: 1235
  has: ) == lender
  says: the recovered address is compared with the lender
  for:
  - evidence-1
  - justification
  - what
- id: create
  source: '0xcf4364b22266c88b0c3c8b350966451509b872ee'
  file: P2PLendingErc20.vy
  line: 503
  has: assert self._is_offer_signed_by_lender(offer, offer.offer.lender), "offer not signed by lender"
  says: create_loan requires the offer to be signed by the offer's lender
  for:
  - what
- id: lender
  source: '0xcf4364b22266c88b0c3c8b350966451509b872ee'
  file: P2PLendingErc20.vy
  line: 543
  has: lender=offer.offer.lender,
  says: the loan's lender is the offer's lender
  for:
  - what
- id: revoke
  source: '0xcf4364b22266c88b0c3c8b350966451509b872ee'
  file: P2PLendingErc20.vy
  lines:
  - 1078
  - 1080
  has: assert self._check_user(offer.offer.lender), "not lender"
  says: revoke_offer needs the lender as caller and, on the next lines, the same offer signature check
  for:
  - action
- id: own-key
  call: '0xcf4364b22266c88b0c3c8b350966451509b872ee'
  fn: revoke_offer(((uint256,uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,address,uint256,address,address,bytes32),(uint256,uint256,uint256)))()
  args:
  - - - 0
      - 1000
      - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
      - '0xcbB7C0000aB88B473b1f5aFd9ef808440eed33Bf'
      - 86400
      - 0
      - 1
      - 0
      - 1000000000
      - 0
      - 0
      - 0
      - '0x0000000000000000000000000000000000000000'
      - 1099511627776
      - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
      - '0x0000000000000000000000000000000000000000'
      - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - - 27
      - 7843131923929794770930498214307741093450492267233565641242720876868843239940
      - 5562316823887351566970767080913737973548292732854066813321467538185493082383
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: a valid offer signed by the lender's own key passes the signature check when the lender calls revoke_offer
  is: []
  for:
  - action
- id: other-key
  call: '0xcf4364b22266c88b0c3c8b350966451509b872ee'
  fn: revoke_offer(((uint256,uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,address,uint256,address,address,bytes32),(uint256,uint256,uint256)))()
  args:
  - - - 0
      - 1000
      - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
      - '0xcbB7C0000aB88B473b1f5aFd9ef808440eed33Bf'
      - 86400
      - 0
      - 1
      - 0
      - 1000000000
      - 0
      - 0
      - 0
      - '0x0000000000000000000000000000000000000000'
      - 1099511627776
      - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
      - '0x0000000000000000000000000000000000000000'
      - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - - 27
      - 28238185880584504025531225821146412010365147835448074326166700506581371450309
      - 9292489698737749469645496047236452828717899301748716305816425193173748928068
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: an offer signed by another key is refused
  is: []
  reverts_with: offer not signed by lender
  for:
  - what
- id: other-key-stub
  call: '0xcf4364b22266c88b0c3c8b350966451509b872ee'
  fn: revoke_offer(((uint256,uint256,address,address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,address,uint256,address,address,bytes32),(uint256,uint256,uint256)))()
  args:
  - - - 0
      - 1000
      - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
      - '0xcbB7C0000aB88B473b1f5aFd9ef808440eed33Bf'
      - 86400
      - 0
      - 1
      - 0
      - 1000000000
      - 0
      - 0
      - 0
      - '0x0000000000000000000000000000000000000000'
      - 1099511627776
      - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
      - '0x0000000000000000000000000000000000000000'
      - '0x0000000000000000000000000000000000000000000000000000000000000001'
    - - 27
      - 28238185880584504025531225821146412010365147835448074326166700506581371450309
      - 9292489698737749469645496047236452828717899301748716305816425193173748928068
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: the same refusal when the lender's address holds code that answers the ERC-1271 magic value
  is: []
  reverts_with: offer not signed by lender
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-0xcf4364b2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: the entry recovers the signer with ECDSA and the ERC-1271 stub differential
    shows no ERC-1271 branch for a signer with code; refuter agreed, no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: create_loan (line 503) asserts _is_offer_signed_by_lender, whose ecrecover is compared with the lender (1221-1235); other-key and other-key-stub both revert 'offer not signed by lender'."
  claims: "b10a1c61163c532948b6b6172bc2941c77d30c2698fc071c80bc8aa2841091bb"
related: []
---

## What happens

create_loan takes a lender's offer only if its signature recovers to the offer's lender. A lender address with code that answers ERC-1271 does not make another key's signature pass. A lender whose account takes real code can no longer make offers.

## Evidence

- [The offer check](https://etherscan.io/address/0xcf4364b22266c88b0c3c8b350966451509b872ee#code) returns the ecrecover of the signature compared with the lender.

## Reviewer notes

### Mechanism

recover and cmp show the offer check; create shows create_loan requires it; own-key passes it and other-key is refused; other-key-stub shows the lender's own code answering the magic value does not change the refusal.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch in the offer check: other-key-stub still refuses, with the lender's address holding code that returns the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

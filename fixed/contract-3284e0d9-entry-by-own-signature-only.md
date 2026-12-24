---
id: contract-3284e0d9-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code cannot sell on Ethscriptions Market
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3284e0d909724c78f1abdf314b45265154c72b42'
  code: bytecode
  code_url: https://etherscan.io/address/0x3284e0d909724c78f1abdf314b45265154c72b42#code
  proxy_of: '0x5c2b5d71ff9120f6cbccabce08b4d04bc247d3de'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7e2b0d1d24ac9c17b05806d9ab7a9a3629cc7110'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to complete their sales before moving their accounts to real code; an EIP-7702 delegation keeps
  working.
evidence_level: bytecode
checks:
- id: domain
  call: '0x3284e0d909724c78f1abdf314b45265154c72b42'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Ethscriptions Market
  - '1'
  - 1
  - '0x3284e0d909724c78f1abdf314b45265154c72b42'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the market signs listings under the EIP-712 domain Ethscriptions Market, version 1, at this address
  for:
  - what
- id: buy-on
  call: '0x3284e0d909724c78f1abdf314b45265154c72b42'
  fn: featureIsEnabled(string)(bool)
  args:
  - buy
  is: true
  says: buying is switched on at the block
  for:
  - evidence-2
  - what
- id: withdraw-on
  call: '0x3284e0d909724c78f1abdf314b45265154c72b42'
  fn: featureIsEnabled(string)(bool)
  args:
  - withdraw
  is: true
  says: withdrawing is switched on at the block
  for:
  - evidence-2
  - what
- id: signed-ok
  call: '0x3284e0d909724c78f1abdf314b45265154c72b42'
  fn: buyWithSignature(bytes32,address,bytes32,uint256,uint256,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000000000000000000000000000a1'
  - '0x9bd9ceAFdA79744D7f357971083256C05314906B'
  - '0x00000000000000000000000000000000000000000000000000000000000000e1'
  - 0
  - 1
  - 99999999999
  - '0x15e32f82b8e9b9b9484623dee47fe3fdee51b9ef2d5a260953f1c713ae3a9e1b343d0df9ebdd0a2b341be2359e0137bef4aa265287a9412198222b694b41459c1c'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x62ef5a19'
  says: 'a purchase from an unrelated address passes the seller''s signature check: any buyer sends it'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-bad
  call: '0x3284e0d909724c78f1abdf314b45265154c72b42'
  fn: buyWithSignature(bytes32,address,bytes32,uint256,uint256,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000000000000000000000000000a1'
  - '0x00000000000000000000000000000000000a3285'
  - '0x00000000000000000000000000000000000000000000000000000000000000e1'
  - 0
  - 1
  - 99999999999
  - '0x15e32f82b8e9b9b9484623dee47fe3fdee51b9ef2d5a260953f1c713ae3a9e1b343d0df9ebdd0a2b341be2359e0137bef4aa265287a9412198222b694b41459c1c'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x8baa579f'
  says: 'the same signature named for another seller reverts with InvalidSignature(): the recovered signer must
    be the seller'
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x5c2b5d71ff9120f6cbccabce08b4d04bc247d3de'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x5c2b5d71ff9120f6cbccabce08b4d04bc247d3de'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-fn
  selector: '0x5c2b5d71ff9120f6cbccabce08b4d04bc247d3de'
  fn: withdrawEthscription(bytes32)
  says: a depositor withdraws an item by a direct call that takes no signature
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3284e0d9, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-21 is fixed by a vouch, but the buyer sends the transaction that recovers the seller''s
    signature, so the seller''s code cannot run first and vouch; the card should carry unfixed: no-vouch and say
    so in What happens (the card was edited after this answer)'
- who: reader-182, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ethscriptions Market proxy (bytecode): a purchase goes through only if the listing''s signature recovers
    to the seller, and any buyer sends it (check signed-ok: a purchase from an unrelated address passes the signature
    check); a seller withdraws a deposited item without a signature. PQ-21 INFORMATIONAL migration notice with unfixed:
    no-vouch under the lead''s interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking
    call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule; this resolves the refuter''s
    no-vouch objection in its favour.'
- who: "reader-182"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Ethscriptions Market proxy (bytecode): a purchase goes through only if the listing's signature recovers to the seller, and any buyer sends it (check signed-ok: a purchase from an unrelated address passes the signature check); a seller withdraws a deposited item without a signature. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Corrected after the rule; this resolves the refuter's no-vouch objection in its favour."
  claims: "5443fa64317116f6ba740566c9cb735181a89f6fe16c9b8ffe10d45eafff8afd"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the buyer loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "6ea6ac613556ea423a3673de2447f00056166255915e321a1112e35ab9175087"

related: []
---

## What happens

Any buyer can submit a seller's signed listing to buy the item; the recovered signer must be the seller. The buyer sends the purchase and loses it if the seller's signature fails, so it can call the seller's wallet first. Withdrawing a deposited item needs no signature.

## Evidence

- [buyWithSignature](https://etherscan.io/address/0x5c2b5d71ff9120f6cbccabce08b4d04bc247d3de#code) recovers the signer with ECDSA and reverts unless it is the seller; the code has no ERC-1271 check.
- Buying and withdrawing are switched on at the [market](https://etherscan.io/address/0x3284e0d909724c78f1abdf314b45265154c72b42#readProxyContract).

## Reviewer notes

### Mechanism

Unverified implementation behind an EIP-1967 proxy; read from its bytecode. buyWithSignature(listingId, seller, ethscriptionId, price, startTime, endTime, signature) requires the feature "buy", hashes the listing as EIP-712 typed data (domain "Ethscriptions Market", version 1), recovers it with OpenZeppelin's ECDSA (STATICCALL to precompile 1 with all remaining gas) and reverts with InvalidSignature() unless the recovered address equals seller, the time window holds, msg.value equals price and the seller has not cancelled. It then pays the seller less the fee and moves the deposited ethscription to the caller. A listing signed by a fresh key for that key's address passes the signature check and stops at EthscriptionNotDeposited(); the same signature with another seller stops at InvalidSignature(). Depositors withdraw with withdrawEthscription(bytes32), which takes no signature. The 25 selectors of the implementation hold no function that lists an item without a signature. The buyer sends the call and loses by it (the purchase fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery passes all remaining gas (GAS before STATICCALL).
- Ruled out: an ERC-1271 path for sellers with code: the selector 0x1626ba7e is absent from the implementation.
- Ruled out: a lock of deposited items: withdrawEthscription(bytes32) takes no signature and the withdraw feature is on.
- Ruled out: activity: no transaction or log of this market was read; how much it is used is not established.
- Covered by the amended text: the sender loses or earns by the call.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.

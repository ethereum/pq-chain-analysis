---
id: tokenstorehandler-e4d4460e-entry-by-own-signature-only
format: 2
title: TokenStore makers whose accounts take real code lose Totle fills here
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the Totle user loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2'
  name: TokenStoreHandler
  code: verified
  code_url: https://etherscan.io/address/0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2#code
  copies: 1
  admin: '0x583d03451406d179182efc742a1d811a9e34c36b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell TokenStore makers that orders signed by an account with real code fail this check; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2'
  file: TokenStoreHandler.sol
  line: 787
  has: '!= data.user || block.number > data.expires'
  says: the order passes only if ecrecover of its hash equals the maker, data.user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: check-gated
  source: '0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2'
  file: TokenStoreHandler.sol
  lines:
  - 777
  - 784
  has: onlyTotle
  says: staticExchangeChecks runs only when not paused and for an authorized Totle caller
  for:
  - evidence-1
  - what
  - justification

- id: only-totle
  source: '0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2'
  file: TokenStoreHandler.sol
  lines:
  - 378
  - 380
  has: require(authorizedPrimaries[msg.sender]);
  says: onlyTotle lets only the authorized Totle primary contracts call
  for:
  - evidence-1
  - what
- id: add-totle
  source: '0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2'
  file: TokenStoreHandler.sol
  lines:
  - 393
  - 397
  has: authorizedPrimaries[_totlePrimary] = true;
  says: the owner alone authorizes a caller
  for:
  - evidence-2
- id: buy-out
  source: '0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2'
  file: TokenStoreHandler.sol
  line: 815
  has: safeTransfer(data.makerToken, msg.sender, amountReceivedFromOrder)
  says: a buy sends the tokens received to the caller in the same call
  for:
  - justification
- id: sell-out
  source: '0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2'
  file: TokenStoreHandler.sol
  line: 843
  has: msg.sender.transfer(amountReceivedFromOrder);
  says: a sell sends the ETH received to the caller in the same call
  for:
  - justification
- id: exchange
  storage: '0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2'
  slot: '0x3'
  is: '0x0000000000000000000000001ce7ae555139c5ef5a57cc8d814a867ee6ee33d8'
  says: the handler points at the TokenStore exchange
  for:
  - what
- id: not-paused
  call: '0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2'
  fn: paused()(bool)
  is: 'false'
  says: the handler is not paused
  for:
  - evidence-2
- id: owner
  call: '0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2'
  fn: owner()(address)
  is: '0x583d03451406d179182efc742a1d811a9e34c36b'
  says: the owner
  for:
  - evidence-2
- id: owner-eoa
  code: '0x583d03451406d179182efc742a1d811a9e34c36b'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-live
  nonce: '0x583d03451406d179182efc742a1d811a9e34c36b'
  min: 1019
  says: the owner has sent at least 1,019 transactions
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e4d4460e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Totle TokenStoreHandler accepts a signed TokenStore order only when ECDSA recovers the maker (line
    787; no ERC-1271), and only authorized Totle contracts can call it (onlyTotle); not paused, TokenStore not deprecated,
    live owner; 0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim
    rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/
    until the owner rules (#3673). Candidate: which addresses authorizedPrimaries holds at the block, and whether
    any still calls the handler, needs logs. Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Totle TokenStoreHandler accepts a signed TokenStore order only when ECDSA recovers the maker (line 787; no ERC-1271), and only authorized Totle contracts can call it (onlyTotle); not paused, TokenStore not deprecated, live owner; 0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Candidate: which addresses authorizedPrimaries holds at the block, and whether any still calls the handler, needs logs. Refuter agrees; no corrections."
  claims: "9245ed850bb82248836e925dec6a8759806d37b1a8a07e485318190e928fe44f"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the Totle user sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the Totle user loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "9760510b701f723e2e754ee3591b840c52a9d01bed98f71b57f377c470db49e6"

related: []
---

## What happens

This Totle handler fills signed TokenStore orders and first checks that ECDSA recovers the order's maker. The Totle user who sends the call loses the buy or sell if the maker's signature fails, so it can call the maker's wallet first. Only Totle's authorized contracts can run it.

## Evidence

- [staticExchangeChecks](https://etherscan.io/address/0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2#code) returns false unless ecrecover of the order hash equals the maker, and only authorized Totle contracts may call it.
- At the block the [handler](https://etherscan.io/address/0xe4d4460e9b99cb8f464c94cc3ad7f8ee4bcd38c2#code) is not paused and its owner, an account without code, can authorize callers.

## Reviewer notes

### Mechanism

staticExchangeChecks(bytes) delegatecalls this address's staticExchangeChecks(OrderData) (lines 777-791), which is whenNotPaused and onlyTotle (authorizedPrimaries[msg.sender], lines 378-380). It hashes the order with sha256 over the stored exchange (slot 3, the TokenStore exchange 0x1ce7ae555139c5ef5a57cc8d814a867ee6ee33d8) and the order fields, and returns false unless ecrecover of the prefixed hash equals data.user, the maker, and the order has not expired. There is no ERC-1271 path and no on-chain order path. performBuyOrder and performSellOrder (onlyTotle) deposit the taker's side into TokenStore, call its trade() with the maker's signature, withdraw the proceeds and send them to msg.sender in the same call (lines 812-818, 838-843). The Totle user sends the call and loses by it (the buy or sell fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The owner (addTotle, lines 393-397) decides who may call; pause() is owner-only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for makers with code: staticExchangeChecks has none (lines 777-791).
- Ruled out: a closed path: paused() is false and the owner is an account without code that has sent 1,019 transactions, so it could authorize a caller at any time.
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and no signature another party already acted on is checked later here; the maker's order is checked in the same call that fills it.
- Ruled out: funds held for the maker: the trade proceeds go to msg.sender in the same call (lines 815 and 843); the maker's own balance stays in the TokenStore exchange, another contract.
- Ruled out: the fill itself also goes through TokenStore's trade(), which receives the same signature; that contract's check is not judged here.

### Questions

- Which addresses are authorized primaries (authorizedPrimaries) at block 26,438,999, and has any of them called this handler recently? Only the AddTotle calls or the creation transaction show them; this review could not read logs or the constructor arguments.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.

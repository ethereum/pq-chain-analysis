---
id: versaillesheroesctrl-abca1212-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code can no longer sell or cancel here
status: confirmed
severity: INFORMATIONAL
justification: Buying an order and cancelling it both need an ECDSA signature by the seller.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  name: VersaillesHeroesCtrl
  code: verified
  code_url: https://etherscan.io/address/0xabca1212ff3c5b08936c15d9bbc02f7077e998b0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4931018ca898f2c990323c56c543cb661a08a238'
value:
  usd: 50
  basis: held
activity: {}
impact: liveness
action: Cancel open orders with cancelSellHero or cancelSellWeapon before moving the account to real code.
evidence_level: source
checks:
- id: check
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: VersaillesHeroesCtrl.sol
  lines:
  - 108
  - 113
  has: require(signerTemp == _signer, "signer not match");
  says: the recovered address must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: ECDSA.sol
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: buy
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: VersaillesHeroesCtrl.sol
  line: 264
  has: checkSigner(hash, _rsv, _seller);
  says: a buy requires the seller's signature over the order
  for:
  - justification
  - what
- id: cancel
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: VersaillesHeroesCtrl.sol
  line: 292
  has: checkSigner(hash, _rsv, msg.sender);
  says: cancelSellOrder requires a signature by the caller
  for:
  - evidence-2
  - justification
  - what
- id: buyhero
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: VersaillesHeroesCtrl.sol
  lines:
  - 299
  - 300
  has: nonReentrant whenNotPaused{
  says: buyHero runs only when not paused
  for:
  - what
- id: buyweapon
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: VersaillesHeroesCtrl.sol
  lines:
  - 319
  - 320
  has: nonReentrant whenNotPaused{
  says: buyWeapon runs only when not paused
  for:
  - what
- id: cancelhero
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: VersaillesHeroesCtrl.sol
  lines:
  - 308
  - 309
  has: external whenNotPaused{
  says: cancelSellHero runs only when not paused
  for:
  - action
  - what
- id: cancelweapon
  source: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  file: VersaillesHeroesCtrl.sol
  lines:
  - 328
  - 329
  has: external whenNotPaused{
  says: cancelSellWeapon runs only when not paused
  for:
  - action
  - what
- id: paused
  call: '0xabca1212ff3c5b08936c15d9bbc02f7077e998b0'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-abca1212, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-43, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: re-rated from LOW to INFORMATIONAL, moved PQ-19 to PQ-21: sellers list and cancel only by their
    own ECDSA signature, with no direct call and no ERC-1271 branch; paused() is false at the block.'
- who: "reader-43"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy and cancelSellOrder (VersaillesHeroesCtrl.sol:264,292) call checkSigner with the ecrecover-based recover; no isValidSignature or owner cancel exists; paused() is false at the block."
  claims: "04528dbd659a9f8506c43675834e59904b4e171de514cac9b10fcf524fff29e7"
related: []
---

## What happens

A seller signs an order and a buyer submits it to buyHero or buyWeapon. An account that takes real code recovers no signer, so its orders can be neither bought nor cancelled. The contract is not paused at the block, so these functions run.

## Evidence

- [checkSigner](https://etherscan.io/address/0xabca1212ff3c5b08936c15d9bbc02f7077e998b0#code) recovers the signature and requires it to equal the expected signer.
- [cancelSellOrder](https://etherscan.io/address/0xabca1212ff3c5b08936c15d9bbc02f7077e998b0#code) requires a signature by the caller.

## Reviewer notes

### Mechanism

buy: check buy (hashes the order, checkSigner on the seller); check: equality with the signer; cancel: signature by msg.sender; buyhero, buyweapon, cancelhero, cancelweapon: each entry is whenNotPaused; paused: false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The stored-signer paths (claim, purchase, withdraw) are a separate issue and not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

---
id: swisscryptoexchange-beeb6558-signed-shortcut-lost
format: 2
title: "SwissCryptoExchange traders may be unable to receive ETH"
status: confirmed
severity: INFORMATIONAL
justification: "Posting an order directly does not help a new wallet that cannot receive ETH with 2,300 gas."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be'
  name: SwissCryptoExchange
  code: verified
  code_url: https://etherscan.io/address/0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf909d2168d2623967e0e870c89576b0948dd32af'
value:
  usd: 14130
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: funds-locked
unfixed: no-signature
action: "Tell traders to withdraw ETH before migrating unless their new wallet accepts it with 2,300 gas."
evidence_level: source
checks:
- id: validate
  source: '0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be'
  file: SwissCryptoExchange.sol
  lines:
  - 708
  - 709
  has: orders[user][hash] ||
  says: an order is valid when posted on chain by the user or when ecrecover of its hash equals the user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be'
  file: SwissCryptoExchange.sol
  line: 709
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user
  says: the signed branch compares the recovered address with the maker
  for:
  - notes
- id: trade-use
  source: '0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be'
  file: SwissCryptoExchange.sol
  line: 490
  has: require(validateOrderHash(hash, user, v, r, s));
  says: trade() checks the maker's order through that function
  for:
  - justification
  - what
- id: onchain-order
  source: '0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be'
  file: SwissCryptoExchange.sol
  line: 404
  has: orders[msg.sender][hash] = true;
  says: order() records the caller's order on chain with no signature
  for: [action, evidence-2, justification, what, notes]
- id: whitelist
  source: '0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be'
  file: SwissCryptoExchange.sol
  line: 395
  has: require(whitelistedUsers[msg.sender]);
  says: order() needs only that the caller's address is whitelisted
  for: [what, justification, action, notes]
- id: deposit
  source: '0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be'
  file: SwissCryptoExchange.sol
  line: 289
  has: tokens[0x0][msg.sender] = tokens[0x0][msg.sender].add(msg.value);
  says: deposited ether is credited to the depositor
  for:
  - whose
- id: withdraw
  source: '0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be'
  file: SwissCryptoExchange.sol
  line: 307
  has: msg.sender.transfer(amount);
  says: withdraw() pays the caller its own balance and takes no signature
  for: [action, what, whose, justification, notes]
- id: withdraw-transfer
  source: '0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be'
  file: SwissCryptoExchange.sol
  line: 307
  has: msg.sender.transfer(amount);
  says: withdraw() pays ETH with a 2,300-gas transfer
  for:
  - what
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-beeb6558, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: liveness, but the only ETH exit is withdraw() with a 2,300-gas transfer (line 307): the
    registry rule gives funds-locked; action: does not tell holders to withdraw their ETH balance before moving
    to real code; dormancy: dossier shows last signed-order recovery at block 6,359,356 and recent txs are withdrawals;
    the card does not say whether trading is active (no re-runnable check found) (the card was edited after this
    answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SwissCryptoExchange (verified): a maker''s order is valid when posted on chain with order() or when
    ecrecover returns the maker; a migrated maker loses only the signed route. The refuter objected to impact liveness:
    withdraw() is the only ETH exit and pays by a 2,300-gas transfer (line 307), so I set funds-locked (patterns
    rule), added the sentence and checks, and made the action say to withdraw first. Dormancy (last signed-order
    recovery block 6,359,356, 2018) has no re-runnable check; it is in the notes. INFORMATIONAL PQ-19.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all source checks ok: validateOrderHash (708-709) accepts orders[user][hash] or ecrecover; order() posts on chain without signature"
  claims: "3bb4b61c26c8494bf58a8184a2564c8003907cc85c1c04552dd52894dd860177"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SwissCryptoExchange.sol:307 uses transfer for ETH; the posted or signed order choice at 708\u2013709 does not change it."
  claims: "c8768c845edd21c06d8ecad922e243cfe3763e1614760abe1e5ec7de012a7bb6"
related: []
---

## What happens

A whitelisted maker can post an order directly or have a wallet vouch for a signed order. Neither route changes withdraw. It pays the caller without a signature, using a 2,300-gas transfer that fails if the trader’s new wallet needs more gas.

## Evidence

- [validateOrderHash](https://etherscan.io/address/0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be#code) accepts an order posted on chain or one whose ECDSA signature recovers to the maker.
- [order()](https://etherscan.io/address/0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be#code) lets a whitelisted maker post the same order on chain, with no signature.

## Reviewer notes

### Mechanism

validateOrderHash accepts a stored order or recovers the maker (708–709). order records the caller’s order after the whitelist check (395, 404). Neither path controls withdraw, which pays the caller by transfer (299–307).

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.

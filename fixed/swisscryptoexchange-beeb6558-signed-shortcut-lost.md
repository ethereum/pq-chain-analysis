---
id: swisscryptoexchange-beeb6558-signed-shortcut-lost
format: 2
title: SwissCryptoExchange makers should post orders on chain before taking real code
status: confirmed
severity: INFORMATIONAL
justification: A maker whose account takes real code loses signed orders; on-chain orders still work.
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
action: Post open orders with order() and withdraw your ETH balance before moving the maker account to real code.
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
  for:
  - action
  - evidence-2
  - justification
  - what
- id: whitelist
  source: '0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be'
  file: SwissCryptoExchange.sol
  line: 395
  has: require(whitelistedUsers[msg.sender]);
  says: order() needs only that the caller's address is whitelisted
  for:
  - what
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
  for:
  - action
  - what
  - whose
- id: withdraw-transfer
  source: '0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be'
  file: SwissCryptoExchange.sol
  line: 307
  has: msg.sender.transfer(amount);
  says: withdraw() pays ETH with a 2,300-gas transfer
  for:
  - what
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; it can still post orders on chain, and its wallet vouches for a signed order when the taker calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the maker sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "3bb4b61c26c8494bf58a8184a2564c8003907cc85c1c04552dd52894dd860177"
related: []
---

## What happens

It fills a trade when the maker's order was posted on chain or signed with ECDSA. A maker whose account takes real code can no longer sign orders; an EIP-7702 delegation keeps working. order() still posts one on chain. Its ETH exit is withdraw(), a 2,300-gas transfer that new code may refuse.

## Evidence

- [validateOrderHash](https://etherscan.io/address/0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be#code) accepts an order posted on chain or one whose ECDSA signature recovers to the maker.
- [order()](https://etherscan.io/address/0xbeeb655808e3bdb83b6998f09dfe1e0f2c66a9be#code) lets a whitelisted maker post the same order on chain, with no signature.

## Reviewer notes

### Mechanism

validateOrderHash (lines 696-710) returns true when orders[user][hash] is set, or when ecrecover of the order hash equals user. trade() (line 490) and availableVolume (line 592) call it for the maker; cancelOrder (line 439) calls it for msg.sender. order() (lines 384-408) sets orders[msg.sender][hash] for a whitelisted caller, the same order a signature would carry. Under EIP-8151 ecrecover returns nothing for an account with real code, so only the orders[][] branch is left for that maker. Whitelisting is by address (addWhitelistedUserAddr, admin only), so a whitelisted maker stays whitelisted after migrating. cancelOrder of an on-chain order also still passes through the first branch. Impact follows the 2,300-gas rule (the only ETH exit is withdraw() with msg.sender.transfer, line 307): funds-locked unless the new code accepts a 2,300-gas transfer; the refuter objected to liveness. Dormancy: the last signed-order recovery is block 6,359,356 (2018); recent transactions are withdrawals; no re-runnable check backs a sentence about it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: validateOrderHash has no contract-signature path (lines 696-710).
- Ruled out: A path that is lost with no alternative: order() and cancelOrder with an on-chain order still work for a maker with real code, so this is a notice, not a loss.
- Ruled out: withdraw() pays with transfer (2,300 gas, line 307) and needs no signature; a maker whose new code does not accept 2,300 gas would need to check that separately, which is not an EIP-8151 effect.
- Ruled out: No other recovery in the contract: the only ecrecover is line 709.
- Ruled out: Not a code-upgrade or setter question: the contract has no signer to rotate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

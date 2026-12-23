---
id: algodex-4bc78f66-signed-shortcut-lost
format: 2
title: AlgoDEX makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only signed orders break; a maker can still post orders on chain, and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bc78f6619991b029b867b6d88d39c196332aba3'
  name: AlgoDEX
  code: verified
  code_url: https://etherscan.io/address/0x4bc78f6619991b029b867b6d88d39c196332aba3#code
  copies: 12
  family: 1a852c145363c8890dc2bec8ea715816
  upgradeable: 'no'
  admin: '0x9ff5a40b85c2f68c4275d6c2b9e1214dbd4111c9'
value:
  usd: 1565
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to post orders on chain with order() instead of signing them once their accounts take real code.
evidence_level: source
checks:
- id: trade
  source: '0x4bc78f6619991b029b867b6d88d39c196332aba3'
  file: AlgoDEX.sol
  line: 249
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade takes an order posted on chain or signed with ECDSA by the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order
  source: '0x4bc78f6619991b029b867b6d88d39c196332aba3'
  file: AlgoDEX.sol
  lines:
  - 239
  - 241
  has: orders[msg.sender][hash] = true;
  says: order() lets a maker post an order by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x4bc78f6619991b029b867b6d88d39c196332aba3'
  file: AlgoDEX.sol
  line: 301
  has: orders[msg.sender][hash] ||
  says: cancelOrder accepts an order the caller posted on chain
  for:
  - what
- id: deposit
  source: '0x4bc78f6619991b029b867b6d88d39c196332aba3'
  file: AlgoDEX.sol
  line: 208
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: ETH the contract holds is credited to its depositors
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4bc78f66, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: it names BitDEX; this contract is AlgoDEX (contract name and verified source), so the
    title should say AlgoDEX makers (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AlgoDEX (verified, BitDEX code family): makers fill orders by ECDSA signature or by posting them
    on chain with order(); deposits and withdrawals are direct calls (ETH by full-gas call.value), so a maker with
    real code loses only signed orders. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter''s objection is taken:
    the title names AlgoDEX, the contract at this address, not the family''s name.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checked lines show trade and cancelOrder accept an order posted with order() or signed with ECDSA by the maker, so a migrated maker keeps the direct path. withdraw sends ETH with a full-gas call and needs no signature, so nothing is locked; INFORMATIONAL PQ-19 with impact liveness fits the rules."
  claims: "208853bffb26529477ac8f131b5a2ad367d711b84d4580f46be35ceab8694b66"
related: []
---

## What happens

This exchange fills a maker's order if the maker posted it on chain or signed it with ECDSA. A maker whose account takes real code can no longer sign orders, but can still post them on chain and cancel them; an EIP-7702 delegation keeps working.

## Evidence

- [trade](https://etherscan.io/address/0x4bc78f6619991b029b867b6d88d39c196332aba3#code) accepts an order posted with order() or signed with ECDSA by the maker.

## Reviewer notes

### Mechanism

trade (lines 245-256) hashes the order and accepts it when orders[user][hash] is set or ecrecover of the signed hash equals user. order (lines 239-243) sets orders[msg.sender][hash] by a direct call. cancelOrder (lines 299-304) accepts the same two forms for msg.sender. availableVolume repeats the check read-only. Deposits and withdrawals need no signature (lines 207-233).

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path: none, the check is a plain ecrecover comparison (line 249).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover builtin is used, and the study's scan found no constant gas.
- Ruled out: locked funds: withdraw and withdrawToken need only the caller (lines 212-233); a migrated maker's signed orders also stop being fillable, so not being able to cancel them by signature costs nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

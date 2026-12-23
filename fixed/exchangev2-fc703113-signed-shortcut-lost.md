---
id: exchangev2-fc703113-signed-shortcut-lost
format: 2
title: ExchangeV2 ECDSA order signatures stop for makers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A maker loses the ECDSA path only by moving its account to real code; direct calls and EIP-7702 delegations
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  name: ExchangeV2
  code: verified
  code_url: https://etherscan.io/address/0xfc7031135a4e22fca8218dfe649c211155290a51#code
  copies: 1
  upgradeable: 'no'
  admin: '0x99834733c91aae2f5bb0725105c9e843cb297a27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers that ECDSA order signatures stop once their account takes real code; a direct call or ERC-1271
  code keeps orders working.
evidence_level: source
checks:
- id: matchorders
  source: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  file: src/contracts/exchange-v2/ExchangeV2Core.sol
  lines:
  - 41
  - 42
  has: validateFull(orderLeft, signatureLeft);
  says: matchOrders checks both orders' signatures this way
  for:
  - evidence-2
  - what
- id: maker-salt0
  source: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  file: src/contracts/exchange-v2/OrderValidator.sol
  line: 25
  has: require(_msgSender() == order.maker, "maker is not tx sender");
  says: an order without a salt is accepted only from the maker itself, with no signature
  for:
  - what
- id: maker-skip
  source: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  file: src/contracts/exchange-v2/OrderValidator.sol
  lines:
  - 29
  - 31
  has: if (_msgSender() != order.maker)
  says: 'the signature check runs only when the caller is not the maker: a maker calling itself needs none'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  file: src/contracts/exchange-v2/OrderValidator.sol
  line: 34
  has: signer = _hashTypedDataV4(hash).recover(signature);
  says: a 65-byte signature is recovered with ECDSA over the order's EIP-712 hash
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  file: src/contracts/exchange-v2/lib/LibSignature.sol
  line: 84
  has: signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, which forwards all gas
  for:
  - what
- id: zero-check
  source: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  file: src/contracts/exchange-v2/lib/LibSignature.sol
  line: 87
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: an empty recovery reverts the whole match; under EIP-8151 an account with real code recovers to nothing
  for:
  - justification
  - what
- id: erc1271
  source: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  file: src/contracts/exchange-v2/OrderValidator.sol
  lines:
  - 36
  - 44
  has: if (order.maker.isContract())
  says: when the recovery does not match, a contract maker is asked through ERC-1271 and any other maker reverts
  for:
  - action
  - evidence-1
  - what
- id: length
  source: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  file: src/contracts/exchange-v2/OrderValidator.sol
  lines:
  - 32
  - 35
  has: if (signature.length == 65)
  says: only a 65-byte signature is ECDSA-recovered; any other length goes to the ERC-1271 branch
  for:
  - action
- id: domain
  source: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  file: src/contracts/exchange-v2/OrderValidator.sol
  line: 19
  has: __EIP712_init_unchained("Exchange", "2");
  says: signatures are over the contract's 'Exchange' version '2' EIP-712 domain
  for:
  - notes
- id: no-match
  logs: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  topic: '0x933748cbff9c932c2e48c8bce5a9389b236d6298fcafe332e19500556aca7ef7'
  from: 26437000
  to: 26438999
  count: 0
  says: no order was matched through this address in the 2,000 blocks to the pinned block
  for:
  - notes
- id: no-cancel
  logs: '0xfc7031135a4e22fca8218dfe649c211155290a51'
  topic: '0xf4b038cf57dae62681767ce73aa3e3576128a0bc310dd34540f9526ca813b23f'
  from: 26437000
  to: 26438999
  count: 0
  says: no order was cancelled through this address in the 2,000 blocks to the pinned block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xfc703113, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An ExchangeV2: it takes each order by direct call, plain ECDSA, or the maker''s code via its
    ERC-1271 branch, and a maker whose account takes real code loses only the plain-ECDSA path - the 65-byte recovery
    returns nothing under EIP-8151 and the library''s zero-check reverts the whole match with no try/catch - while
    the direct call and an EIP-7702 delegation keep working, and a maker''s own 65-byte signature never reaches
    the ERC-1271 branch (a caller must pass a signature of another length for it). PQ-19 (signed-shortcut-lost)
    re-rated LOW to INFORMATIONAL as a migration notice. The address looks idle: no Match or Cancel events in the
    2,000 blocks to the block, none in scattered windows back to block 10,000,000, and the row''s own 90-day count
    is 0; the notice is written for the address regardless. Nothing in the verified source, the chain or this repository
    names the team, so project stays empty, and the contract holds nothing, so whose is null. Author and refuter
    agree; no correction was needed.'
- who: "reader-123"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: OrderValidator.sol 22-48 recovers only a 65-byte ECDSA signature, reverts on empty recovery, and keeps the maker's direct call and ERC-1271 paths; all brief checks re-ran ok."
  claims: "88511363bacb1acd87a4d6dbe51f7552abbd8d439b490b5681c55e7394fdb992"
related: []
---

## What happens

The exchange accepts each order from its maker by direct call, ECDSA signature, or the maker's code answering ERC-1271. A maker whose account takes real code loses the ECDSA path: a 65-byte signature no longer recovers and reverts the match; a direct call keeps working.

## Evidence

- [validate](https://etherscan.io/address/0xfc7031135a4e22fca8218dfe649c211155290a51#code) recovers a 65-byte signature with ECDSA and asks a contract maker's code (ERC-1271) when it does not match.
- [matchOrders](https://etherscan.io/address/0xfc7031135a4e22fca8218dfe649c211155290a51#code) checks both orders this way; a maker calling itself needs no signature.

## Reviewer notes

### Mechanism

matchOrders (ExchangeV2Core.sol, lines 35-50) runs validateFull on both orders (lines 41-42): LibOrder.validate checks only the order's start and end times (LibOrder.sol, lines 96-105); validate (OrderValidator.sol, lines 22-48) does the signature work. An order without a salt is accepted only from the maker itself (line 25). With a salt, a maker that calls the match itself is not asked for a signature (line 30). Otherwise a 65-byte signature is recovered with ECDSA over the order's EIP-712 hash in the contract's 'Exchange' version '2' domain (line 34; LibSignature.sol, line 84 calls the ecrecover precompile and line 87 reverts on an empty recovery). When the recovered address is not the maker, a contract maker is asked through IERC1271.isValidSignature with magic 0x1626ba7e (lines 37-41); any other maker reverts (line 43). No stored key exists: the recovered address is compared with order.maker from the calldata, so there is nothing to rotate. Under EIP-8151 the precompile returns no address for an account with real code, so a maker's 65-byte ECDSA signature reaches the line-87 revert and the whole match fails; a signature of another length reaches the ERC-1271 branch, where the maker's account code decides. A 7702-delegated account still recovers. The owner's only functions set proxies, matchers, fees and receivers; none fills an order or touches this check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for makers with code: the branch exists (lines 36-44) and is the remaining signed path; the maker's own 65-byte ECDSA signature never reaches it, because the empty recovery reverts first (LibSignature.sol line 87).
- Ruled out: another signed function left out: the only recovery in the verified source is OrderValidator.sol line 34; cancel takes no signature, and the owner functions set proxies, fees and matchers only.
- Ruled out: an idle or retired copy: the code runs at this address alone (the row's copy count is 1), the owner is set at the block, no Match or Cancel event appears in the 2,000 blocks to the pinned block (the no-match and no-cancel checks), scattered earlier windows held none, and the row's own 90-day count is 0. The notice is written for this address whatever its use.
- Ruled out: fixed gas: the recovery is Solidity's ecrecover builtin (LibSignature.sol line 84), which forwards all gas; the change's higher recovery price makes matching dearer and no fixed amount fails.
- Ruled out: breaks by itself: with nobody migrated every recovery still returns an address, and the dossier lists no replays or traced recoveries for this family; nothing fails before a maker moves to real code.
- Ruled out: signature rechecked later: an order's signature is checked once, inside the matching call; nobody holds it for a later check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.

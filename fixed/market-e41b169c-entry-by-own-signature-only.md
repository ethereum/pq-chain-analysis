---
id: market-e41b169c-entry-by-own-signature-only
format: 2
title: Offerers whose accounts take real code cannot have orders filled here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for an offerer with real code; the taker sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe41b169c5a605ac5476d413ae9b6593c520f7dd3'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0xbc3308567eebb15c437e7b3063f6a29cf20c02f4#code
  proxy_of: '0xbc3308567eebb15c437e7b3063f6a29cf20c02f4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xee48b2367f637534874a03566d9c7a1d2f5a202a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell offerers to finish signed orders here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xe41b169c5a605ac5476d413ae9b6593c520f7dd3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bc3308567eebb15c437e7b3063f6a29cf20c02f4'
  says: the proxy stores the Market implementation in the EIP-1967 slot
  for:
  - notes
- id: code
  code: '0xbc3308567eebb15c437e7b3063f6a29cf20c02f4'
  is: contract
  bytes: 13468
  says: the implementation behind the proxy is a verified contract
  for:
  - notes
- id: verify
  source: '0xbc3308567eebb15c437e7b3063f6a29cf20c02f4'
  file: contracts/Market.sol
  lines:
  - 82
  - 89
  has: address signer = ECDSAUpgradeable.recover(digest, signature);
  says: verify recovers the signer with ECDSAUpgradeable.recover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fulfill
  source: '0xbc3308567eebb15c437e7b3063f6a29cf20c02f4'
  file: contracts/Market.sol
  lines:
  - 91
  - 93
  has: function fulfillOrder(
  says: fulfillOrder is external and the taker sends it
  for:
  - evidence-2
  - justification
  - what
- id: sign-check
  source: '0xbc3308567eebb15c437e7b3063f6a29cf20c02f4'
  file: contracts/Market.sol
  line: 113
  has: _verify(orderHash, order.signature) == order.offerer,
  says: fulfillOrder requires the signature to recover order.offerer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xbc3308567eebb15c437e7b3063f6a29cf20c02f4'
  file: contracts/Market.sol
  lines:
  - 300
  - 305
  has: order.offerer,
  says: fulfillOrder transfers the offerer's NFT to the caller
  for:
  - evidence-2
  - what
- id: cancel
  source: '0xbc3308567eebb15c437e7b3063f6a29cf20c02f4'
  file: contracts/Market.sol
  line: 339
  has: if (msg.sender != offerer) {
  says: cancel requires the offerer as caller
  for:
  - evidence-3
  - what
- id: owner
  call: '0xe41b169c5a605ac5476d413ae9b6593c520f7dd3'
  fn: owner()(address)
  is: '0x51b1250a1be6579442b0ab129f951c6824813300'
  says: the proxy's owner at the block is 0x51B1250a1BE6579442B0ab129F951c6824813300
  for:
  - notes
- id: no-1271
  selector: '0xbc3308567eebb15c437e7b3063f6a29cf20c02f4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
- id: no-1271-legacy
  selector: '0xbc3308567eebb15c437e7b3063f6a29cf20c02f4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe41b169c5a605ac5476d413ae9b6593c520f7dd3'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 833 recoveries on this code, the last at block 19,132,611
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e41b169c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Market 0xe41b169c: an EIP-1967 proxy whose implementation slot holds 0xbc3308567eebb15c437e7b3063f6a29cf20c02f4
    (13,468 bytes, verified); owner 0x51B1250a1BE6579442B0ab129F951c6824813300. fulfillOrder (contracts/Market.sol
    91-326) is external payable and the taker sends it; it requires _verify(orderHash, order.signature) == order.offerer
    (112-115), with _verify (82-89) recovering with ECDSAUpgradeable.recover (87). Passing transfers the offerer''s
    NFT to msg.sender (301-314). cancel (328-370) requires msg.sender == offerer (339) and only cancels. PQ-21 entry-by-own-signature-only,
    migration notice, INFORMATIONAL, liveness: an offerer whose account takes real code cannot have its order filled;
    the taker sends and the offerer''s account is never called before the check, so the offerer cannot vouch; unfixed:
    no-vouch (lead ruling #4197). No ERC-1271 path; the proxy holds 0 ETH. Refuter r-e41b169c agreed; draft and
    refute written in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source and call checks at the block: the proxy implementation slot and owner, fulfillOrder recovering the offerer with ECDSAUpgradeable against order.offerer, the NFT transfer to the caller, cancel requiring the offerer, no ERC-1271 path, and 0 ETH held."
  claims: "54ced7d56fb8a3f820993ef96178a95143c242cab8fac8c39e80d49b85b7ee18"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends the call and loses the trade when the offerer's signature fails, so it calls the offerer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The taker sends the call and loses the trade if the offerer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "58aed242fc400e09479c8059159aa4953b487be9b4bbbb9fb7e46c3441fd9a06"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfill and sign-check show the taker sends and loses the trade when the offerer's signature fails, so it calls that wallet first: covered"
  claims: "58aed242fc400e09479c8059159aa4953b487be9b4bbbb9fb7e46c3441fd9a06"
related: []
---

## What happens

fulfillOrder fills an offerer's signed order when the signature recovers the offerer. cancel needs no signature. The taker sends the call and loses the trade if that signature fails, so it can call the offerer's wallet first, which vouches.

## Evidence

- [Market.sol](https://etherscan.io/address/0xe41b169c5a605ac5476d413ae9b6593c520f7dd3#code) recovers the offerer with ECDSAUpgradeable.recover and requires it to equal order.offerer; no ERC-1271 path.
- [fulfillOrder](https://etherscan.io/address/0xe41b169c5a605ac5476d413ae9b6593c520f7dd3#code) is public and moves the offerer's NFT to the caller, so the taker sends the call.
- [cancel](https://etherscan.io/address/0xe41b169c5a605ac5476d413ae9b6593c520f7dd3#code) requires the offerer to be the caller and only cancels the order.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (implementation slot 0x3608...2bbc holds 0xbc3308567eebb15c437e7b3063f6a29cf20c02f4; owner 0x51B1250a1BE6579442B0ab129F951c6824813300). In Market (contracts/Market.sol), fulfillOrder (91-326) is external payable nonReentrant and the taker sends it. It hashes the order (97), checks the time and status (99-109), and requires _verify(orderHash, order.signature) == order.offerer (112-115); _verify (82-89) recovers with ECDSAUpgradeable.recover (87). Neither ERC-1271 selector is in the runtime code, so an empty recovery does not equal a nonzero offerer and the require reverts. Passing transfers the offerer's NFT to msg.sender (301-314) and pays the offerer (235-317). cancel (328-370) requires msg.sender == offerer (339) and only sets the order cancelled (361-362). The taker sends the call and loses the trade when the offerer's signature fails, so it can call the offerer's wallet first, whose code vouches. The proxy holds 0 ETH at the block. The census records 833 recoveries on this code, the last at block 19,132,611.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for offerers with real code: the runtime code has neither isValidSignature selector and _verify recovers with ECDSAUpgradeable only.
- Ruled out: a direct call for the offerer: fulfillOrder is the function that fills an order and it needs the offerer's signature (112-115).
- Ruled out: the offerer is the caller: fulfillOrder is public and moves the offerer's NFT to msg.sender (301-314), so the taker sends it.
- Ruled out: the offerer is called first: fulfillOrder checks the signature (112-115) before the transfers (300-317) and never calls the offerer's account.
- Ruled out: cancel replaces the fill: it requires msg.sender == offerer (339) and only sets the order cancelled (361-362).
- Ruled out: a fixed or tight gas amount: ECDSAUpgradeable.recover calls ecrecover with all remaining gas (87).
- Ruled out: a closed path: the proxy runs the implementation and the census records 833 recoveries, the last at block 19,132,611.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.

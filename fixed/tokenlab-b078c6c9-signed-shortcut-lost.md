---
id: tokenlab-b078c6c9-signed-shortcut-lost
format: 2
title: TokenLab makers lose signed orders once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only a maker's signed order breaks when its account takes real code; posting the order on-chain still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb078c6c920bd68d3cdc9ab9e544b5bf0f45ead4e'
  name: TokenLab
  code: verified
  code_url: https://etherscan.io/address/0xb078c6c920bd68d3cdc9ab9e544b5bf0f45ead4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00fefc2be1c16428943a7cf726cc48a1e3ed7f42'
value:
  usd: 1726
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to post orders on-chain with order() and cancel them on-chain once their accounts take real
  code.
evidence_level: source
checks:
- id: signed-order
  source: '0xb078c6c920bd68d3cdc9ab9e544b5bf0f45ead4e'
  file: TokenLab.sol
  line: 124
  has: (orders[user][hash] || ecrecover(sha3("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade() takes an order posted on-chain or one signed with ECDSA by the maker
  for:
  - evidence-1
  - justification
  - what
- id: post-order
  source: '0xb078c6c920bd68d3cdc9ab9e544b5bf0f45ead4e'
  file: TokenLab.sol
  lines:
  - 115
  - 117
  has: orders[msg.sender][hash] = true;
  says: order() lets a maker post the order by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0xb078c6c920bd68d3cdc9ab9e544b5bf0f45ead4e'
  file: TokenLab.sol
  line: 170
  has: require ((orders[msg.sender][hash] || ecrecover(
  says: cancelOrder accepts an order the caller posted on-chain
  for:
  - action
- id: deposits
  source: '0xb078c6c920bd68d3cdc9ab9e544b5bf0f45ead4e'
  file: TokenLab.sol
  line: 85
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: what the contract holds is credited to its depositors
  for:
  - what
  - whose
- id: withdraw
  source: '0xb078c6c920bd68d3cdc9ab9e544b5bf0f45ead4e'
  file: TokenLab.sol
  lines:
  - 89
  - 92
  has: require(msg.sender.call.value(amount)());
  says: withdraw() pays the caller its own balance with all gas and no signature
  for:
  - justification
- id: no-proxy
  storage: '0xb078c6c920bd68d3cdc9ab9e544b5bf0f45ead4e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b078c6c9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TokenLab exchange (verified, EtherDelta-style): trade() and cancelOrder accept orders[user][hash]
    or an ECDSA recovery of the user, and order() lets the same maker post the same order on chain directly. Re-rated
    LOW -> INFORMATIONAL PQ-19, liveness: withdraw() pays the caller with call.value, not a 2,300-gas transfer.
    No proxy and no ERC-1271 path. The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade() takes orders[user][hash] or an ECDSA signature by user (TokenLab.sol:124); order() posts the same order by direct call (115-117), so it fits PQ-19"
  claims: "1ee2db6fa1dc781e23170f80bc4399a99ab3aff9c01d61d2e77f9d58d319f01b"
related: []
---

## What happens

TokenLab, an exchange of depositors' balances, fills an order that its maker posted on-chain or signed with ECDSA. A maker whose account takes real code loses the signed path; posting the order on-chain still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [trade](https://etherscan.io/address/0xb078c6c920bd68d3cdc9ab9e544b5bf0f45ead4e#code) accepts an order posted with order() or one whose ECDSA signer is the maker.

## Reviewer notes

### Mechanism

trade() (lines 121-131) hashes the order and accepts it if orders[user][hash] is set or ecrecover of the signed-message hash equals user; tradeBalances then moves the maker's tokenGive balance to the taker. order() (lines 115-119) sets orders[msg.sender][hash] with a direct call, so a maker with real code can still place the same order. cancelOrder (lines 168-173) accepts an on-chain order or an ECDSA signature by the caller; a maker with real code posts then cancels. withdraw and withdrawToken pay the caller's own balance with no signature (withdraw forwards all gas). No ERC-1271, no proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unsigned path for the same act: order() posts the same order by a direct call, so nothing is locked.
- Ruled out: a fixed gas amount to the precompile: ecrecover is called with all gas (Solidity built-in).
- Ruled out: a 2,300-gas exit: withdraw() uses call.value with all gas (line 92).
- Ruled out: a proxy: the EIP-1967 implementation slot is empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: bebop-43065622-entry-by-own-signature-only
format: 2
title: Bebop swap orders stop working for takers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a taker with real code; the maker sends and loses the swap, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43065622070e23b8c3f2114e6974b71dc8027583'
  name: Bebop
  code: verified
  code_url: https://etherscan.io/address/0x43065622070e23b8c3f2114e6974b71dc8027583#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Serve takers whose accounts take real code through a settlement contract that asks ERC-1271; this one cannot
  change.
evidence_level: source
checks:
- id: ecdsa
  source: '0x43065622070e23b8c3f2114e6974b71dc8027583'
  file: Bebop.sol
  line: 255
  has: address trader = ecrecover(h, v, r, s);
  says: the order's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: taker
  source: '0x43065622070e23b8c3f2114e6974b71dc8027583'
  file: Bebop.sol
  line: 257
  has: require(trader == order.taker_address, "Invalid signature");
  says: the recovered address must be the taker named in the order
  for:
  - evidence-1
  - justification
  - what
- id: maker-only
  source: '0x43065622070e23b8c3f2114e6974b71dc8027583'
  file: Bebop.sol
  lines:
  - 258
  - 259
  has: require(msg.sender == order.maker_address, "Maker address mismatch");
  says: only the maker, never the taker, can submit the order
  for:
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x43065622070e23b8c3f2114e6974b71dc8027583'
  file: Bebop.sol
  lines:
  - 356
  - 360
  has: IERC20(order.base_token).transferFrom(
  says: the taker's base tokens are pulled from its own account to the maker at settlement
  for:
  - justification
- id: settle-sel
  selector: '0x43065622070e23b8c3f2114e6974b71dc8027583'
  fn: SettleOrder((uint256,address,address,address,address,uint256,uint256,address),bytes)
  says: the deployed code has the SettleOrder entry point of the verified source
  for:
  - what
- id: no-1271
  selector: '0x43065622070e23b8c3f2114e6974b71dc8027583'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-2
  - what
- id: no-owner
  selector: '0x43065622070e23b8c3f2114e6974b71dc8027583'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - action
  - evidence-2
- id: no-upgrade
  selector: '0x43065622070e23b8c3f2114e6974b71dc8027583'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
- id: not-proxy
  storage: '0x43065622070e23b8c3f2114e6974b71dc8027583'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-2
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
- who: r-43065622, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bebop: a swap settles only when the taker''s ECDSA signature (EIP-712, chain id, single-use hash,
    expiry) recovers to the taker, and only the maker submits (lines 255-259); no ERC-1271, owner or upgrade. PQ-21,
    INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00
    on #4194: the signer loses, and another party sends the checking call, which the card''s check names; until
    the owner rules, such rows do not move to fixed/. Corrected by the reader after the refuter: unfixed added and
    What happens rewritten to say who sends. Reviewer notes rewritten before filing so that none says the vouch
    covers the card.'
- who: "reader-183"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bebop.sol 255-259: ecrecover must equal the taker and only the maker submits; no 1271 selector, owner or upgrade; sender gate checked: PQ-21, unfixed no-vouch per lead ruling"
  claims: "8c498a62f292d20ce4443a1ab52e9c84665536e9033d6ceb732d60eeee67eb33"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the maker sends the call and loses the swap when the taker's signature fails, so it calls the taker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The maker sends the call and loses the swap if the taker's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "6eb49876b0319e69b14468dc66141dfd089d32c75349015902061dc6f94e5a04"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: maker-only and taker show the maker submits the order and loses the swap when the taker's signature fails, so it calls that wallet first: covered"
  claims: "6eb49876b0319e69b14468dc66141dfd089d32c75349015902061dc6f94e5a04"
related: []
---

## What happens

This Bebop contract settles a swap only when the taker's ECDSA signature recovers to the taker; only the maker may submit it. The maker sends the call and loses the swap if that signature fails, so it can call the taker's wallet first, which vouches.

## Evidence

- [assertValidOrder](https://etherscan.io/address/0x43065622070e23b8c3f2114e6974b71dc8027583#code) requires the recovered address to equal the taker and the caller to be the maker.
- The [contract](https://etherscan.io/address/0x43065622070e23b8c3f2114e6974b71dc8027583#code) has no ERC-1271 call, no owner and no upgrade function.

## Reviewer notes

### Mechanism

SettleOrder, SettleOrder2 and SettleOrder3 (lines 340-459) first call assertValidOrder, assertValidOrder2 or assertValidOrder3 (lines 248-322). Each hashes the order as EIP-712 typed data, recovers the signer with ecrecover and requires it to equal order.taker_address, requires msg.sender to be order.maker_address and not the taker, checks the expiry and that the hash was not used. The settlement then marks the hash used, sends the maker's quote tokens (or ETH from msg.value) to order.receiver, and pulls the taker's approved base tokens to the maker with transferFrom. No function lets a taker trade by a direct call, and no path asks a signer with code through ERC-1271. The contract keeps no balances: tokens move between the parties' own accounts. The maker sends the call and loses the swap when the taker's signature fails, so it can call the taker's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: the code holds no isValidSignature(bytes32,bytes) selector and the source has none (lines 248-322).
- Ruled out: a direct call by the taker: every settle function requires msg.sender == maker_address and msg.sender != the recovered taker (lines 258-259, 289-290, 316-317).
- Ruled out: a rated issue on activation: ecrecover is the Solidity builtin, which forwards all gas; no fixed gas amount appears in the source.
- Ruled out: a signature another party relied on (rechecked later): the taker's signature is checked in the same call that settles the trade, and an unsettled order only expires.
- Ruled out: funds locked by the 2,300-gas ETH transfer to order.receiver (line 332): if the receiver cannot take it, the whole settlement reverts and nothing stays in the contract.
- Ruled out: use at the block: the dossier has no activity leads and I read no logs, so the card states no activity; the contract has no pause or owner, so its path is open.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.

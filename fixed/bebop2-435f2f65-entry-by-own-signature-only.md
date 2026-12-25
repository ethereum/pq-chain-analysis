---
id: bebop2-435f2f65-entry-by-own-signature-only
format: 2
title: Bebop2 swap takers whose accounts take real code can no longer trade
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a taker with real code; the maker sends and loses the swap, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x435f2f65651e1d32b0bcf094ed6ca1eb04838345'
  name: Bebop2
  code: verified
  code_url: https://etherscan.io/address/0x435f2f65651e1d32b0bcf094ed6ca1eb04838345#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell takers that an account with real code cannot sign orders for this contract; an EIP-7702 delegation
  still works.
evidence_level: source
checks:
- id: recover
  source: '0x435f2f65651e1d32b0bcf094ed6ca1eb04838345'
  file: Bebop2.sol
  line: 256
  has: address trader = ecrecover(h, v, r, s);
  says: assertValidOrder recovers the order's signer with a plain ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x435f2f65651e1d32b0bcf094ed6ca1eb04838345'
  file: Bebop2.sol
  line: 258
  has: require(trader == order.taker_address, "Invalid signature");
  says: the recovered address must be the taker named in the order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: not-self
  source: '0x435f2f65651e1d32b0bcf094ed6ca1eb04838345'
  file: Bebop2.sol
  line: 259
  has: require(msg.sender != trader, "Maker/taker must be different address");
  says: the caller must be someone other than the taker
  for:
  - evidence-1
  - justification
  - what
- id: settle
  source: '0x435f2f65651e1d32b0bcf094ed6ca1eb04838345'
  file: Bebop2.sol
  lines:
  - 338
  - 344
  has: bytes32 h = assertValidOrder(order, sig);
  says: SettleOrder runs the signature check before it moves anything
  for:
  - evidence-2
  - what
- id: maker-pays
  source: '0x435f2f65651e1d32b0bcf094ed6ca1eb04838345'
  file: Bebop2.sol
  lines:
  - 345
  - 352
  has: msg.sender,
  says: SettleOrder pays the quote amount from the caller to the taker
  for:
  - evidence-2
- id: taker-pull
  source: '0x435f2f65651e1d32b0bcf094ed6ca1eb04838345'
  file: Bebop2.sol
  lines:
  - 353
  - 359
  has: IERC20(order.base_token).transferFrom(
  says: SettleOrder pulls the base amount from the taker to the caller
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x435f2f65651e1d32b0bcf094ed6ca1eb04838345'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x435f2f65651e1d32b0bcf094ed6ca1eb04838345'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - action
  - evidence-1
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
- who: r-435f2f65, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bebop2: a swap settles only when the taker named in the order signed it with ECDSA (EIP-712, chain
    id), and the taker may not submit (line 259); no ERC-1271, owner or pause. PQ-21, INFORMATIONAL, liveness. Kept
    in findings/ with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and
    another party sends the checking call, which the card''s check names; until the owner rules, such rows do not
    move to fixed/. Corrected by the reader after the refuter: unfixed added and What happens rewritten to say who
    sends. Reviewer notes rewritten before filing so that none says the vouch covers the card.'
- who: "reader-183"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bebop2 settles only when ecrecover returns order.taker_address and the taker cannot submit; no 1271, owner or pause; checks re-read ok; sender gate checked: PQ-21, unfixed no-vouch per lead ruling"
  claims: "7254d662719ba0210c2761e52c413b5da2fe7057633c5bf5f8d116f0063082de"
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
  claims: "62c14540bf7144aeabb4d587ea64f3686634de06ec94b3e988564e688e5becb1"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: not-self, maker-pays and taker-pull show the maker sends and loses the swap when the taker's signature fails, so it calls that wallet first: covered"
  claims: "62c14540bf7144aeabb4d587ea64f3686634de06ec94b3e988564e688e5becb1"
related: []
---

## What happens

Bebop2 settles a swap only when the taker named in the order signed it with ECDSA; the maker sends the call. The maker sends the call and loses the swap if that signature fails, so it can call the taker's wallet first, which vouches.

## Evidence

- [assertValidOrder](https://etherscan.io/address/0x435f2f65651e1d32b0bcf094ed6ca1eb04838345#code) requires the ECDSA signer to be the order's taker and the caller someone else; there is no ERC-1271 path.
- [SettleOrder](https://etherscan.io/address/0x435f2f65651e1d32b0bcf094ed6ca1eb04838345#code) pays the taker from the caller and pulls the taker's tokens to the caller.

## Reviewer notes

### Mechanism

SettleOrder (lines 338-370), SettleOrder2 (373-411) and SettleOrder3 (414-457) first call assertValidOrder, assertValidOrder2 or assertValidOrder3 (249-320). Each splits the 65-byte signature, hashes the EIP-712 order and recovers it with a plain ecrecover (lines 256, 278, 304), then requires the recovered address to equal order.taker_address (258, 280, 306) and msg.sender to differ from it (259, 289, 315), with an unexpired order and an unused hash. The settle function marks the hash used, pays the taker the quote amount from msg.sender (ETH by msg.value, or a token by transferFrom, lines 322-335) and pulls the base amount from the taker to msg.sender with transferFrom (353-359). So the maker sends the call and the taker can trade only by its ECDSA signature. Under EIP-8151 a taker whose account has real code recovers no address, so its orders fail; neither ERC-1271 selector is in the code. The maker needs no signature: it is msg.sender. The contract has no owner, pause or admin function in its source; owner() and admin() give no answer at the block. The maker sends the call and loses the swap when the taker's signature fails, so it can call the taker's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the taker: every settle function requires msg.sender to differ from the recovered taker (lines 259, 289, 315), and no other function moves tokens.
- Ruled out: an ERC-1271 path or a code-size branch: neither the final nor the legacy isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery is Solidity's built-in ecrecover (pragma >=0.7.0), which forwards all remaining gas; nothing fails with nobody migrating.
- Ruled out: a signature rechecked later: each order's signature is checked in the same call that settles it.
- Ruled out: a closed path: the contract has no owner, pause or expiry of its own in the source; only each order's expiry applies.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.

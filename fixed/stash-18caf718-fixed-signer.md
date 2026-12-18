---
id: stash-18caf718-fixed-signer
format: 2
title: Stash's immutable owner must keep answering ERC-1271 to keep signing punk bids
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that does not answer ERC-1271; the owner cannot be replaced.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x18caf718035286e43738681a281752f287c1c30e"
  name: "Stash"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x18caf718035286e43738681a281752f287c1c30e#code
  proxy_of: "0x00000000000060d035a8002956b5fb02e3968eec"
  copies: 17
  family: "0xc6d955ec3ae53a33bcee086c906f3ed1b751e20ea4f29f2a02d3617918fa2f1c"
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the owner's account free of real code, or make sure its new code answers ERC-1271, before placing further signed punk bids.
evidence_level: source
checks:
- id: impl
  storage: "0x18caf718035286e43738681a281752f287c1c30e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000060d035a8002956b5fb02e3968eec"
  says: the proxy runs the verified Stash implementation
  for:
  - notes
- id: owner
  call: "0x18caf718035286e43738681a281752f287c1c30e"
  fn: owner()(address)
  is: "0x6ddff4918c1a554d306c41b57b2824c6a4077b06"
  says: the stash's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: "0x6ddff4918c1a554d306c41b57b2824c6a4077b06"
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: no-upgradeto
  selector: "0x00000000000060d035a8002956b5fb02e3968eec"
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo selector
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x00000000000060d035a8002956b5fb02e3968eec"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall selector either, so nothing in it can upgrade the stash
  for:
  - upgradeable
- id: owner-nonce
  nonce: "0x6ddff4918c1a554d306c41b57b2824c6a4077b06"
  is: 66
  says: the owner has sent 66 transactions
  for:
  - notes
- id: owner-decl
  source: "0x00000000000060d035a8002956b5fb02e3968eec"
  file: src/Stash.sol
  line: 150
  has: address public owner;
  says: the owner is described in the source as set once at initialization
  for:
  - action
  - justification
  - what
- id: initialize-src
  source: "0x00000000000060d035a8002956b5fb02e3968eec"
  file: src/Stash.sol
  lines: [173, 178]
  has: function initialize(address _owner) external {
  says: initialize can only write the owner once; no other function ever writes it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initialize-again
  call: "0x18caf718035286e43738681a281752f287c1c30e"
  fn: initialize(address)
  args:
  - "0x000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: initialize cannot set another owner
  for:
  - notes
- id: recover
  source: "0x00000000000060d035a8002956b5fb02e3968eec"
  file: src/Stash.sol
  line: 675
  has: return SignatureCheckerLib.isValidSignatureNow(owner, hash, signature);
  says: a punk bid passes only if the owner's signature verifies, by ECDSA or, as a fallback, by asking the owner through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: processpunkbid-src
  source: "0x00000000000060d035a8002956b5fb02e3968eec"
  file: src/Stash.sol
  line: 306
  has: if (!_isValidSignature(bid, signature)) revert InvalidSignature();
  says: processPunkBid, the only path that accepts a punk bid, reverts unless that signature check passes
  for:
  - evidence-1
  - what
- id: withdraw-src
  source: "0x00000000000060d035a8002956b5fb02e3968eec"
  file: src/Stash.sol
  line: 448
  has: function withdraw(address tokenAddress, uint256 amount) external onlyOwner {
  says: withdrawing funds checks only the caller's address, not a signature, so it is unaffected and stays open to the owner
  for:
  - evidence-3
  - notes
- id: onlyowner-src
  source: "0x00000000000060d035a8002956b5fb02e3968eec"
  file: src/Stash.sol
  lines: [103, 106]
  has: if (msg.sender != owner) revert CallerNotAuction();
  says: onlyOwner checks the caller's address, not a signature
  for:
  - evidence-3
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-17
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: processPunkBid needs the immutable owner's signature via SignatureCheckerLib (line 675); owner is set only by initialize (173-178); withdraw is onlyOwner; checks ok."
  claims: "af5ce3d1e25e54c6db148d49dec9e98b8add585d3476f2eb56021c657ebd1fb9"
related: []
---

## What happens

This Stash accepts a signed punk bid only from its immutable owner, by ECDSA or, as a fallback, ERC-1271. If that owner's account takes real code that does not answer ERC-1271, no bid of the owner's can ever be signed again; the owner cannot be replaced.

## Evidence

- [_isValidSignature](https://sourcify.dev/server/repo-ui/1/0x00000000000060d035a8002956b5fb02e3968eec) checks a punk bid against the owner by ECDSA, or by ERC-1271 as a fallback.
- The owner is [set once at initialization](https://sourcify.dev/server/repo-ui/1/0x00000000000060d035a8002956b5fb02e3968eec); no function ever writes it again.
- [withdraw](https://sourcify.dev/server/repo-ui/1/0x00000000000060d035a8002956b5fb02e3968eec) and the other owner-only functions check only the caller's address, so fund custody is unaffected.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of Stash 0x00000000000060d035a8002956b5fb02e3968eec, initialized (its "permanent and immutable owner", per the source comment). processPunkBid (line 293) is the only path that accepts a CryptoPunk bid signed by the owner; it reverts (line 306) unless _isValidSignature (lines 653-676) returns true. That function builds an EIP-712 digest over the bid and calls SignatureCheckerLib.isValidSignatureNow(owner, hash, signature) (line 675), Solady's helper that first tries ECDSA.recover against the owner for a 64- or 65-byte signature, and falls through to an ERC-1271 staticcall on the owner for any signature that does not recover that way. owner (line 150) is written only by initialize (lines 173-178), which reverts if the stash is already initialized; no other function in the source writes it, so there is no rotation path at all. placeOrder (a separate, non-CryptoPunk order mechanism) checks tx.origin == owner directly and is unrelated to this signature path. withdraw and the other owner-only functions (onlyOwner, lines 103-106) check only msg.sender == owner, so the owner's own address, whatever code it runs, can always call them directly; only the signed punk-bid path depends on ecrecover. The owner 0x6ddff4918c1a554d306c41b57b2824c6a4077b06 has no code and nonce 66.

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 17 addresses running this proxy code; no account of this family holds value, so the first row was taken (per the brief).
- Ruled out: a lost signed shortcut (PQ-19): there is no direct-call equivalent for placing a signed CryptoPunk bid; placeOrder is a different, non-CryptoPunk mechanism gated by tx.origin, not by this signature.
- Ruled out: not affected through the ERC-1271 fallback: SignatureCheckerLib.isValidSignatureNow does ask the owner through ERC-1271 when ECDSA fails, but nothing guarantees a migrated owner's new code implements it, so the card still files as a migration notice rather than not affected.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas.
- Ruled out: an unset owner: owner() returns a non-zero address and initialize reverts as already initialized.
- Ruled out: fund custody breaking: withdraw, withdrawERC721, withdrawERC1155 and withdrawPunks all check only the caller's address, with no ECDSA step, so the owner keeps full custody of whatever the stash holds regardless of migration.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.

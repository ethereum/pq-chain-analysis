---
id: posalightclient-2802e5fa-rotate-signer-before-migrating
format: 2
title: Darwinia light client relayers must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Imports and set changes stop if three relayers take real code; users can''t make a relayer vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  name: POSALightClient
  project: darwinia
  code: verified
  code_url: https://etherscan.io/address/0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839#code
  copies: 2
  family: 8a07d22aaf4575a9fc9a9902426289af
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Swap out a relayer key with swap_relayer, signed by three relayers, before that relayer's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  file: POSALightClient.sol
  line: 437
  has: current = ECDSA.recover(dataHash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  file: POSALightClient.sol
  line: 438
  has: require(current > last && relayers[current] != false, "!signer");
  says: each recovered address must be a stored relayer
  for:
  - evidence-1
  - justification
  - what
- id: import
  source: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  file: POSALightClient.sol
  lines:
  - 501
  - 514
  has: _check_relayer_signatures(commitment_hash, signatures);
  says: import_message_commitment stores a new message root only after the relayer signature check
  for:
  - what
- id: swap
  source: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  file: POSALightClient.sol
  lines:
  - 342
  - 355
  has: _verify_relayer_signatures(SWAP_RELAYER_SIG, abi.encode(_prevRelayer, _oldRelayer, _newRelayer), _signatures);
  says: swap_relayer replaces a relayer when the current relayers sign it
  for:
  - action
  - justification
- id: threshold
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: get_threshold()(uint256)
  is: '3'
  says: three relayer signatures are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: count
  storage: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the relayer count is 5
  for:
  - action
  - evidence-1
  - what
- id: lastimport
  tx: '0x09ef2aa32b2e0203db4d3a739f70c5d36060e86835611bfdcf1bc15985cbd08e'
  to: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  ok: true
  says: the transaction at block 19,437,736 that imported the current message root
  for:
  - evidence-2
  - what
- id: lastroot
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: block_number()(uint256)
  is: '2266720'
  says: the stored Darwinia block number is still the one that import set
  for:
  - evidence-2
  - what
- id: team
  source: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  file: POSALightClient.sol
  line: 1
  has: // Verified by Darwinia Network
  says: the verified source names Darwinia Network
  for:
  - project
- id: previmport
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: block_number()(uint256)
  at: 19437735
  is: '2255560'
  says: one block earlier the stored Darwinia block number was 2,255,560, so the root changed at block 19,437,736
  for:
  - evidence-2
  - what
- id: added
  logs: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  topic: '0xd68caa126e02d8ca92285deaa53a0d5d4f692e587b00422ce504661cc74361bc'
  from: 17129468
  to: 17129468
  count: 5
  says: five relayers were added at deployment
  for:
  - what
- id: nonce
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: nonce()(uint256)
  is: '0'
  says: 'the relayer set has never been changed: every change increments the nonce'
  for:
  - what
- id: r1
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: is_relayer(address)(bool)
  args:
  - '0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9'
  is: 'true'
  says: 0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9 is a relayer
  for:
  - what
- id: c1
  code: '0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9'
  is: empty
  says: relayer 0x953d65e6054b7eb1629f996238c0aa9b4e2dbfe9 has no code
  for:
  - justification
- id: r2
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: is_relayer(address)(bool)
  args:
  - '0x7c9b3d4cfc78c681b7460acde2801452aef073a9'
  is: 'true'
  says: 0x7c9b3d4cfc78c681b7460acde2801452aef073a9 is a relayer
  for:
  - what
- id: c2
  code: '0x7c9b3d4cfc78c681b7460acde2801452aef073a9'
  is: empty
  says: relayer 0x7c9b3d4cfc78c681b7460acde2801452aef073a9 has no code
  for:
  - justification
- id: r3
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: is_relayer(address)(bool)
  args:
  - '0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8'
  is: 'true'
  says: 0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8 is a relayer
  for:
  - what
- id: c3
  code: '0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8'
  is: empty
  says: relayer 0x717c38fd5fdecb1b105a470f861b33a6b0f9f7b8 has no code
  for:
  - justification
- id: r4
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: is_relayer(address)(bool)
  args:
  - '0x3e25247cff03f99a7d83b28f207112234fee73a6'
  is: 'true'
  says: 0x3e25247cff03f99a7d83b28f207112234fee73a6 is a relayer
  for:
  - what
- id: c4
  code: '0x3e25247cff03f99a7d83b28f207112234fee73a6'
  is: empty
  says: relayer 0x3e25247cff03f99a7d83b28f207112234fee73a6 has no code
  for:
  - justification
- id: r5
  call: '0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839'
  fn: is_relayer(address)(bool)
  args:
  - '0x2eabe5c6818731e282b80de1a03f8190426e0dd9'
  is: 'true'
  says: 0x2eabe5c6818731e282b80de1a03f8190426e0dd9 is a relayer
  for:
  - what
- id: c5
  code: '0x2eabe5c6818731e282b80de1a03f8190426e0dd9'
  is: empty
  says: relayer 0x2eabe5c6818731e282b80de1a03f8190426e0dd9 has no code
  for:
  - justification
- id: "who-sends"
  source: "0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839"
  file: "POSALightClient.sol"
  line: 501
  has: "function import_message_commitment("
  says: "anyone can send an import with the relayers' signatures"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2802e5fa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-109, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: Darwinia light client, 3 of 5 stored relayers sign roots with ECDSA; no admin,
    the relayers can swap a key with swap_relayer; last import March 2024. Correction: dropped the author''s open
    question (who still reads merkle_root), since the card claims nothing about use and an INFORMATIONAL notice
    does not depend on it'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relayer signatures are recovered with ECDSA.recover and matched to stored relayers (lines 437-438); swap_relayer rotates via 3-of-5 signatures, and the node confirms threshold 3, count 5, plain-account relayers."
  claims: "7e3391c57616e71f2f03db19ceca34d8a5aa3802bd0ce7bf381a6e16cb2e52b2"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: the light client holds nothing and only imports and set changes stop; relayers are the five deployment keys (no code), no owner or upgrade; same as sibling f46349a3."
  claims: "45862b87e05ac7bc53b314f8fcd61589ef9a7882d626726b3defbde35f58c8cf"
related: []
---

## What happens

This light client imports Darwinia message roots signed with ECDSA by three of its five stored relayers; they also sign set changes. If three take real code, both stop, and whoever waits for a message can't make a relayer vouch; a 7702 delegation keeps working. Its last import was in March 2024.

## Evidence

- [_check_n_signatures](https://etherscan.io/address/0x2802e5fa6251b1d0be2ae57cd1e17422b5b35839#code) recovers each signature and requires a stored relayer; 3 of 5 must sign.
- [Last import](https://etherscan.io/tx/0x09ef2aa32b2e0203db4d3a739f70c5d36060e86835611bfdcf1bc15985cbd08e), block 19,437,736 (March 2024); the stored root is still the one it set.

## Reviewer notes

### Mechanism

import_message_commitment (lines 501-516) requires the commitment's nonce to equal the stored nonce, then _check_relayer_signatures (409-419) builds an EIP-712 hash and _check_n_signatures (426-441) recovers threshold signatures with ECDSA.recover (ecrecover, all gas forwarded) and requires each recovered address to be a stored relayer, in ascending order. The relayer set changes only through add_relayer, remove_relayer, swap_relayer and change_threshold, each approved by threshold relayer signatures through the same check (387-403). There is no owner, admin or upgrade path. At the block the threshold is 3 and the count is 5; the five relayers added at deployment (block 17,129,468) are all still relayers and are plain accounts with no code. The relayer nonce is 0, so the set was never changed. If three relayers move their accounts to real code before a swap, neither imports nor rotation can pass again. Like posalightclient-f46349a3: import_message_commitment has no gate on its sender. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for relayers with code: _check_n_signatures has none (lines 426-441).
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity, which forwards all gas (line 166).
- Ruled out: an owner or upgrade path: the contract has no owner, no admin and no DELEGATECALL; the tool read it as not upgradeable.
- Ruled out: relayers already with code: all five relayers added at deployment are plain accounts at the block.
- Ruled out: copies: the code-copies table lists only this address for its code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).

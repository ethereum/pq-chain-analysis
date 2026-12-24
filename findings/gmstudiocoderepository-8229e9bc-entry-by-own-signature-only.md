---
id: gmstudiocoderepository-8229e9bc-entry-by-own-signature-only
format: 2
title: Artists whose accounts take real code cannot be recorded as signing a collection
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner or a manager sends and earns nothing, so no-vouch stays.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  name: GmStudioCodeRepository
  code: verified
  code_url: https://etherscan.io/address/0x8229e9bc30cb02c2d9af25022bc146a302c48c47#code
  copies: 1
  upgradeable: 'no'
  admin: '0x16485319aa0ad7a4e68176fbaada235c92acae2e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Record each artist's signature before the artist's account takes real code, or have the artist sign from
  another account.
evidence_level: source
checks:
- id: entry
  source: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  file: contracts/code-repository/GmStudioCodeRepository.sol
  lines:
  - 273
  - 279
  has: _addArtistWithSignature(collection, artist, signature);
  says: the signed entry takes the artist as an argument
  for:
  - action
  - evidence-1
- id: gate
  source: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  file: contracts/code-repository/GmStudioCodeRepository.sol
  lines:
  - 302
  - 307
  has: if (!(msg.sender == owner() || isManager[msg.sender]))
  says: only the owner or a manager passes the modifier that addArtistWithSignature carries (line 277)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: record
  source: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  file: contracts/code-repository/GmStudioCodeRepository.sol
  lines:
  - 476
  - 489
  has: data.artist = artist;
  says: 'the whole function: it writes the artist in the collection''s data, checks the signature, and moves no
    funds'
  for:
  - justification
  - what
- id: recover
  source: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  file: contracts/code-repository/GmStudioCodeRepository.sol
  line: 487
  has: address signer = ECDSA.recover(message, signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  file: contracts/code-repository/GmStudioCodeRepository.sol
  line: 488
  has: if (signer != artist) revert InvalidSignature();
  says: the call reverts unless the signer is the named artist
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the built-in ecrecover
  for:
  - what
- id: sender-refused
  call: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  fn: addArtistWithSignature(address,address,bytes)()
  args:
  - '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  - '0x8620041dc516b1ab8597e3e6afc3ddcebc639f9c'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x8620041dc516b1ab8597e3e6afc3ddcebc639f9c'
  reverts_with: '0x2556aead'
  says: an artist recorded here that sends the call itself is refused with OnlyManagerOrOwner
  for:
  - what
- id: open
  call: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  fn: addArtistWithSignature(address,address,bytes)()
  args:
  - '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  - '0x8620041dc516b1ab8597e3e6afc3ddcebc639f9c'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x16485319aa0ad7a4e68176fbaada235c92acae2e'
  reverts_with: '0x8baa579f'
  says: sent by the owner with a signature of another key, the call reaches the comparison and reverts InvalidSignature
  for:
  - evidence-2
- id: unlocked
  call: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  fn: isLocked(address)(bool)
  args:
  - '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  is: false
  says: the listed collection is not locked
  for:
  - evidence-2
- id: no-artist
  call: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  fn: getCollectionData(address)((bool,bool,uint8,uint8,address,uint64,address[]))
  args:
  - '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  is:
  - false
  - true
  - 1
  - 0
  - '0x0000000000000000000000000000000000000000'
  - 12
  - - '0xb53143688b75a6408fa11de4173d701adf0f9079'
  says: the collection is listed and has no artist recorded
  for:
  - evidence-2
- id: owner
  call: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  fn: owner()(address)
  is: '0x16485319aa0ad7a4e68176fbaada235c92acae2e'
  says: the registry's owner at the block
  for:
  - evidence-3
- id: safe
  call: '0x16485319aa0ad7a4e68176fbaada235c92acae2e'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner answers as a Safe, version 1.3.0
  for:
  - evidence-3
- id: threshold
  call: '0x16485319aa0ad7a4e68176fbaada235c92acae2e'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs two approvals
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is not in the code
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x8229e9bc30cb02c2d9af25022bc146a302c48c47'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 selector is not in the code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8229e9bc, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''cannot vouch in it'' is false as an absolute. The owner is a Safe whose approved transaction
    anyone may send, so the artist''s account can send it, run first and vouch. The card should say that the artist
    cannot send the call on its own and depends on the owner or a manager, whose transaction need not run the artist''s
    code. (the card was edited after this answer)'
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Registry of art code; PQ-21, INFORMATIONAL. An artist is recorded only with its own ECDSA signature
    in a call the owner or a manager sends. unfixed: no-vouch under the ruling of 2026-12-21 on #209: the signer
    is the one who loses, and someone else sends the checking call. Reader''s correction after the refuter: the
    artist cannot send the call on its own, but could if it were a manager or were let send the owner Safe''s approved
    transaction; the absolute wording is gone and the case is in the notes.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addArtistWithSignature (273-279) is onlyManagerOrOwner and needs ECDSA.recover to equal the artist (487-488); the node shows an unlocked, unsigned collection and the call reaching that check."
  claims: "799c238e66b4fb70d08022755dca871fa4584bc7a23845ba722276503b8ee775"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the owner or a manager sends addArtistWithSignature and earns nothing, so no-vouch stays; the artist loses the recording; checks ok on node"
  claims: "8b44b859f3d31fb316b381b7832e1fdc77840217cf8f367cc1fa07fa2b4f6526"
related: []
---

## What happens

This registry of art code records an artist for a collection when the artist's ECDSA signature recovers to the artist's address. The owner or a manager, a set party that earns nothing, sends that call, so an artist with real code cannot vouch and is not recorded.

## Evidence

- [addArtistWithSignature](https://etherscan.io/address/0x8229e9bc30cb02c2d9af25022bc146a302c48c47#code) takes calls from the owner or a manager and reverts unless the recovered signer is the named artist.
- The [registry](https://etherscan.io/address/0x8229e9bc30cb02c2d9af25022bc146a302c48c47#code) still accepts entries at the block: a listed collection is unlocked, has no artist, and a wrong signature is what stops the call.
- The [owner](https://etherscan.io/address/0x16485319aa0ad7a4e68176fbaada235c92acae2e) is a Safe multisig that needs two owners to approve.

## Reviewer notes

### Mechanism

addArtistWithSignature (lines 273-279, onlyManagerOrOwner) calls _addArtistWithSignature (476-489), which requires a listed, unlocked collection, writes the artist argument, hashes the collection address with its storage contracts under the eth_sign prefix, recovers the signer with ECDSA.recover and reverts InvalidSignature unless it equals the artist argument. Under EIP-8151 the recovery is empty for an artist with real code, so the call reverts and the entry is undone; an EIP-7702 delegation still recovers. The sender is the owner (a Safe) or a manager, not the artist; the call writes the artist and moves no funds (check record), so the sender earns nothing. Under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays; the artist's own code does not run first in that transaction unless the artist itself is let send the Safe's approved transaction. Adding a collection writes a zero artist (394, 412); setStorageContracts and setCollectionAddress reset it to zero (429, 438), so a recorded artist has to sign again after such a change. Artists already recorded stay recorded otherwise. lock (461-472) does not ask for an artist.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: ECDSA.recover goes straight to ecrecover (ECDSA.sol line 173) and neither isValidSignature selector is in the code.
- Ruled out: a direct call by the artist: the call from a recorded artist's address reverts OnlyManagerOrOwner. An artist that is a manager, or that sends the owner Safe's transaction from its own account after two owners approve it, could vouch there; that depends on the owners, not on the artist. The recorded artist 0x7c228e74d601ee9414277a674abf9b58950e87cc is itself one of the Safe's owners.
- Stays no-vouch: the owner or a manager sends addArtistWithSignature and earns nothing (checks gate, record).
- Ruled out: a path closed for good: collection 12 is unlocked and has no artist, and a call from the owner gets as far as the signature comparison.
- Ruled out: a stored signer key: the recovered address is compared with the artist named in the call, not with a stored key.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that records the artist.
- Ruled out: a fixed gas amount: the library calls the built-in ecrecover, which forwards the remaining gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the owner or a manager sends and earns nothing; stays no-vouch.

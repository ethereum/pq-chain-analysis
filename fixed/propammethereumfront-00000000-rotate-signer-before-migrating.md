---
id: propammethereumfront-00000000-rotate-signer-before-migrating
format: 2
title: Listings stop taking maker posts if a maker key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a maker key's account takes real code, and the pool's operator can name a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000000d1252f208f6072c1c186463e67f250'
  name: PropAMMEthereumFront
  project: everlong-labs
  code: verified
  code_url: https://etherscan.io/address/0x9e162f84cf69b5567aa7ff8423e624982ed7dd28#code
  proxy_of: '0x9e162f84cf69b5567aa7ff8423e624982ed7dd28'
  copies: 3
  family: 2c6d6493fc5a77e27bb4c2186abe1ec8
  upgradeable: 'yes'
  admin: '0x41d5bd3c5135981fbdb16c99d369f6ee1b2bb337'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell pool operators to name a new maker key with setMakerKey before a maker key's account takes real code.
evidence_level: source
checks:
- id: route
  source: '0x9e162f84cf69b5567aa7ff8423e624982ed7dd28'
  file: src/propamm/PropAMMFront.sol
  lines:
  - 827
  - 832
  has: '_delegate( sig == 0x26931e75 || sig == 0x18a4274a || sig == 0xed0b79dc || sig == 0x8392c9e2 || sig == 0x278b8dae
    || sig == 0xa648b513 || sig == 0x48c0ac6c || sig == 0x6d83db59 || sig == 0xfe834078 || _toLanding(sig) ? LANDING
    : ADMIN );'
  says: the front's fallback hands fillQuote, postDepth and postControls to LANDING and every other selector to
    ADMIN
  for:
  - what
- id: ecdsa
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/libraries/PropAMMKeys.sol
  line: 58
  has: (a,) = ECDSA.tryRecover(h, r, vs);
  says: the signer of a post or a quote is recovered by OpenZeppelin's ECDSA tryRecover
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: lib/openzeppelin-contracts-compat/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/libraries/PropAMMKeys.sol
  lines:
  - 78
  - 79
  has: uint256 k = makerKey(poolId, epoch); return k != 0 && sig.length == 64 && k == uint160(recover2098(h, bytes32(sig[0:32]),
    bytes32(sig[32:64])));
  says: a post counts only when the recovered address equals the listing's stored maker key of its epoch
  for:
  - evidence-1
  - justification
  - what
- id: post-depth
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/PropAMMLandingCore.sol
  lines:
  - 207
  - 209
  has: if (!PropAMMKeys.verifyPost(poolId, e, h, sig)) revert BadSignature(); if (bid) { r.depthBid0 = w0;
  says: postDepth writes a side's depth only after the maker key's signature is verified
  for:
  - what
- id: post-controls
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/PropAMMLandingCore.sol
  lines:
  - 236
  - 239
  has: if (!PropAMMKeys.verifyPost(poolId, e, h, sig)) revert BadSignature(); uint256 stored = r.controls; if (stored
    & W.M8 == 1 && (stored >> 8) & W.M8 == e & W.M8 && nonce <= stored.cNonce()) return; r.controls = ctl;
  says: postControls writes the maker's limits only after the maker key's signature is verified
  for:
  - what
- id: firm
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/PropAMMLandingRegistry.sol
  lines:
  - 752
  - 755
  has: address signer = PropAMMKeys.recover2098(h, bytes32(sig[0:32]), bytes32(sig[32:64])); if (!PropAMMKeys.isMaker(id,
    e, signer)) { return _e(BadSignature.selector); }
  says: fillQuote recovers the quote's signer and refuses it unless it is the listing's maker key
  for:
  - evidence-1
  - what
- id: not-live
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/PropAMMLandingCore.sol
  lines:
  - 298
  - 303
  has: function _pool(uint24 poolId) internal view returns (PropAMMStore.Pool storage r, uint256 s0) { if (PropAMMStore.locked())
    revert Locked(); r = PropAMMStore.state().pools[poolId]; s0 = r.p0; if (s0 == 0) revert NotLive(); }
  says: a maker post reverts NotLive for an id no listing took
  for:
  - notes
- id: firm-live
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/PropAMMLandingRegistry.sol
  lines:
  - 716
  - 721
  has: 'if (s0 & W.F_LIVE == 0) return _e(NotLive.selector) | STATE; if (s0 & W.F_DARK != 0) { return _e(s0 & W.F_FROZEN
    != 0 ? PoolFrozen.selector : PoolPaused.selector) | STATE; } uint256 g0 = $.g0; if ((g0 >> 160) & 1 != 0) return
    _e(FrontPaused.selector) | STATE;'
  says: fillQuote refuses a listing that is not live, a frozen or paused one, and every fill while the front is
    paused
  for:
  - notes
- id: pause-direct
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/PropAMMLandingCore.sol
  lines:
  - 245
  - 247
  has: function pauseMaker(uint24 poolId) external { (PropAMMStore.Pool storage r, uint256 s0) = _pool(poolId);
    if (!PropAMMKeys.isMaker(poolId, s0.sEpoch(), msg.sender)) revert BadSignature();
  says: the one act the maker key does by a direct call is pausing its listing
  for:
  - notes
- id: no-contract-key
  source: '0x604673c23582b1e4dab2eeaf79daccd02165c3ac'
  file: src/propamm/PropAMMAdmin.sol
  lines:
  - 1411
  - 1413
  has: function _writeKey(uint256 poolId, uint256 epoch, uint256 keyType, address key) internal { if (key == address(0)
    || keyType != PropAMMKeys.KEY_EOA) revert BadConfig(); PropAMMStore.state().makerKeys[PropAMMKeys.keyId(poolId,
    epoch)] = uint160(key);
  says: a maker key is written only as key type 0, an EOA; no other type is taken
  for:
  - what
- id: rotate
  source: '0x604673c23582b1e4dab2eeaf79daccd02165c3ac'
  file: src/propamm/PropAMMAdmin.sol
  lines:
  - 667
  - 673
  has: function setMakerKey(uint24 poolId, uint8 keyType, address key) external { (PropAMMStore.Pool storage r,
    uint256 s0) = _pool(poolId); _onlyCurator(address(uint160(s0))); uint256 e = s0.sEpoch() + 1; if (e > W.M32)
    revert BadConfig(); _writeKey(poolId, e, keyType, key); r.p0 = (s0 & ~(uint256(W.M32) << 200)) | (e << 200);
  says: with setMakerKey the pool's operator writes the next epoch's maker key and moves the listing to that epoch
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator
  source: '0x604673c23582b1e4dab2eeaf79daccd02165c3ac'
  file: src/propamm/PropAMMShared.sol
  lines:
  - 162
  - 164
  has: function _curator(address pool) internal view returns (address) { return IEverlongCore(IFLAMM(pool).core()).owner();
    }
  says: a pool's operator is the owner of the pool's core, read live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: first-key
  source: '0x604673c23582b1e4dab2eeaf79daccd02165c3ac'
  file: src/propamm/PropAMMAdmin.sol
  line: 1234
  has: _writeKey(listingId, 1, init.makerKeyType, init.makerKey);
  says: a listing's first maker key is written when the listing is reserved
  for:
  - what
- id: init-ids
  source: '0x604673c23582b1e4dab2eeaf79daccd02165c3ac'
  file: src/propamm/PropAMMAdmin.sol
  lines:
  - 186
  - 189
  has: if ($.ids >> 255 != 0 || owner_ == address(0) || safe_ == address(0) || guardian_ == address(0)) { revert
    BadConfig(); } $.ids = (1 << 255) | 1 | (uint256(1) << 32);
  says: initialize runs once and sets the next pair id and the next listing id to 1
  for:
  - evidence-3
  - what
- id: next-listing
  source: '0x604673c23582b1e4dab2eeaf79daccd02165c3ac'
  file: src/propamm/PropAMMAdmin.sol
  lines:
  - 1260
  - 1265
  has: function _nextListing(PropAMMStore.Layout storage $) internal returns (uint24 id) { uint256 ids = $.ids;
    id = uint24(ids >> 32); if (id == W.M24) revert BadConfig(); $.ids = ids + (uint256(1) << 32); }
  says: each reserved listing takes the next listing id and raises the counter in ids bits 32-55
  for:
  - evidence-3
  - what
- id: launcher-only
  source: '0x604673c23582b1e4dab2eeaf79daccd02165c3ac'
  file: src/propamm/PropAMMAdmin.sol
  lines:
  - 1019
  - 1020
  has: function reservePool(address pool, uint32 pairId, PoolInit calldata init) external returns (uint24 poolId)
    { PropAMMStore.Layout storage $ = _launcher();
  says: only the launcher reserves a pool's first listing
  for:
  - what
- id: launcher-set
  source: '0x604673c23582b1e4dab2eeaf79daccd02165c3ac'
  file: src/propamm/PropAMMAdmin.sol
  lines:
  - 218
  - 220
  has: function _launcherOk(address launcher_, bytes32 codehash) internal view returns (bool) { return codehash
    != bytes32(0) && launcher_.codehash == codehash && launcher_.code.length > 23 && ILauncherPin(launcher_).AUTHORITY_CODEHASH()
    == AUTHORITY_CODEHASH;
  says: initialize takes as launcher only an account with more than 23 bytes of code
  for:
  - notes
- id: open-desks
  source: '0x604673c23582b1e4dab2eeaf79daccd02165c3ac'
  file: src/propamm/PropAMMAdmin.sol
  lines:
  - 229
  - 231
  has: function openDesks() external { PropAMMStore.Layout storage $ = _safe(); $.g0 |= uint256(1) << 163;
  says: the protocol owner lets desks open, once, by setting g0 bit 163
  for:
  - notes
- id: desks-gate
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/PropAMMLandingRegistry.sol
  line: 101
  has: if (($.g0 >> 163) & 1 == 0) revert NotDue();
  says: openDesk refuses until g0 bit 163 is set
  for:
  - notes
- id: upgrade
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/PropAMMLandingCore.sol
  line: 132
  has: if (msg.sender != $.owner || ($.ids >> 254) & 1 != 0) revert Unauthorized();
  says: upgradeToAndCall is the owner's alone and is refused for good once ids bit 254 is set
  for:
  - upgradeable
- id: layout
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/libraries/PropAMMStore.sol
  line: 40
  has: bytes32 internal constant BASE = 0xca023b73b2185d1ba92ba3c09f7870c56c9bdadd91407b68ebb408947da60b00;
  says: the front's storage starts at this slot; launcher is word 3, g0 word 4, ids word 11, makerKeys word 21
  for:
  - evidence-3
- id: ids-word
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/libraries/PropAMMStore.sol
  lines:
  - 137
  - 140
  has: '// 11: next pair id (0-31) | next pool id (32-55; it stops at 2^24 - 1, short of bit 56) | the last desk
    id // given (56-87) | the last source id given (88-119, `registerSource`) | code frozen for good (254) | //
    initialized (255) uint256 ids;'
  says: ids holds the next pair id, next listing id (bits 32-55), last desk id (56-87), last source id, frozen (254),
    initialized (255)
  for:
  - evidence-3
- id: stop-direct
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/PropAMMLandingRegistry.sol
  line: 148
  has: if (w0 == 0 || (msg.sender != address(uint160(w0)) && msg.sender != r.stopKey)) revert Unauthorized();
  says: a desk's stop key acts by a direct call; deskStop compares the caller, it recovers no signature
  for:
  - notes
- id: word-cell
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/PropAMMLandingRegistry.sol
  lines:
  - 205
  - 209
  has: function setWordKey(uint32 desk, address key) external { PropAMMStore.Desk storage r = _unlocked().desks[desk];
    _coldKey(r); _cellOp(_deskCell(desk), 6, uint160(key)); r.wordKey = key;
  says: setWordKey hands the desk's word key to the desk's cell, a separate contract, and mirrors it in storage
  for:
  - notes
- id: source-gas
  source: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  file: src/propamm/PropAMMShared.sol
  line: 67
  has: let success := staticcall(SOURCE_GAS, target, m, size, m, want)
  says: a price source's check is called under a fixed 250,000 gas
  for:
  - notes
- id: team
  source: '0x9e162f84cf69b5567aa7ff8423e624982ed7dd28'
  file: src/propamm/PropAMMEthereumFront.sol
  line: 2
  has: Copyright (c) 2025-2026 Everlong Labs Limited
  says: the verified source names Everlong Labs Limited as its copyright holder
  for:
  - project
- id: landing
  call: '0x0000000000d1252f208f6072c1c186463e67f250'
  fn: LANDING()(address)
  is: '0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549'
  says: the landing part the front delegates its signed entries to
  for:
  - evidence-1
  - what
- id: admin-part
  call: '0x0000000000d1252f208f6072c1c186463e67f250'
  fn: ADMIN()(address)
  is: '0x604673c23582b1e4dab2eeaf79daccd02165c3ac'
  says: the admin module the front delegates setMakerKey to
  for:
  - action
  - evidence-2
  - what
- id: ids
  storage: '0x0000000000d1252f208f6072c1c186463e67f250'
  slot: '0xca023b73b2185d1ba92ba3c09f7870c56c9bdadd91407b68ebb408947da60b0b'
  is: '0x8000000000000000000000000000000000000000030000000000000100000004'
  says: the front is initialized, not frozen, its next listing id is still 1 and no desk exists, so no listing was
    reserved
  for:
  - evidence-3
  - upgradeable
  - what
- id: key1
  storage: '0x0000000000d1252f208f6072c1c186463e67f250'
  slot: '0xbbac4c0efab7e36cb9a56b3cfe77e6a3878441c779f259e5a8c2a44065cd19c5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no maker key is stored for listing 1 at its first epoch
  for:
  - what
- id: g0
  storage: '0x0000000000d1252f208f6072c1c186463e67f250'
  slot: '0xca023b73b2185d1ba92ba3c09f7870c56c9bdadd91407b68ebb408947da60b04'
  is: '0x000000000000000000000000da7afeed021eafc1c1af9c362de477dad0396b81'
  says: a registry is set, fills are not paused (bit 160 clear) and desks may not open yet (bit 163 clear)
  for:
  - notes
- id: launcher
  storage: '0x0000000000d1252f208f6072c1c186463e67f250'
  slot: '0xca023b73b2185d1ba92ba3c09f7870c56c9bdadd91407b68ebb408947da60b03'
  is: '0x000000000000000000000000661d4e5fbfef7044d97a52b76086ecf2a4657604'
  says: the launcher, the one caller that reserves listings and so writes a listing's first maker key
  for:
  - what
- id: owner
  call: '0x0000000000d1252f208f6072c1c186463e67f250'
  fn: owner()(address)
  is: '0x41d5bd3c5135981fbdb16c99d369f6ee1b2bb337'
  says: the front's owner, the one account that can upgrade it
  for:
  - admin
  - upgradeable
- id: instant-owner
  call: '0x0000000000d1252f208f6072c1c186463e67f250'
  fn: instantOwner()(address)
  is: '0xeb765f3184f705f5292679f42beedbbe5d272c49'
  says: the protocol owner, who lets desks open and lifts a pause of every fill
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A pool whose maker posts and firm quotes count only on an ECDSA signature from the stored maker
    key, which the pool operator replaces with setMakerKey. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration
    notice. At the block no listing exists yet, so no maker key is stored; the launcher stores the first. Fix: name
    a new maker key before a key''s account takes real code. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: maker posts and quotes need the stored maker key's ECDSA signature (ecdsa, recover); operator-only setMakerKey (rotate); no listing yet (first-)"
  claims: "3b5994ff8f2ae1550fae00e704aad7f3946c79b94dbc952271817b04c0b0c0fb"
related: []
---

## What happens

The front takes a listing's depth, limits and firm quotes only when its maker key signs. A key whose account takes real code stops counting until the operator replaces it; an EIP-7702 delegation still works. No listing or key exists yet; the launcher stores the first key with the first listing.

## Evidence

- The [landing code](https://etherscan.io/address/0x5eee015d2bc6c70a8fb472b7f982b1dfd37ce549#code) recovers the signer of each post and quote with ECDSA and compares it with the listing's stored maker key.
- `setMakerKey` in the [admin code](https://etherscan.io/address/0x604673c23582b1e4dab2eeaf79daccd02165c3ac#code) lets the pool's operator install a new maker key and moves the listing to it at once.
- The [front](https://etherscan.io/address/0x0000000000d1252f208f6072c1c186463e67f250)'s listing counter still reads 1, its starting value: no listing has been reserved.

## Reviewer notes

### Mechanism

The proxy runs PropAMMEthereumFront, whose fallback (PropAMMFront.sol, lines 823-833) delegates postDepth, postControls and fillQuote to LANDING (PropAMMLandingEthereum) and setMakerKey, with every other selector, to ADMIN. postDepth and postControls (PropAMMLandingCore.sol, lines 195-241) hash an EIP-712 struct and call verifyPost (PropAMMKeys.sol, lines 77-80): the 64-byte signature, recovered by OpenZeppelin's tryRecover, must equal makerKeys[listing << 32 | epoch], else BadSignature. fillQuote (PropAMMLandingRegistry.sol, lines 735-756) recovers the same way and requires isMaker. No branch asks a signer with code, and _writeKey takes key type 0 alone. The first key is written when the launcher reserves the listing (PropAMMAdmin.sol, line 1234); setMakerKey (lines 667-674, the owner of the pool's core), bindListing and acceptListing write the next epoch's key and move the listing to it at once. Guards: a post needs a reserved listing that is not frozen; fillQuote needs a live listing, not frozen or paused, the front not paused (g0 bit 160), a bound desk, that desk's ticket and the pool's own bounds. At the block the path is dormant: ids shows the front initialized, not frozen, next listing id 1 and no desk, and listing 1 has no key. The launcher (0x661d…7604) reopens it by reserving a listing. g0: fills not paused; desks closed until the instant owner (0xeb76…2c49) calls openDesks. The owner (0x41d5…b337) can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a path for a signer with code: none; recovery is ECDSA alone and a key is stored only as type 0 (PropAMMAdmin.sol, line 1412).
- Ruled out: a direct call by the maker key for the same acts: only pauseMaker compares the caller (PropAMMLandingCore.sol, line 247); depth and controls have no other writer in the three parts.
- Ruled out: the old note's setStopKey and setWordKey: the stop key acts by direct call (deskStop, line 148); the word key is handed to the desk's cell (line 208), a separate contract per desk that checks word and push signatures itself. A cell in use is its own row.
- Ruled out: a signature others relied on before its check: a quote is checked in the fill that uses it, and a post does nothing until it lands.
- Ruled out: not judged here: each price source's check runs under a fixed 250,000 gas (PropAMMShared.sol, line 67); whether a registered source recovers a signature inside that budget was not read.
- Ruled out: other addresses of this code: the dossier counts 3 and lists none; this card is this proxy alone. No recovery or replay of it is on record.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for #6132. Holds.

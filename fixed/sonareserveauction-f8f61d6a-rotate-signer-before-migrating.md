---
id: sonareserveauction-f8f61d6a-rotate-signer-before-migrating
format: 2
title: Sona auction listings stop if its authorizor's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the authorizor's account takes real code; an admin can replace that key first with setConfig.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8f61d6af83098a490f503aad96f0095f816ded8'
  name: SonaReserveAuction
  code: verified
  code_url: https://etherscan.io/address/0xe60bbc49bdf11e50ad659a4e1625a89bc00ad73b#code
  proxy_of: '0xe60bbc49bdf11e50ad659a4e1625a89bc00ad73b'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 741
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the authorizor with setConfig before moving the authorizor's account to real code.
evidence_level: source
checks:
- id: gate
  source: '0xe60bbc49bdf11e50ad659a4e1625a89bc00ad73b'
  file: contracts/SonaReserveAuction.sol
  lines:
  - 89
  - 96
  has: if (!_verify(_metadatas, _signature.v, _signature.r, _signature.s))
  says: bundlesAuthorized reverts unless the signature verifies
  for:
  - evidence-1
  - what
- id: listing
  source: '0xe60bbc49bdf11e50ad659a4e1625a89bc00ad73b'
  file: contracts/SonaReserveAuction.sol
  lines:
  - 159
  - 165
  has: ) external bundlesAuthorized(_metadatas, _signature) {
  says: createReserveAuction, which lists a track, carries the signature check
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe60bbc49bdf11e50ad659a4e1625a89bc00ad73b'
  file: contracts/SonaTokenAuthorizor.sol
  line: 56
  has: return _recoverAddress(_metadatas, v, r, s) == _authorizor;
  says: a signature counts only if ecrecover returns the stored authorizor
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xf8f61d6af83098a490f503aad96f0095f816ded8'
  slot: '0x12e'
  is: '0x0000000000000000000000008d56e2a775542224a02d861539326012075bf56f'
  says: the proxy's stored authorizor is 0x8d56e2a7
  for:
  - action
  - what
- id: signer-nocode
  code: '0x8d56e2a775542224a02d861539326012075bf56f'
  is: empty
  says: the authorizor account has no code at the block
  for:
  - notes
- id: setconfig
  source: '0xe60bbc49bdf11e50ad659a4e1625a89bc00ad73b'
  file: contracts/SonaReserveAuction.sol
  lines:
  - 436
  - 443
  has: ) public onlySonaAdmin {
  says: setConfig, open to admins, rewrites the configuration including the authorizor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0xe60bbc49bdf11e50ad659a4e1625a89bc00ad73b'
  file: contracts/SonaReserveAuction.sol
  lines:
  - 645
  - 646
  has: _authorizor = authorizor_;
  says: the configuration step stores the new authorizor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-a
  call: '0xf8f61d6af83098a490f503aad96f0095f816ded8'
  fn: isSonaAdmin(address)(bool)
  args:
  - '0xa0c9263e81b6798e0b18c8cfbe1eac361b0846ea'
  is: 'true'
  says: 0xa0c9263e holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-b
  call: '0xf8f61d6af83098a490f503aad96f0095f816ded8'
  fn: isSonaAdmin(address)(bool)
  args:
  - '0x7b7e922ca62e565dd696983b7ceba1d44c6d91dc'
  is: 'true'
  says: 0x7b7e922c holds the admin role
  for:
  - evidence-2
- id: admin-c
  call: '0xf8f61d6af83098a490f503aad96f0095f816ded8'
  fn: isSonaAdmin(address)(bool)
  args:
  - '0x6e2294f4e9273dd7bf8c732170bb8fcd966d3cf1'
  is: 'true'
  says: 0x6e2294f4 holds the admin role
  for:
  - evidence-2
- id: admin-a-nocode
  code: '0xa0c9263e81b6798e0b18c8cfbe1eac361b0846ea'
  is: empty
  says: the admin that has sent transactions has no code
  for:
  - evidence-2
- id: admin-b-nocode
  code: '0x7b7e922ca62e565dd696983b7ceba1d44c6d91dc'
  is: empty
  says: the second admin has no code
  for:
  - notes
- id: admin-c-nocode
  code: '0x6e2294f4e9273dd7bf8c732170bb8fcd966d3cf1'
  is: empty
  says: the third admin has no code
  for:
  - notes
- id: bid-payable
  source: '0xe60bbc49bdf11e50ad659a4e1625a89bc00ad73b'
  file: contracts/SonaReserveAuction.sol
  line: 310
  has: function createBid(uint256 _tokenId, uint256 _bidAmount) external payable {
  says: bidders pay ETH into the contract with createBid, a direct call without a signature
  for:
  - what
  - whose
- id: settle
  source: '0xe60bbc49bdf11e50ad659a4e1625a89bc00ad73b'
  file: contracts/SonaReserveAuction.sol
  lines:
  - 206
  - 208
  has: function settleReserveAuction(uint256 _tokenId) external {
  says: anyone settles an ended auction without a signature
  for:
  - what
- id: escrow-bid
  storage: '0xf8f61d6af83098a490f503aad96f0095f816ded8'
  slot: '0x234f4c3d81d120dffb3967d978b3687d596645a29bdf184473827bcc0476e0d8'
  is: '0x00000000000000000000000000000000000000000000000000254db1c2244000'
  says: an unsettled auction holds a 0.0105 ETH bid
  for:
  - whose
- id: escrow-bidder
  storage: '0xf8f61d6af83098a490f503aad96f0095f816ded8'
  slot: '0x234f4c3d81d120dffb3967d978b3687d596645a29bdf184473827bcc0476e0da'
  is: '0x000000000000000000000000eb54d707252ee9e26e6a4073680bf71154ce7ab5'
  says: that bid belongs to a user, 0xeb54d707
  for:
  - whose
- id: latest-listing
  tx: '0x8a7cfbf23b1cbf3203b5daba1b3ba0bed61bdd0c4f0ac498fe4768af5aba75ae'
  to: '0xf8f61d6af83098a490f503aad96f0095f816ded8'
  ok: true
  says: a createReserveAuction call to this proxy succeeded on 2024-04-05
  for:
  - evidence-3
- id: proxy
  storage: '0xf8f61d6af83098a490f503aad96f0095f816ded8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e60bbc49bdf11e50ad659a4e1625a89bc00ad73b'
  says: the proxy runs SonaReserveAuction at 0xe60bbc49
  for:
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
- who: r-f8f61d6a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SonaReserveAuction: createReserveAuction (listing a track) needs an ECDSA recovery equal to the
    stored authorizor key (no ERC-1271); if that account takes real code, listings stop until one of three live
    admins without code rotates it with setConfig. Bids, settlement and payouts use no signature. A migration notice
    (PQ-17), re-rated from the old LOW to INFORMATIONAL. The refuter agreed.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createReserveAuction (SonaReserveAuction.sol:165) alone lists tracks via ecrecover == stored _authorizor (SonaTokenAuthorizor.sol:56,69); no 1271 path; setConfig is admin-only; node checks pass."
  claims: "8cf7f5c4ea7ed75c4a6148d19b9b1f080863e0428ce3f610f66a0212c4745e9a"
related: []
---

## What happens

This auction lists a new track only with an ECDSA signature that recovers one stored authorizor key. If that account takes real code, no track can be listed until an admin sets a new key; an EIP-7702 delegation keeps working. Bids and settlement need no signature.

## Evidence

- [createReserveAuction](https://etherscan.io/address/0xe60bbc49bdf11e50ad659a4e1625a89bc00ad73b#code) requires a signature that recovers the stored authorizor.
- [setConfig](https://etherscan.io/address/0xe60bbc49bdf11e50ad659a4e1625a89bc00ad73b#code) lets an admin replace the authorizor; three accounts without code hold the admin role.
- [Its latest known listing](https://etherscan.io/tx/0x8a7cfbf23b1cbf3203b5daba1b3ba0bed61bdd0c4f0ac498fe4768af5aba75ae) was in April 2024.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy running SonaReserveAuction (0xe60bbc49). createReserveAuction carries the bundlesAuthorized modifier (SonaReserveAuction.sol 89-96, 165), which calls _verify (SonaTokenAuthorizor.sol 56): ecrecover over the EIP-712 digest of the track bundles must equal _authorizor (slot 0x12e = 0x8d56e2a7..., an account without code that has sent no transaction). _authorizor is written only in _setConfig (line 646), reached from initialize (already run, slot 0 = 1) and setConfig (onlySonaAdmin, 436-443). ADMIN_ROLE administers itself and is held by 0xa0c9263e, 0x7b7e922c and 0x6e2294f4, all accounts without code; the deployer renounced it. The same role authorizes UUPS upgrades. createBid, settleReserveAuction, cancel and price or payout updates use no signature (the seller encoded in the token id or an admin calls them directly). ETH enters only through createBid and is held as bids until settlement.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an authorizor with code: _verify compares the ecrecover result only (SonaTokenAuthorizor.sol 56, 69).
- Ruled out: a direct call that lists a track without the signature: createReserveAuction is the only function that creates an auction (_createReserveAuction is internal, called only from it).
- Ruled out: an ETH exit that fails for a payee with code: _sendCurrencyToParticipant tries a 2,300-gas send and falls back to wrapping the ETH and transferring WETH (lines 594-597), so refunds and proceeds still go out.
- Ruled out: a key that is already unusable: the authorizor account has no code at the block, and the admins who can replace it are accounts without code.
- Ruled out: something that fails with nobody migrating: there is no fixed gas for the recovery (a plain ecrecover forwards all gas).
- Ruled out: other copies: the dossier lists none; the implementation 0xe60bbc49 is a separate row, not used on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

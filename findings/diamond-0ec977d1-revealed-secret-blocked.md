---
id: diamond-0ec977d1-revealed-secret-blocked
format: 2
title: An archaeologist's published key can be blocked, and its bond slashed
status: confirmed
severity: HIGH
justification: An archaeologist who publishes on time can lose its bond to the embalmer; the owner can replace the facet.
category: voided-by-migration
pattern: PQ-35
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  name: "Diamond"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xae9b102741a1b60c221e39cd9526ab38c9865ab3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the key check in publishPrivateKey with one that does not use ecrecover, by a facet upgrade, before EIP-8151 activates.
evidence_level: source
checks:
- id: facet-publish
  call: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  fn: facetAddress(bytes4)(address)
  args:
  - "0xa4110dbe"
  is: "0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a"
  says: publishPrivateKey runs in the ArchaeologistFacet at 0x91d01c8c
  for: [what, evidence-1]
- id: publish-checks-key
  source: "0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a"
  file: contracts/facets/ArchaeologistFacet.sol
  lines: [280, 288]
  has: "if (!LibPrivateKeys.isPublicKeyOfPrivateKey(privateKey, cursedArchaeologist.publicKey)) {"
  says: a published private key is accepted only if it matches the archaeologist's stored public key
  for: [what, evidence-1]
- id: key-via-ecrecover
  source: "0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a"
  file: contracts/libraries/LibPrivateKeys.sol
  lines: [39, 52]
  has: "bytes32(mulmod(uint256(privKey), gx, m))"
  says: the match is computed with ecrecover as key times G, compared with the public key's address
  for: [what, evidence-1, justification]
- id: publish-window
  source: "0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a"
  file: contracts/facets/ArchaeologistFacet.sol
  lines: [252, 260]
  has: "revert TooLateForPublish(block.timestamp, sarcophagus.resurrectionTime + s.gracePeriod);"
  says: the key can be published only between the resurrection time and the end of the grace period
  for: [what]
- id: publish-frees-bond
  source: "0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a"
  file: contracts/facets/ArchaeologistFacet.sol
  lines: [290, 294]
  has: "LibBonds.freeArchaeologist(sarcoId, msg.sender);"
  says: publishing frees the archaeologist's locked bond and pays its digging fees
  for: [what]
- id: facet-clean
  call: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  fn: facetAddress(bytes4)(address)
  args:
  - "0x97b03b53"
  is: "0x0bbd247cfd96379295d612932284e29f9e85ae6b"
  says: clean runs in the ThirdPartyFacet at 0x0bbd247c
  for: [evidence-2, notes]
- id: clean-slashes
  source: "0x0bbd247cfd96379295d612932284e29f9e85ae6b"
  file: contracts/facets/ThirdPartyFacet.sol
  lines: [139, 153]
  has: "s.archaeologistProfiles[sarcophagus.cursedArchaeologistAddresses[i]].cursedBond -= cursedBondDue;"
  says: after the grace period, clean slashes every archaeologist that has not published its key
  for: [what, evidence-2, justification]
- id: clean-pays-embalmer
  source: "0x0bbd247cfd96379295d612932284e29f9e85ae6b"
  file: contracts/facets/ThirdPartyFacet.sol
  lines: [159, 165]
  has: "s.sarcoToken.transfer(sarcophagus.embalmerAddress, totalDiggingFeesAndLockedBonds);"
  says: called by the embalmer, clean pays it the slashed bonds and the digging fees
  for: [what, evidence-2, justification]
- id: bond-locked
  call: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  fn: getCursedBond(address)(uint256)
  args:
  - "0xd8b14ace20b07e3320b780d8a90681e49aa36614"
  is: "308284061716219723167"
  says: one archaeologist still has about 308 SARCO locked in sarcophagi at the block
  for: [whose, notes]
- id: sarco-held
  call: "0x7697b462a7c4ff5f8b55bdbc2f4076c2af9cf51a"
  fn: balanceOf(address)(uint256)
  args:
  - "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  is: "34804969512580037311752"
  says: the diamond holds about 34,805 SARCO, archaeologists' bonds and embalmers' fees
  for: [whose, notes]
- id: real-publish
  tx: "0x74d2279d67100f6b981f5d2dacfb7ce97a4fe7eb041db381223c318a95d3136e"
  to: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  ok: true
  says: an archaeologist published its key through this path on 2024-08-06
  for: [notes]
- id: cut-facet
  call: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  fn: facetAddress(bytes4)(address)
  args:
  - "0x1f931c1c"
  is: "0x429dbde7913c0ed51e4b21163760b92ee66ff5f5"
  says: the diamond routes diamondCut to a facet, so its owner can replace the publish facet
  for: [upgradeable, action, justification]
- id: owner-live
  nonce: "0xae9b102741a1b60c221e39cd9526ab38c9865ab3"
  min: 1
  says: the owner is an account that has sent transactions
  for: [action, justification]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims settled: the publish check is ecrecover (LibPrivateKeys 39-52), clean slashes and pays the embalmer (139-165), a bond stays locked, and the owner can cut the facet"
  claims: "f018a21a09bfdcbad38e3969f1c8d3ff362d331c0058efe2ef176e1c7a381de4"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The secret is checked as a key through ecrecover against a committed address (the generator and key checks); whoever gives that address code first gains from the failed reveal and will not vouch, and the empty answer comes from code, not gas. The rating is unchanged."
  claims: "ba1930e603c32e8c7ae98fbb4530aeda558127851eee9303a0dcc94e964b9a4a"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "3ea33ceab220c41f8ad5b8f289d324fc75d8331fa7c6e67e7a19d6509155b2f9"
related: []
---

## What happens

Archaeologists publish a private key here after the resurrection time, checked with ecrecover. Whoever sees it first can give its address code: the publish fails, and the embalmer later takes the bond. No amendment helps: who gave it code gains, and code, not gas, empties the answer.

## Evidence

- [The verified source](https://etherscan.io/address/0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a#code) checks a published
  key as `ecrecover(0, v, gx, key·gx)` against the address of the archaeologist's stored public key.
- [clean](https://etherscan.io/address/0x0bbd247cfd96379295d612932284e29f9e85ae6b#code) slashes every archaeologist
  that did not publish and pays the slashed bond and the fees to the embalmer.

## Reviewer notes

### Mechanism

`publishPrivateKey` (ArchaeologistFacet) accepts a key only between the resurrection time and the end of the grace
period, and only if `LibPrivateKeys.isPublicKeyOfPrivateKey` holds: `ecrecover(0, 27 or 28, gx, key·gx mod n)`, the
address of key·G, must equal the address of the stored public key. The published key is the private key of that
address. Under EIP-7851 whoever holds it gives the address `0xef0101||delegate` (one EIP-7702 authorization signed with
the key, one call that runs `SETSELFDELEGATE`); from then on EIP-8151's `ecrecover` returns nothing for it and the
publish reverts `ArchaeologistPublishedIncorrectPrivateKey` for good. The key is in the publish transaction, so
whoever sees it before it lands (the embalmer, a builder, anyone reading the mempool) can put that transaction
first. The key is public anyway, so the sarcophagus still opens off chain; on chain the archaeologist never counts as
having published, and `clean` (embalmer within its window, then the owner) slashes its locked bond and pays bond and
digging fees to the embalmer, who is the one that gains.

Rated HIGH (R4, the owner, 2026-12-25): the archaeologist loses its bond without the update.

### Checks

- Block 26,588,000: `facetAddress` gives the ArchaeologistFacet for `publishPrivateKey`, the ThirdPartyFacet for
  `clean`, and a cut facet for `diamondCut`; `owner()` is an account with 81 transactions; six archaeologists have
  locked (cursed) bonds of about 224 to 430 SARCO each.
- Activity: no transaction to the diamond in the 90 days to the block; the last on 2024-09-15 (Blockscout); 39 key
  publications in all, the last on 2024-08-06. SARCO is not one of the priced tokens, so `value.usd` is 0.
- Not replayed: the engine runs the fork of the study's block, and the publications are from 2024.

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged and checked (task #282).
- 2026-12-09: confirmed for #669 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)). Which
- 2026-12-18: rewritten for the amended EIP-8151.
  sarcophagi still wait is not needed for the rating, which rests on the live owner's facet upgrade; the locked
  bonds show the exposure exists. The accuse question is a separate issue of the same contract (a leaked key's
  recovered signature), left for its own entry; not part of this card's check.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the archaeologist loses its bond without the update.


---
id: diamond-0ec977d1-accuse-proof-voided
format: 2
title: An archaeologist can void an accusation of a leaked key by giving it code
status: confirmed
severity: HIGH
justification: A leaked key's address with code voids the accusation; the owner can replace the facet.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-20
block: 26670874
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
action: Replace the accusation check in LibUtils with one that does not use ecrecover, by a facet upgrade, before a leaked key takes code.
evidence_level: source
checks:
- id: facet-accuse
  call: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  fn: facetAddress(bytes4)(address)
  args:
  - "0xebad22f8"
  is: "0x0bbd247cfd96379295d612932284e29f9e85ae6b"
  says: accuse runs in the ThirdPartyFacet at 0x0bbd247c
  for: [what, evidence-1]
- id: accuse-checks-signatures
  source: "0x0bbd247cfd96379295d612932284e29f9e85ae6b"
  file: contracts/facets/ThirdPartyFacet.sol
  lines: [186, 235]
  has: "LibUtils.verifyAccusalSignature("
  says: accuse verifies a signature from each leaked key and reverts InvalidAccusalSignature when one fails
  for: [what, evidence-1]
- id: key-holder-looks-up
  source: "0x0bbd247cfd96379295d612932284e29f9e85ae6b"
  file: contracts/facets/ThirdPartyFacet.sol
  lines: [243, 245]
  has: "s.publicKeyToArchaeologistAddress[publicKeys[i]]"
  says: the accusation names the archaeologist by the leaked key's own public key
  for: [what]
- id: signature-via-ecrecover
  source: "0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a"
  file: contracts/libraries/LibUtils.sol
  lines: [84, 91]
  has: "address signingAddress = ecrecover(messageHash, signature.v, signature.r, signature.s)"
  says: the accusation signature is verified with ecrecover
  for: [what, evidence-2, justification]
- id: signature-vs-key-address
  source: "0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a"
  file: contracts/libraries/LibUtils.sol
  lines: [93, 100]
  has: "signingAddress == publicKeyAddress"
  says: a signature verifies only when the address it recovers is the address of the leaked key
  for: [what, evidence-2, justification]
- id: accusation-slashes
  source: "0x0bbd247cfd96379295d612932284e29f9e85ae6b"
  file: contracts/facets/ThirdPartyFacet.sol
  lines: [261, 263]
  has: "accusedArchaeologist.isAccused = true"
  says: a verifying accusation marks the archaeologist accused
  for: [what]
- id: bond-slashed
  source: "0x0bbd247cfd96379295d612932284e29f9e85ae6b"
  file: contracts/facets/ThirdPartyFacet.sol
  lines: [276, 278]
  has: "cursedBond -= cursedBondDue"
  says: the accused archaeologist's locked bond is reduced by the cursed bond due
  for: [what]
- id: accuser-loses
  source: "0x0bbd247cfd96379295d612932284e29f9e85ae6b"
  file: contracts/facets/ThirdPartyFacet.sol
  lines: [343, 350]
  has: "transfer(paymentAddress, halfTotalCursedBond)"
  says: the slashed bond is paid half to the embalmer and half to the payment address the accuser supplies
  for: [what]
- id: clean-late-path
  source: "0x0bbd247cfd96379295d612932284e29f9e85ae6b"
  file: contracts/facets/ThirdPartyFacet.sol
  lines: [139, 141]
  has: "!cursedArchaeologist.isAccused && cursedArchaeologist.privateKey == 0"
  says: clean punishes only archaeologists that were never accused and never published, so it does not reach a holder that publishes on time
  for: [notes]
- id: rewrap-returns
  source: "0xcfcdeb381a5e66bcd0c9c7b6dc516495c6a1da9f"
  file: contracts/facets/EmbalmerFacet.sol
  lines: [413, 426]
  has: ".freeBond += cursedBondDecrease;"
  says: a rewrap only moves a non-accused archaeologist's bond back to free, never to another holder
  for: [notes]
- id: bury-frees
  source: "0xcfcdeb381a5e66bcd0c9c7b6dc516495c6a1da9f"
  file: contracts/facets/EmbalmerFacet.sol
  lines: [511, 513]
  has: "LibBonds.freeArchaeologist(sarcoId, archaeologistAddresses[i]);"
  says: burying returns the locked bond of every archaeologist that was not accused
  for: [notes]
- id: publish-frees
  source: "0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a"
  file: contracts/facets/ArchaeologistFacet.sol
  lines: [290, 294]
  has: "LibBonds.freeArchaeologist(sarcoId, msg.sender);"
  says: publishing on time frees the holder's own bond
  for: [notes]
- id: cut-facet
  call: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  fn: facetAddress(bytes4)(address)
  args:
  - "0x1f931c1c"
  is: "0x429dbde7913c0ed51e4b21163760b92ee66ff5f5"
  says: the diamond routes diamondCut to a facet, so its owner can replace the accusation facet
  for: [upgradeable, action, justification]
- id: owner
  call: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  fn: owner()(address)
  is: "0xae9b102741a1b60c221e39cd9526ab38c9865ab3"
  says: the diamond's owner is the account that can cut facets
  for: [admin, action, justification]
- id: owner-eoa
  code: "0xae9b102741a1b60c221e39cd9526ab38c9865ab3"
  is: empty
  says: the owner has no code, so it can send the upgrade itself
  for: [action, justification]
- id: owner-live
  nonce: "0xae9b102741a1b60c221e39cd9526ab38c9865ab3"
  is: 81
  says: the owner has sent 81 transactions
  for: [action, justification]
- id: sarco-held
  call: "0x7697b462a7c4ff5f8b55bdbc2f4076c2af9cf51a"
  fn: balanceOf(address)(uint256)
  args:
  - "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  is: "34804969512580037311752"
  says: the diamond holds about 34,805 SARCO, archaeologists' bonds and embalmers' fees
  for: [whose, notes]
- id: bond-locked
  call: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  fn: getCursedBond(address)(uint256)
  args:
  - "0xd8b14ace20b07e3320b780d8a90681e49aa36614"
  is: "308284061716219723167"
  says: one archaeologist still has about 308 SARCO locked in sarcophagi at the block
  for: [whose, notes]
- id: bond-withdraw
  source: "0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a"
  file: contracts/facets/ArchaeologistFacet.sol
  lines: [202, 210]
  has: "s.archaeologistProfiles[msg.sender].freeBond -= amount;"
  says: an archaeologist withdraws its own free bond, so the SARCO held is users' money
  for: [whose]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for: [what]
sources:
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2935b-d001-7094-9f38-a9088458f67e, Amazon Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accuse recovers the leaked key with ecrecover and slashes its bond; an ECDSA-disabled delegation makes recovery return empty, and the live owner can replace the facet, so PQ-15 LOW holds. PQ-35 and PQ-36 are different issues."
  claims: "a9b4caeb2908e01f196182dceabd7f23d0f3b5a58729b1d9615b0fec16adcd55"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "535826f6c9ffb777b45872e4d25c35c91700284a2864f6e889b3b6a856b3b0c3"
related: [diamond-0ec977d1-revealed-secret-blocked, diamond-0ec977d1-key-reward]
---

## What happens

Whoever holds a leaked key can accuse its archaeologist and take half the bond with its signature. Once the key's address has real code, ecrecover returns nothing for it, so the accusation reverts and the bond stays. The owner can replace the facet.

## Evidence

- [The verified source](https://etherscan.io/address/0x0bbd247cfd96379295d612932284e29f9e85ae6b#code) makes `accuse`
  verify a signature from each leaked key and revert `InvalidAccusalSignature` when one fails.
- [LibUtils](https://etherscan.io/address/0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a#code) verifies each signature with
  `ecrecover` and accepts it only when the address it recovers is the address of the leaked key.

## Reviewer notes

### Mechanism

`accuse` (ThirdPartyFacet) takes the sarcophagus id, the leaked keys' public keys and their signatures. For each it
looks the archaeologist up by the public key itself (`s.publicKeyToArchaeologistAddress[publicKeys[i]]`, line 244) and
reverts `InvalidAccusalSignature` unless `LibUtils.verifyAccusalSignature` holds: `ecrecover` over the signed message
must return the address of the leaked key (LibUtils 91-100). A successful accusation marks the archaeologist accused
(262), slashes its cursed bond (277), and pays half to the embalmer and half to the payment address the caller
supplies (343-349). Under EIP-7851 whoever holds the leaked key can give its address real code (an ECDSA-disabled
delegation); from then on EIP-8151's `ecrecover` returns nothing for that address, so the accusation reverts and the
bond stays with the archaeologist.
Nothing else takes the bond of a holder that publishes on time: `clean`, which needs no signature, punishes only
archaeologists that were never accused and never published (line 140); `rewrapSarcophagus` and `burySarcophagus` only
move a non-accused holder's bond back to free (EmbalmerFacet 413-426, 511-513); and publishing frees the holder's own
bond (ArchaeologistFacet 291).

Rated HIGH (R4, the owner, 2026-12-25): the accuser loses the half-bond reward without the update.

### Checks

- Block 26,670,874: `facetAddress` gives the ThirdPartyFacet for `accuse` and a cut facet for `diamondCut`; `owner()`
  is an account with 81 transactions and no code, so it can upgrade (owner, owner-eoa, owner-live); the diamond holds
  about 34,805 SARCO (sarco-held), of which one archaeologist has about 308 SARCO locked (bond-locked).
- The other bond-reducing paths return the bond to its holder: rewrap and bury move it to free, and publishing frees
  it (rewrap-returns, bury-frees, publish-frees); `clean` skips a holder that published (clean-late-path).
- Not replayed: the study's engine runs the fork of its own block, and the sarcophagi were active in 2023-2024.
- The accuse question was left for its own entry by the PQ-35 card of this diamond (revealed-secret-blocked, History).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670874.
- 2026-12-20: judged and checked (task #3961).
- 2026-12-20: confirmed in #3996: every fact and check re-run at the block, the severity checked against the
  voided-by-migration rubric (a live owner can replace the facet: HIGH under R4), and no duplicate of the diamond's PQ-35 and
  PQ-36 cards.
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the accuser loses the half-bond reward without the update.


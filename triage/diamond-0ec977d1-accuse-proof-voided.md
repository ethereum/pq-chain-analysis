---
id: diamond-0ec977d1-accuse-proof-voided
format: 2
title: An archaeologist can void an accusation of a leaked key by giving it code
status: candidate
severity: LOW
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
  says: the only gate on accuse is the verification of the signatures; anyone may call it, and it reverts InvalidAccusalSignature when one fails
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
- id: cut-facet
  call: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  fn: facetAddress(bytes4)(address)
  args:
  - "0x1f931c1c"
  is: "0x429dbde7913c0ed51e4b21163760b92ee66ff5f5"
  says: the diamond routes diamondCut to a facet, so its owner can replace the accusation facet
  for: [upgradeable, action, justification]
- id: owner-live
  nonce: "0xae9b102741a1b60c221e39cd9526ab38c9865ab3"
  min: 1
  says: the owner is an account that has sent transactions
  for: [action, justification]
- id: sarco-held
  call: "0x7697b462a7c4ff5f8b55bdbc2f4076c2af9cf51a"
  fn: balanceOf(address)(uint256)
  args:
  - "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  is: "34804969512580037311752"
  says: the diamond holds about 34,805 SARCO, archaeologists' bonds and embalmers' fees
  for: [whose, notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for: [what]
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: [diamond-0ec977d1-revealed-secret-blocked, diamond-0ec977d1-key-reward]
---

## What happens

Anyone can accuse an archaeologist of a leaked key only with a signature that key made, and take half its bond. Once the key's address has code, ecrecover returns nothing for it, every accusation reverts, and the bond stays with the holder. The owner can still replace the facet.

## Evidence

- [The verified source](https://etherscan.io/address/0x0bbd247cfd96379295d612932284e29f9e85ae6b#code) gates `accuse` on
  nothing but the signatures: one fails, `InvalidAccusalSignature`, and the accusation is over.
- [LibUtils](https://etherscan.io/address/0x91d01c8c8dc6c95625369f062e5fdb1856ad5e5a#code) verifies each signature with
  `ecrecover` and accepts it only when the address it recovers is the address of the leaked key.

## Reviewer notes

### Mechanism

`accuse` (ThirdPartyFacet) takes the sarcophagus id, the leaked keys' public keys and their signatures. For each it
looks the archaeologist up by the public key itself (`s.publicKeyToArchaeologistAddress[publicKeys[i]]`, line 244) and
reverts `InvalidAccusalSignature` unless `LibUtils.verifyAccusalSignature` holds: `ecrecover` over the signed message
must return the address of the leaked key (LibUtils 91-100). A successful accusation marks the archaeologist accused
(262), slashes its cursed bond (277), and pays half to the embalmer and half to the payment address the caller
supplies (343-349). Under EIP-7851 whoever holds the leaked key gives its address `0xef0101||delegate` (one EIP-7702
authorization signed with the key, one call that runs `SETSELFDELEGATE`); from then on EIP-8151's `ecrecover` returns
nothing for that address and every accusation against it reverts for good. Nothing else takes the bond for a leak:
`clean`, which needs no signature, punishes only archaeologists that were never accused and never published (line 140),
so a holder that publishes on time keeps the bond once accuse is voided; a holder that does not publish loses it to
`clean` after the grace period anyway.

### Checks

- Block 26,670,874: `facetAddress` gives the ThirdPartyFacet for `accuse` and a cut facet for `diamondCut`; `owner()`
  is an account with 81 transactions; the diamond holds about 34,805 SARCO.
- Activity: the PQ-35 card of this diamond read no transaction to it in the 90 days before 2026-12-08, the last on
  2024-09-15 (Blockscout). SARCO is not one of the priced tokens, so `value.usd` is 0.
- Not replayed: the study's engine runs the fork of its own block, and the sarcophagi were active in 2023-2024.
- The accuse question was left for its own entry by the PQ-35 card of this diamond (revealed-secret-blocked, History).

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670874.
- 2026-12-20: judged and checked (task #3961).

---
id: machine-66d53a24-rotate-signer-before-migrating
format: 2
title: Cross-chain accounting of a Makina vault waits on Wormhole guardian signatures
status: confirmed
severity: INFORMATIONAL
justification: Others submit the guardians' signatures and cannot make one vouch; the vault's shareholders, not
  the guardians, lose.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66d53a249cdb124bc388b0f2c7e30dab56bcef01'
  name: Machine
  project: makina
  code: verified
  code_url: https://etherscan.io/address/0x114326e02aef9e257944d3e9d30f13cbf2bf6897#code
  proxy_of: '0x114326e02aef9e257944d3e9d30f13cbf2bf6897'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb7444ccf1236b5df1b7820a551268e9ee420cef4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Ask Wormhole's guardians to replace a key before its account takes real code; the vault's verifier is also
  replaceable through its beacon.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: wormhole
  call: '0x66d53a249cdb124bc388b0f2c7e30dab56bcef01'
  fn: wormhole()(address)
  is: '0x98F3C9e6E3fAce36bAAd05FE09d375Ef1464288B'
  says: the verifier reads this Wormhole core, fixed in the machine's code
  for:
  - what
- id: relay
  call: '0x66d53a249cdb124bc388b0f2c7e30dab56bcef01'
  data: '0x5ffdf6910000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x439cc0cd'
  says: an unsigned response sent by an unrelated address reaches the quorum check and is refused, so anyone may
    call the update
  for:
  - justification
- id: spokes
  call: '0x66d53a249cdb124bc388b0f2c7e30dab56bcef01'
  fn: getSpokeCalibersLength()(uint256)
  is: 7
  says: the machine tracks seven spoke calibers on other chains
  for:
  - what
- id: stale
  call: '0x66d53a249cdb124bc388b0f2c7e30dab56bcef01'
  fn: caliberStaleThreshold()(uint256)
  is: 13245120000
  says: the staleness threshold is 13,245,120,000 seconds, about 420 years, so spoke data is never refused as stale
    here
  for:
  - what
- id: shares
  call: '0x66d53a249cdb124bc388b0f2c7e30dab56bcef01'
  fn: shareToken()(address)
  is: '0x131a8547D9509287F84B4D4c37D7b058f93166a7'
  says: the machine's share token is tstUSDC3
  for:
  - what
- id: supply
  call: '0x131a8547d9509287f84b4d4c37d7b058f93166a7'
  fn: totalSupply()(uint256)
  is: 3378581526020753775901
  says: '3,378.58 tstUSDC3 shares are outstanding: their holders rely on this accounting'
  for:
  - what
- id: entry-src
  source: '0x114326e02aef9e257944d3e9d30f13cbf2bf6897'
  file: src/machine/Machine.sol
  lines:
  - 475
  - 480
  has: function updateSpokeCaliberAccountingData(bytes calldata response, GuardianSignature[] calldata signatures)
  says: the entry point takes the response and the guardian signatures and passes them with the Wormhole address
    to the verifier
  for:
  - evidence-1
  - justification
- id: written
  source: '0x114326e02aef9e257944d3e9d30f13cbf2bf6897'
  file: src/libraries/MachineUtils.sol
  lines:
  - 178
  - 184
  has: caliberData.netAum = accountingData.netAum;
  says: a passing signed response is what writes the spoke chains' accounting values
  for:
  - what
- id: stale-rule
  source: '0x114326e02aef9e257944d3e9d30f13cbf2bf6897'
  file: src/libraries/MachineUtils.sol
  lines:
  - 215
  - 220
  has: totalAum += spokeCaliberData.netAum;
  says: the machine's total value counts each spoke chain's stored net value and refuses it only past the staleness
    threshold
  for:
  - what
- id: ccq-index
  source: '0x114326e02aef9e257944d3e9d30f13cbf2bf6897'
  file: src/libraries/CaliberAccountingCCQ.sol
  lines:
  - 22
  - 23
  has: IWormhole(wormhole).getCurrentGuardianSetIndex()
  says: the response is verified against the Wormhole core's current guardian set
  for:
  - evidence-1
- id: sdk-set
  source: '0x114326e02aef9e257944d3e9d30f13cbf2bf6897'
  file: lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol
  lines:
  - 309
  - 317
  has: IWormhole(wormhole).getGuardianSet(guardianSetIndex)
  says: the keys each signature is checked against come from the core's guardian set
  for:
  - notes
- id: sdk-ecrecover
  source: '0x114326e02aef9e257944d3e9d30f13cbf2bf6897'
  file: lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol
  lines:
  - 332
  - 349
  has: signatory != guardian
  says: each signature is recovered with ecrecover and must recover exactly the guardian in the set
  for:
  - evidence-1
  - justification
  - what
- id: sdk-quorum
  source: '0x114326e02aef9e257944d3e9d30f13cbf2bf6897'
  file: lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol
  lines:
  - 50
  - 51
  has: numGuardians * 2 / 3 + 1
  says: the quorum is two thirds of the set plus one
  for:
  - what
- id: core-index
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: the core's current guardian set is index 7, not the index 8 the row claimed
  for:
  - what
- id: core-set19
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  data: '0xf951975a0000000000000000000000000000000000000000000000000000000000000007'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000130000000000000000000000005893b5a76c3f739645648885bdccc06cd70a3cd3000000000000000000000000ff6cb952589bde862c25ef4392132fb9d4a42157000000000000000000000000114de8460193bdf3a2fcf81f86a09765f4762fd1000000000000000000000000107a0086b32d7a0977926a205131d8731d39cbeb0000000000000000000000008c82b2fd82faed2711d59af0f2499d16e726f6b200000000000000000000000042579bffbcf4276e290ab8e4c162bd4052b97970000000000000000000000000938f104aeb5581293216ce97d771e0cb721221b1000000000000000000000000f3ea0ad4ffb5a178ae4ebc21861651b25bdcbb910000000000000000000000009d16870160e703324d057c3361c34c5befba2c34000000000000000000000000000ac0076727b35fbea2dac28fee5ccb0fea768e000000000000000000000000af45ced136b9d9e24903464ae889f5c8a723fc14000000000000000000000000f93124b7c738843cbb89e864c862c38cddcccf95000000000000000000000000d2cc37a4dc036a8d232b48f62cdd4731412f4890000000000000000000000000da798f6896a3331f64b48c12d1d57fd9cbe70811000000000000000000000000ae565927bb8db25cd8bf3e7bb663d70023e4ea780000000000000000000000003f851ad586a47cef8d04748f33ab0d71395f06b4000000000000000000000000178e21ad2e77ae06711549cfbb1f9c7a9d8096e80000000000000000000000007899ceab1dc961dae9defdb7a4f521269a5448fc00000000000000000000000061d9800f9fcb4160fb0c6cf3a0902592bac2b434'
  says: the current guardian set (index 7) holds 19 keys, the addresses pinned by this exact return
  for:
  - what
- id: core-quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - 19
  is: 13
  says: the core itself requires 13 of 19 signatures for quorum
  for:
  - what
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core proxy's implementation is 0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0, whose verified source the
    governance checks cite
  for:
  - notes
- id: gov-submit
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Governance.sol
  lines:
  - 79
  - 84
  has: verifyGovernanceVM
  says: the core stores a new guardian set only through a governance message it verifies first
  for:
  - action
  - evidence-2
  - what
- id: gov-current
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Governance.sol
  lines:
  - 197
  - 200
  has: only current guardianset can sign governance packets
  says: only the current guardian set can sign the message that replaces it
  for:
  - evidence-2
  - what
- id: gov-quorum
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Messages.sol
  lines:
  - 54
  - 55
  has: vm.signatures.length < quorum(guardianSet.keys.length)
  says: that verification needs the quorum of signatures
  for:
  - evidence-2
- id: gov-ecrecover
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Messages.sol
  line: 93
  has: ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]
  says: the replacement path also recovers each signature with ecrecover, so a migrated guardian breaks it too
  for:
  - evidence-2
- id: beacon-impl
  call: '0xb91a42faade04549e6385c4d276ca519674c4720'
  fn: implementation()(address)
  is: '0x114326e02aEf9e257944D3e9d30f13Cbf2Bf6897'
  says: this machine proxy reads its code from this beacon
  for:
  - notes
- id: beacon-owner
  call: '0xb91a42faade04549e6385c4d276ca519674c4720'
  fn: owner()(address)
  is: '0xb7444CCf1236b5df1B7820a551268E9ee420cEf4'
  says: the beacon's owner, who can replace the machine's verifier code
  for:
  - action
- id: beacon-upgrade
  call: '0xb91a42faade04549e6385c4d276ca519674c4720'
  fn: upgradeTo(address)()
  args:
  - '0x114326e02aEf9e257944D3e9d30f13Cbf2Bf6897'
  from: '0xb7444CCf1236b5df1B7820a551268E9ee420cEf4'
  says: the beacon's owner can call upgradeTo, so the verifier code is replaceable
  is: null
  for:
  - action
- id: admin-code
  code: '0xb7444ccf1236b5df1b7820a551268e9ee420cef4'
  is: contract
  says: the beacon's owner is a contract, not a dead address
  for:
  - notes
- id: admin-owners
  call: '0xb7444ccf1236b5df1b7820a551268e9ee420cef4'
  fn: getOwners()(address[])
  is:
  - '0x78635a5Af8724697736d7c369912328974E66704'
  - '0x8889Cc82D8c8EA90183dE46c0Ad5504BC4823467'
  - '0x9bb1e13672e80707c334eA0C1701052a58f7bB0F'
  - '0xc5C2c3D8A8aC256B86CC3197f8E2A6E0C660A387'
  - '0x4C2269eE8242DCA72064ef543ceDa593B6724e6c'
  - '0xF35c05e5342c18379Fe8350C92480D1158612FfF'
  says: the beacon's owner answers as a Safe with six owner keys
  for:
  - notes
- id: admin-threshold
  call: '0xb7444ccf1236b5df1b7820a551268e9ee420cef4'
  fn: getThreshold()(uint256)
  is: 1
  says: 'that Safe needs one of its six owners: the upgrade path is live'
  for:
  - notes
- id: team
  ref: https://github.com/MakinaHQ/makina-test-integrations/blob/4692e804ff3272f9c7ed2b376ca1e59d3ebfe284/machines/tstUSDC3/config.toml
  says: Makina's own test-integrations repository pins this address as its tstUSDC3 test machine
  for:
  - project
- id: team-source
  source: '0x114326e02aef9e257944d3e9d30f13cbf2bf6897'
  file: src/machine/Machine.sol
  line: 39
  has: '@custom:storage-location erc7201:makina.storage.Machine'
  says: the machine's implementation keeps its state under the name makina.storage.Machine
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-66d53a24, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Makina test vault updates its seven spoke chains'' accounting only from a Wormhole response signed
    by 13 of the 19 guardians of the core''s current set (index 7 at the block, not 8 as the census claimed — corrected
    from the chain); all 19 guardian keys are EOAs, and the set is stored only by Wormhole governance signed by
    the guardians themselves. PQ-17, INFORMATIONAL, with unfixed: third-party — the senders submit the guardians''
    signatures and cannot make one vouch, the set is replaced only by signatures of the keys it replaces, and the
    vault''s shareholders (about 3,378.58 shares) are the ones who lose, so the card stays in findings/. The staleness
    threshold is set so high that stopped updates freeze the last values instead of reverting, which the card states.
    The author''s draft was accepted; the refuter agreed after 46 checks (including the simulated unsigned call
    reaching the quorum check and the live beacon upgrade path). I reworded one ruled-out line that read as a banned
    phrase and re-submitted; the model check accepted.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the quorum is 13 of the core's current 19-key set, all guardian keys are EOAs, submitNewGuardianSet is the only writer of the set and takes only guardian-signed governance, the shareholders lose while senders and signers do not, and both remedies (governance and the beacon upgrade) are live, so the unfixed third-party reason stands"
  claims: "dd837c87a94aa9eac20c67e2acebf7b55c7340e2b9c3fc6185cc50a770f14543"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team name now rests on the verified implementation, which keeps its state under makina.storage.Machine; every check passes again and no other claim changed."
  claims: "fbc9e251bfd0279e587e988be07d07ef49fa4bb652d850a790d328618a5a1c39"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The reader search names the vault's own depositor, redeemer and accounting contracts, and redeem prices shares from the stored total without asking for a fresh one."
  claims: "fb6e3a9e16e8f3798155f6bcaec49dfced98f9a8f09f39ac08969d6f3e06d0e7"
related: []
---

## What happens

The vault updates the accounting of its seven spoke chains only from a Wormhole response signed by 13 of the 19 current Wormhole guardians. A guardian whose account takes real code stops counting, and only the current set's signatures can replace the set; its tstUSDC3 holders keep the last values.

## Evidence

- [updateSpokeCaliberAccountingData](https://etherscan.io/address/0x114326e02aef9e257944d3e9d30f13cbf2bf6897#code) passes the response and guardian signatures to a verifier that reads the Wormhole core's current guardian set and recovers each signature with ecrecover.
- [submitNewGuardianSet](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) stores a new guardian set only from a governance message signed by the current set.

## Reviewer notes

### Mechanism

updateSpokeCaliberAccountingData (Machine.sol 475-488) has no caller gate: an unsigned response from an unrelated address reaches the verifier and reverts VerificationFailed. MachineUtils (98-113) verifies the response through CaliberAccountingCCQ (17-24) against the core's current set - IWormhole(wormhole) at 0x98f3c9e6E3fAce36bAAd05FE09d375Ef1464288B, index 7 with 19 keys. The SDK verifier reads the set from the core (CoreBridge.sol 305-318), requires two thirds of it plus one (50-52, 83-84) and recovers each signature with ecrecover, comparing the recovered address with the guardian at its index (332-350). Under EIP-8151 an account with real code recovers as nothing, so a migrated guardian's signature fails the comparison, and with fewer than 13 recoverable signatures the update reverts. A passing response writes the spoke's netAum, positions, baseTokens and timestamp (MachineUtils.sol 178-184); the total value counts each spoke's netAum and refuses it only past the staleness threshold (215-220) - 13,245,120,000 seconds here - so stopped updates freeze the values. The core stores a new guardian set only in submitNewGuardianSet (Governance.sol 79-112), which requires a governance message signed by the current set (verifyGovernanceVM 190-220, only-current at 198-200, quorum in Messages.sol 54-56, ecrecover at 93). The proxy reads its code from beacon 0xb91a42faade04549e6385c4d276ca519674c4720, whose owner (a one-of-six Safe) can call upgradeTo.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): the vault's own depositor, redeemer and accounting contracts, such as 0xac9c5477; redeem prices shares from the stored total and doesn't ask for a fresh one. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Ruled out: a caller gate on the update: a simulated call from an unrelated address with an unsigned response reaches the quorum check and reverts VerificationFailed, so anyone may send it.
- Ruled out: the row's claim that the current guardian set is index 8: the core's current index is 7 at the block, and set 8 returns no keys.
- Ruled out: another recovery path in the machine: the implementation's verified source holds one ecrecover, in the SDK verifier this update uses.
- Ruled out: a machine-side function that replaces the guardian set: none exists; the set lives in the Wormhole core and is stored only by submitNewGuardianSet.
- Ruled out: an address that was never configured or is retired: the machine is live (a hub caliber, seven spoke calibers, a share token with 3,378.58 shares outstanding, one transaction sent).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4840: the team name backed by a verified source line.
- 2026-12-28: its readers named from a search; the rating stays (#6070).

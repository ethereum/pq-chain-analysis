---
id: machine-e51638da-rotate-signer-before-migrating
format: 2
title: Makina vault stops updating its value if Wormhole guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if seven Wormhole guardians move to real code unrotated; whoever submits cannot make
  them vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe51638dad0ebaff103de9262f0c32796daa26d3d'
  name: Machine
  project: makina
  code: verified
  code_url: https://etherscan.io/address/0xebcf4e782f06f36a1568867ad6951addc72ce060#code
  proxy_of: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2a919d575b96e7a5260d7dc26d2f26d9f67bc46f'
value:
  usd: 99
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Ask Wormhole to replace a guardian's key before that guardian's account takes real code; the beacon owner
  can upgrade the vault.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: anyone
  source: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  file: src/machine/Machine.sol
  lines:
  - 469
  - 473
  has: nonReentrant
  says: updateSpokeCaliberAccountingData is external with only a reentrancy guard, no caller check
  for:
  - evidence-1
  - justification
  - what
- id: ccq
  source: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  file: src/libraries/CaliberAccountingCCQ.sol
  line: 23
  has: wormhole, response, signatures, IWormhole(wormhole).getCurrentGuardianSetIndex()
  says: the response is verified against Wormhole's current guardian set
  for:
  - evidence-1
  - what
- id: recover
  source: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  file: lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol
  line: 332
  has: address signatory = ecrecover(hash, v, r, s);
  says: each guardian signature is recovered with ecrecover and compared with the guardian key
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  file: lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol
  line: 51
  has: return numGuardians * 2 / 3 + 1;
  says: 'quorum is two thirds of the guardians plus one: 13 of 19'
  for:
  - evidence-1
  - justification
  - what
- id: gset
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 7
  is:
  - - '0x5893b5a76c3f739645648885bdccc06cd70a3cd3'
    - '0xff6cb952589bde862c25ef4392132fb9d4a42157'
    - '0x114de8460193bdf3a2fcf81f86a09765f4762fd1'
    - '0x107a0086b32d7a0977926a205131d8731d39cbeb'
    - '0x8c82b2fd82faed2711d59af0f2499d16e726f6b2'
    - '0x42579bffbcf4276e290ab8e4c162bd4052b97970'
    - '0x938f104aeb5581293216ce97d771e0cb721221b1'
    - '0xf3ea0ad4ffb5a178ae4ebc21861651b25bdcbb91'
    - '0x9d16870160e703324d057c3361c34c5befba2c34'
    - '0x000ac0076727b35fbea2dac28fee5ccb0fea768e'
    - '0xaf45ced136b9d9e24903464ae889f5c8a723fc14'
    - '0xf93124b7c738843cbb89e864c862c38cddcccf95'
    - '0xd2cc37a4dc036a8d232b48f62cdd4731412f4890'
    - '0xda798f6896a3331f64b48c12d1d57fd9cbe70811'
    - '0xae565927bb8db25cd8bf3e7bb663d70023e4ea78'
    - '0x3f851ad586a47cef8d04748f33ab0d71395f06b4'
    - '0x178e21ad2e77ae06711549cfbb1f9c7a9d8096e8'
    - '0x7899ceab1dc961dae9defdb7a4f521269a5448fc'
    - '0x61d9800f9fcb4160fb0c6cf3a0902592bac2b434'
  - 0
  says: guardian set 7 holds 19 keys and does not expire
  for:
  - evidence-1
  - justification
  - what
- id: gidx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '7'
  says: 'the current guardian set is number 7: Wormhole has replaced its set before'
  for:
  - action
  - evidence-3
- id: core
  call: '0xe51638dad0ebaff103de9262f0c32796daa26d3d'
  fn: wormhole()(address)
  is: '0x98f3c9e6E3fAce36bAAd05FE09d375Ef1464288B'
  says: the vault trusts the Wormhole core at 0x98f3c9e6
  for:
  - action
  - evidence-3
  - what
- id: core-doc
  source: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  file: src/interfaces/IMachine.sol
  line: 87
  has: Address of the Wormhole Core Bridge.
  says: wormhole() is the Wormhole core bridge
  for:
  - evidence-3
  - what
- id: spoke
  call: '0xe51638dad0ebaff103de9262f0c32796daa26d3d'
  fn: getSpokeChainId(uint256)(uint256)
  args:
  - 0
  is: '8453'
  says: the vault's one spoke caliber is on Base (chain 8453)
  for:
  - evidence-2
  - what
- id: stale-src
  source: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  file: src/libraries/MachineUtils.sol
  line: 217
  has: revert Errors.CaliberAccountingStale(chainId);
  says: the total value update reverts when a spoke's data is older than the threshold
  for:
  - evidence-2
  - what
- id: stale
  call: '0xe51638dad0ebaff103de9262f0c32796daa26d3d'
  fn: updateTotalAum()(uint256)
  reverts_with: '0x62b249cd0000000000000000000000000000000000000000000000000000000000002105'
  says: updateTotalAum reverts at the block with CaliberAccountingStale(8453)
  for:
  - evidence-2
  - what
- id: threshold
  call: '0xe51638dad0ebaff103de9262f0c32796daa26d3d'
  fn: caliberStaleThreshold()(uint256)
  is: '28800'
  says: spoke data older than 28,800 seconds is stale
  for:
  - evidence-2
  - what
- id: beacon-owner
  call: '0xa3f42df673a77e1bba9f421f2ad67c7addb00edd'
  fn: owner()(address)
  is: '0x2A919D575B96e7a5260d7Dc26d2f26D9f67Bc46F'
  says: the vault's beacon is owned by 0x2a919d57
  for:
  - action
  - evidence-3
- id: beacon-upgrade
  selector: '0xa3f42df673a77e1bba9f421f2ad67c7addb00edd'
  fn: upgradeTo(address)
  says: the beacon has upgradeTo, which replaces the vault's implementation
  for:
  - action
  - evidence-3
- id: deposit
  source: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  file: src/machine/Machine.sol
  lines:
  - 428
  - 429
  has: IMachineShare($._shareToken).mint(receiver, shares);
  says: deposits take the accounting token and mint shares to the depositor's receiver
  for:
  - whose
- id: redeem
  source: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  file: src/machine/Machine.sol
  lines:
  - 459
  - 460
  has: IERC20($._accountingToken).safeTransfer(receiver, assets);
  says: redeeming shares pays out the held accounting token
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe51638dad0ebaff103de9262f0c32796daa26d3d'
  is: '54748772101560157'
  says: the vault holds 0.0547 WETH, its accounting token
  for:
  - whose
- id: team
  source: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  file: src/machine/Machine.sol
  line: 64
  has: makina.storage.Machine
  says: the verified source names Makina in its storage namespace
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e51638da, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Makina Machine vault: accounting updates for its Base spoke need 13 of Wormhole''s 19 guardian ECDSA
    signatures, which any caller submits; no ERC-1271 path. If seven guardians'' accounts take real code, updates
    stop, and the submitter cannot make guardians vouch: PQ-17 INFORMATIONAL, unfixed third-party. Dormant at the
    block (Base data stale since 2026-01-26); Wormhole can rotate guardians and the beacon owner can upgrade. Refuter
    agreed; no correction by the reader.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateSpokeCaliberAccountingData is ungated (Machine.sol:469-473) and checks 13 of 19 Wormhole guardian ecrecovers (CoreBridge.sol:51,332); updateTotalAum reverts stale at the block; node reads match."
  claims: "5c70971564cb26256a735df505e866860cb8a608b9519509c163611a1063ea27"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CoreBridge compares each ecrecover result with Wormhole's guardian key, 13 of 19 (source checks); the update path doesn't check msg.sender and is dormant, stale Base data; redeem prices from stored total (Machine.sol 437-462)"
  claims: "51eed0be9a34cb39fe6ec6d99bc69af26c5a44b79a2c2557a48972957c7e550c"
related: []
---

## What happens

This vault takes its Base position's value only from Wormhole query results signed by 13 of 19 guardian keys, sent by anyone. If seven guardians move to real code, the sender cannot make them vouch and the value stops updating; it is already stale here.

## Evidence

- The [verified source](https://repo.sourcify.dev/contracts/full_match/1/0xebcf4e782f06f36a1568867ad6951addc72ce060/) takes an update from any caller once 13 of the current guardian keys sign it with ECDSA.
- The [vault](https://etherscan.io/address/0xe51638dad0ebaff103de9262f0c32796daa26d3d#code) refuses to update its total value at this block: its Base data is older than its 28,800-second limit.
- [Wormhole core](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) holds guardian set 7, which Wormhole replaces; the vault's beacon owner can upgrade its code.

## Reviewer notes

### Mechanism

updateSpokeCaliberAccountingData (Machine.sol 469-483) has no caller gate (only nonReentrant) and delegatecalls MachineUtils (101-112), which calls CaliberAccountingCCQ.decodeAndVerifyQueryResponse (line 22-23) with the immutable wormhole address and its current guardian set index. CoreBridgeLib reads getGuardianSet (296-317), requires 19*2/3+1 = 13 signatures (line 51) in ascending guardian order, and compares each ecrecover result with the guardian key (332, 350); no ERC-1271 path. A pass writes the spoke caliber's netAum, positions and bridge amounts (_handlePerChainQueryResponse). updateTotalAum reverts with CaliberAccountingStale when a spoke's data is older than caliberStaleThreshold (MachineUtils 211-217), so without accepted updates the vault's lastTotalAum, which deposit and redeem price against, stops moving. At the block one spoke (Base, 8453) is set; its data timestamp is 1769385719 (2026-01-26) against block time 1794969479, past the 28,800 s threshold, so updateTotalAum already reverts: the signed path is dormant but anyone can restart it with a fresh signed response. Guardians are Wormhole's keys, rotated by Wormhole's guardian-set upgrades; the submitter (any caller, likely Makina's bot) cannot make them vouch, so the amended text does not cover the depositors. Deployed code matches: implementation links MachineUtils 0x47e7c7d2, which links CaliberAccountingCCQ 0x35e4fc6f, whose code calls getCurrentGuardianSetIndex and getGuardianSet.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): the vault's own depositor, redeemer and accounting contracts, such as 0x76e53a34; redeem prices shares from the stored total (Machine.sol 437-462) and doesn't ask for a fresh one. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for guardians with code: _failsVerification compares the ecrecover result with the key only (CoreBridge.sol 332-351).
- Ruled out: a guardian already with code: the 19 keys of set 7 have no code at the block.
- Ruled out: wrong code: the implementation embeds library 0x47e7c7d2, which embeds 0x35e4fc6f; 0x35e4fc6f's code contains the getCurrentGuardianSetIndex and getGuardianSet selectors.
- Ruled out: path closed for good: no caller gate, recoveryMode is false; a fresh guardian-signed Base query restarts updates.
- Ruled out: breaks by itself: CoreBridge uses Solidity ecrecover with all remaining gas; no fixed gas amount.
- Ruled out: the share token is named Cantina CTF WETH (a test or CTF deployment by its name); the card does not judge that.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: its readers named from a search; the rating stays (#6070).

---
id: nttmanager-37382133-guardian-signatures
format: 2
title: MAIV's token bridge releases locked tokens on forgeable Wormhole keys
status: confirmed
severity: MEDIUM
justification: Forged guardian signatures release the locked tokens; the fix needs a post-quantum verifier that does not exist yet.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x373821335a7ff64d9768aeda7c47a25db7ac0221"
  name:
  project: maiv
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x373821335a7ff64d9768aeda7c47a25db7ac0221#code
  proxy_of: "0x7b2781380730dc59d92969ee28710987446a7950"
  copies: 1
  family:
  upgradeable: yes
  admin: "0x2e7510be627e10d9cd1b5efdce68920366a4303c"
value:
  usd:
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Add a post-quantum transceiver and raise the threshold, once one exists, or move Wormhole to post-quantum guardian keys.
evidence_level: bytecode
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
checks:
- id: mode
  call: '0x373821335a7ff64d9768aeda7c47a25db7ac0221'
  fn: getMode()(uint8)
  is: 0
  says: the manager locks on send and unlocks on receive
  for:
  - what
- id: token
  call: '0x373821335a7ff64d9768aeda7c47a25db7ac0221'
  fn: token()(address)
  is: '0x39903a1a6f289a67e0de94096915c4ccd506ab2a'
  says: the manager's token is MAIV
  for:
  - what
- id: symbol
  call: '0x39903a1a6f289a67e0de94096915c4ccd506ab2a'
  fn: symbol()(string)
  is: MAIV
  says: the token is MAIV
  for:
  - what
- id: balance
  call: '0x39903a1a6f289a67e0de94096915c4ccd506ab2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x373821335a7ff64d9768aeda7c47a25db7ac0221'
  is: '248283702023649310000000000'
  says: about 248.3 million MAIV sit in the manager
  for:
  - what
  - evidence-1
  - justification
- id: supply
  call: '0x39903a1a6f289a67e0de94096915c4ccd506ab2a'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the manager holds about 2.5% of the 10 billion MAIV supply
  for:
  - what
  - justification
- id: threshold
  call: '0x373821335a7ff64d9768aeda7c47a25db7ac0221'
  fn: getThreshold()(uint8)
  is: 1
  says: one transceiver's approval approves a message
  for:
  - what
- id: transceivers
  call: '0x373821335a7ff64d9768aeda7c47a25db7ac0221'
  fn: getTransceivers()(address[])
  is:
  - '0x6b79cf00f45ee7e2ca0ad616b515118055969821'
  says: the manager has one transceiver, the Wormhole one
  for:
  - what
- id: approved
  source: "0x28103bece9019b14d317ab166ddaa19daccb0f60"
  file: ManagerBase.sol
  line: 165
  has: if (!isMessageApproved(digest)) {
  says: the release runs only after the message is approved
  for:
  - what
- id: unlock
  source: "0x28103bece9019b14d317ab166ddaa19daccb0f60"
  file: NttManager.sol
  line: 634
  has: IERC20(token).safeTransfer(recipient, untrimmedAmount);
  says: a verified message pays the release from the manager's balance
  for:
  - what
  - evidence-1
- id: upgrade
  source: "0x28103bece9019b14d317ab166ddaa19daccb0f60"
  file: ManagerBase.sol
  lines: [323, 326]
  has: function upgrade( address newImplementation ) external onlyOwner {
  says: the manager's owner can upgrade it
  for:
  - upgradeable
  - admin
  - notes
- id: owner
  call: '0x373821335a7ff64d9768aeda7c47a25db7ac0221'
  fn: owner()(address)
  is: '0x2e7510be627e10d9cd1b5efdce68920366a4303c'
  says: the manager has an owner that can act
  for:
  - action
  - admin
  - notes
- id: t-core
  call: '0x6b79cf00f45ee7e2ca0ad616b515118055969821'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the transceiver checks signatures against the Wormhole core bridge
  for:
  - what
  - evidence-2
- id: t-mgr
  call: '0x6b79cf00f45ee7e2ca0ad616b515118055969821'
  fn: nttManager()(address)
  is: '0x373821335a7ff64d9768aeda7c47a25db7ac0221'
  says: the transceiver serves this manager
  for:
  - what
- id: t-verify
  source: '0x6ad303f3d75d9e1d2656ba1a6fdfbe135e809c55'
  file: WormholeTransceiver.sol
  line: 250
  has: wormhole.parseAndVerifyVM(encodedMessage);
  says: the transceiver accepts a message only after the core bridge verifies it
  for:
  - what
  - evidence-2
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ecrecover
  for:
  - what
  - evidence-2
  - justification
- id: gset
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: guardian set 7 is current
  for:
  - notes
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: 13
  says: a message needs 13 of the 19 guardians
  for:
  - what
  - evidence-2
- id: paused
  call: '0x373821335a7ff64d9768aeda7c47a25db7ac0221'
  fn: isPaused()(bool)
  is: false
  says: the manager is not paused, so executeMsg can release tokens
  for:
  - what
  - notes
- id: gset-keys
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - 7
  is:
  - - '0x5893B5A76c3f739645648885bDCcC06cd70a3Cd3'
    - '0xfF6CB952589BDE862c25Ef4392132fb9D4A42157'
    - '0x114De8460193bdf3A2fCf81f86a09765F4762fD1'
    - '0x107A0086b32d7A0977926A205131d8731D39cbEB'
    - '0x8C82B2fd82FaeD2711d59AF0F2499D16e726f6b2'
    - '0x42579bFFbCF4276E290aB8E4C162bd4052b97970'
    - '0x938f104AEb5581293216ce97d771e0CB721221B1'
    - '0xF3ea0AD4FFB5a178AE4EBc21861651B25BdcbB91'
    - '0x9D16870160e703324D057c3361c34C5beFBa2c34'
    - '0x000aC0076727b35FBea2dAc28fEE5cCB0fEA768e'
    - '0xAF45Ced136b9D9e24903464AE889F5C8a723FC14'
    - '0xf93124b7c738843CBB89E864c862c38cddCccF95'
    - '0xD2CC37A4dc036a8D232b48f62cDD4731412f4890'
    - '0xDA798F6896A3331F64b48c12D1D57Fd9cbe70811'
    - '0xaE565927Bb8dB25CD8Bf3e7BB663D70023e4Ea78'
    - '0x3F851Ad586A47ceF8d04748f33ab0D71395f06b4'
    - '0x178e21ad2E77AE06711549CFBB1f9c7a9d8096e8'
    - '0x7899cEAB1DC961Dae9defDB7A4f521269a5448FC'
    - '0x61D9800f9FCb4160FB0C6cf3A0902592bAC2B434'
  - 0
  says: guardian set 7 holds 19 keys and does not expire
  for:
  - what
  - evidence-2
- id: set-transceiver
  source: "0x28103bece9019b14d317ab166ddaa19daccb0f60"
  file: ManagerBase.sol
  lines: [353, 356]
  has: function setTransceiver( address transceiver ) external onlyOwner {
  says: the owner can add a transceiver, such as a post-quantum one
  for:
  - action
- id: project
  source: '0x39903a1a6f289a67e0de94096915c4ccd506ab2a'
  file: contracts/token/MaivToken.sol
  line: 10
  has: capped supply, and pausability. MaivToken encapsulates the spirit of MAIV, offering
  says: the token's verified source names MAIV
  for:
  - project
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000007b2781380730dc59d92969ee28710987446a7950000000000000000000000000000000000000000000000000000000000000028d0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000050f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000055b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001c1d0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000284400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f0e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000039bf00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003af600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003d3f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003ff5000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000043d20000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x639c3ed1d334d592c8f53b341a490d854e5a9d2c965cacc5c07ea29af147e1df"
  says: "this contract's code, its 11 immutable words zeroed, hashes to this"
  for: [action, admin, evidence-1, notes, upgradeable, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000028103bece9019b14d317ab166ddaa19daccb0f60000000000000000000000000000000000000000000000000000000000000028d0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000050f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000055b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001c1d0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000284400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f0e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000039bf00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003af600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003d3f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003ff5000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000043d20000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x639c3ed1d334d592c8f53b341a490d854e5a9d2c965cacc5c07ea29af147e1df"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, admin, evidence-1, notes, upgradeable, what]
related:
- wormhole-98f3c9e6-guardian-signatures
reviews:
- who: "skylenet:T-01a268f4-f8c2-726d-b3f5-8e60ecb94c33, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: locking mode safeTransfers from the manager balance once one Wormhole transceiver approves, and the core bridge takes 13 of 19 ecrecover signatures; the owner can upgrade, so MEDIUM fits."
  claims: "32ea7306721913ee8fb5b449cc32a9f78097f37ee11b36fba756bb678a8d1d60"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: In locking mode with threshold 1 and one Wormhole transceiver, a message 13 of 19 guardians sign pays from the manager's 248.3M MAIV (NttManager.sol:634, Messages.sol:93)"
  claims: "3fe91fd67e354ebf97be2e2ac70dbd0369ddcdfcbd39c8fa27aa1b940daf4960"
---

## What happens

This Wormhole NTT manager holds MAIV users locked to bridge to other chains and releases it on a message its one Wormhole transceiver approves. Wormhole accepts a message 13 of its 19 guardians sign with ECDSA, so a quantum attacker who derives 13 keys releases the manager's whole balance.

## Evidence

- The [manager](https://etherscan.io/address/0x373821335a7ff64d9768aeda7c47a25db7ac0221#code) holds about 248.3 million MAIV, some 2.5% of the [supply](https://etherscan.io/address/0x39903a1a6f289a67e0de94096915c4ccd506ab2a#code), and [pays](https://etherscan.io/address/0x28103bece9019b14d317ab166ddaa19daccb0f60#code) a verified message from its own balance.
- Its [transceiver](https://etherscan.io/address/0x6b79cf00f45ee7e2ca0ad616b515118055969821#code) accepts a message only after the [core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers 13 of 19 guardian signatures with ecrecover.

## Reviewer notes

### Mechanism

MAIV holders call `transfer` on the manager, which locks the token. On the way back, `receiveWormholeMessages` on the transceiver calls `wormhole.parseAndVerifyVM` and delivers the payload to the manager, which records the attestation. `getThreshold()` is 1 and `getTransceivers()` lists only this transceiver, so one Wormhole message approves a transfer. `executeMsg` then calls `_mintOrUnlockToRecipient`, which in locking mode (`getMode()` 0) `safeTransfer`s MAIV from the manager's balance to the recipient. Transfers above the inbound rate limit are queued and can be completed after the limit's duration, so the limit delays a drain but does not stop it. The core bridge accepts a message when signatures from 13 of the 19 current guardians recover with ecrecover (its own card covers the core bridge). The manager's owner can upgrade it or add transceivers, which is the fix once a post-quantum verifier exists.

### Checks

- Etherscan shows source for 0x7b2781380730dc59d92969ee28710987446a7950 only as a Similar Match of 0x28103bece9019b14d317ab166ddaa19daccb0f60, which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
Read all state at block 26,590,000 with one eth_call per check. getMode() 0 (locking), token() MAIV (the proxy the verified MaivToken backs; MAIV's gitbook bridging guide names this token address), symbol MAIV, balanceOf 248283702023649310000000000, totalSupply 10000000000000000000000000000 (about 2.5% of supply held; unpriced), getThreshold() 1, getTransceivers() the one Wormhole transceiver, isPaused false. The transceiver's wormhole() is the core bridge and nttManager() points back; the core bridge's implementation storage is 0x3c3d457f, whose Messages.sol recovers each signature with ecrecover; guardian set 7 is current, holds 19 keys, and quorum(19) is 13. The manager's owner is 0x2e7510be, and ManagerBase.sol lets the owner upgrade and add transceivers. Project: the token's verified source names MAIV; MAIV's docs describe bridging USDMAIV from Base. Rated MEDIUM like the other NTT managers: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-11: filed by parithosh:01a25f3a-cd7a from the Wormhole NTT pass of the discover task (#1891).
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.

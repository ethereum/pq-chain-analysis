---
id: nttmanager-2a71afb1-guardian-signatures
format: 2
title: Ripple's RLUSD bridge mints on forgeable guardian keys
status: confirmed
severity: MEDIUM
justification: Forged guardian signatures mint the stablecoin; the fix needs a post-quantum verifier that does not exist yet.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2a71afb11f4633a2681eaa19a01c47990f67e938"
  name:
  project: ripple
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2a71afb11f4633a2681eaa19a01c47990f67e938#code
  proxy_of: "0x80c4b7dffd8294ab32932fbb0df8bef1f7cafa8d"
  copies: 1
  family:
  upgradeable: yes
  admin: "0x395886e76217ae8ac89340a51083667582d68722"
value:
  usd:
  whose: users
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Add a post-quantum transceiver and raise the threshold, once one exists, or revoke the manager's minter role on the token.
evidence_level: bytecode
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
checks:
- id: mode
  call: '0x2a71afb11f4633a2681eaa19a01c47990f67e938'
  fn: getMode()(uint8)
  is: 1
  says: the manager burns on send and mints on receive
  for:
  - what
- id: token
  call: '0x2a71afb11f4633a2681eaa19a01c47990f67e938'
  fn: token()(address)
  is: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  says: the manager's token is RLUSD
  for:
  - what
- id: symbol
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: symbol()(string)
  is: RLUSD
  says: the token is RLUSD
  for:
  - what
- id: minter
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf0887ba65ee2024ea881d91b74c2450ef19e1557f03bed3ea9f16b037cbe2dc9'
  - '0x2a71afb11f4633a2681eaa19a01c47990f67e938'
  is: true
  says: the token grants the manager its minter role
  for:
  - what
  - evidence-1
  - justification
- id: rlusd-mint
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: StablecoinUpgradeable.sol
  line: 78
  has: function mint(address to, uint256 value) public virtual onlyRole(MINTER_ROLE) {
  says: the token mints only for the minter role
  for:
  - what
  - justification
- id: mint
  source: "0x28103bece9019b14d317ab166ddaa19daccb0f60"
  file: NttManager.sol
  line: 637
  has: INttToken(token).mint(recipient, untrimmedAmount);
  says: a verified message mints the token to the recipient
  for:
  - what
  - evidence-1
- id: supply
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: totalSupply()(uint256)
  is: '2097008881095484629286669761'
  says: about 2.1 billion RLUSD exist, and a forged message mints more
  for:
  - notes
  - evidence-3
- id: threshold
  call: '0x2a71afb11f4633a2681eaa19a01c47990f67e938'
  fn: getThreshold()(uint8)
  is: 1
  says: one transceiver's approval approves a message
  for:
  - what
- id: transceivers
  call: '0x2a71afb11f4633a2681eaa19a01c47990f67e938'
  fn: getTransceivers()(address[])
  is:
  - '0x7b17afd3a51ca042cb70a8a334bc4f171fd74089'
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
  call: '0x2a71afb11f4633a2681eaa19a01c47990f67e938'
  fn: owner()(address)
  is: '0x395886e76217ae8ac89340a51083667582d68722'
  says: the manager has an owner that can act
  for:
  - action
  - admin
  - notes
- id: t-core
  call: '0x7b17afd3a51ca042cb70a8a334bc4f171fd74089'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the transceiver checks signatures against the Wormhole core bridge
  for:
  - what
  - evidence-2
- id: t-mgr
  call: '0x7b17afd3a51ca042cb70a8a334bc4f171fd74089'
  fn: nttManager()(address)
  is: '0x2a71afb11f4633a2681eaa19a01c47990f67e938'
  says: the transceiver serves this manager
  for:
  - what
- id: t-verify
  source: '0x968edd97918e0d706e78bf75a6595100b8f475b5'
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
  call: '0x2a71afb11f4633a2681eaa19a01c47990f67e938'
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
- id: project-src
  source: '0x9747a0d261c2d56eb93f542068e5d1e23170fa9e'
  file: StablecoinUpgradeable.sol
  line: 16
  has: bugs@ripple.com
  says: the token's verified source names Ripple
  for:
  - project
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000080c4b7dffd8294ab32932fbb0df8bef1f7cafa8d000000000000000000000000000000000000000000000000000000000000028d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004a60000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000050f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000055b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001c1d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001fcd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000020f7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000028440000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000289200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f0e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000039bf00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003a8400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003af600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003d3f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003dc400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003ff500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000004076000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000043d20000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x639c3ed1d334d592c8f53b341a490d854e5a9d2c965cacc5c07ea29af147e1df"
  says: "this contract's code, its 18 immutable words zeroed, hashes to this"
  for: [action, admin, evidence-1, notes, upgradeable, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000028103bece9019b14d317ab166ddaa19daccb0f60000000000000000000000000000000000000000000000000000000000000028d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004a60000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000050f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000055b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001c1d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001fcd000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000020f7000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000028440000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000289200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f0e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000039bf00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003a8400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003af600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003d3f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003dc400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003ff500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000004076000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000043d20000000000000000000000000000000000000000000000000000000000000020"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check passes and matches the source: threshold 1, one Wormhole transceiver, core bridge quorum 13 of 19 via ecrecover, burning mode mints unbacked RLUSD; the owner can upgrade, so MEDIUM fits."
  claims: "b55a0f55ba33f5261b72cd167f85c38640ee9bd2e19b49c28c04240b9805e53d"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: In burning mode with threshold 1 and one Wormhole transceiver, executeMsg mints RLUSD (NttManager.sol:637) once the core bridge verifies 13 of 19 guardian signatures (Messages.sol:93)"
  claims: "71f4130f9b1a9efbef21ac41c303450dfd2e4711e0ccd19ff6b58b9eb3d81309"
---

## What happens

This Wormhole NTT manager burns RLUSD when users bridge it away and mints it back on a message its one Wormhole transceiver approves. Wormhole accepts a message 13 of its 19 guardians sign with ECDSA, so a quantum attacker who derives 13 keys mints unbacked RLUSD.

## Evidence

- The [manager](https://etherscan.io/address/0x2a71afb11f4633a2681eaa19a01c47990f67e938#code) runs in burning mode and [mints](https://etherscan.io/address/0x28103bece9019b14d317ab166ddaa19daccb0f60#code) the token to the recipient once one transceiver approves the transfer.
- Its [transceiver](https://etherscan.io/address/0x7b17afd3a51ca042cb70a8a334bc4f171fd74089#code) accepts a message only after the [core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers 13 of 19 guardian signatures with ecrecover.
- The [token](https://etherscan.io/address/0x9747a0d261c2d56eb93f542068e5d1e23170fa9e#code) grants the manager its minter role; about 2,097,008,881 RLUSD exist.

## Reviewer notes

### Mechanism

RLUSD users call `burn` on the manager to leave Ethereum; on the destination chain the peer manager mints. On the way back, `receiveWormholeMessages` on the transceiver calls `wormhole.parseAndVerifyVM` and delivers the payload to the manager, which records the attestation. `getThreshold()` is 1 and `getTransceivers()` lists only this transceiver, so one Wormhole message approves a transfer. `executeMsg` then calls `_mintOrUnlockToRecipient`, which in burning mode (`getMode()` 1) calls `INttToken(token).mint(recipient, untrimmedAmount)` — new RLUSD with no backing. The core bridge accepts a message when signatures from 13 of the 19 current guardians recover with ecrecover (its own card covers the core bridge). The manager's owner can upgrade it or add transceivers and raise the threshold, which is the fix once a post-quantum verifier exists.

### Checks

- Etherscan shows source for 0x80c4b7dffd8294ab32932fbb0df8bef1f7cafa8d only as a Similar Match of 0x28103bece9019b14d317ab166ddaa19daccb0f60, which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
Read all state at block 26,590,000 with one eth_call per check. getMode() 1 (burning), token() the RLUSD proxy, symbol RLUSD, hasRole(MINTER_ROLE, manager) true, mint gated by MINTER_ROLE in the token source, totalSupply 2097008881095484629286669761 (about 2.1 billion, unpriced — value.basis is market-cap), getThreshold() 1, getTransceivers() the one Wormhole transceiver, isPaused false. The transceiver's wormhole() is the core bridge and nttManager() points back; the core bridge's implementation storage is 0x3c3d457f, whose Messages.sol recovers each signature with ecrecover; guardian set 7 is current, holds 19 keys, and quorum(19) is 13. The manager's owner is 0x395886e7, and ManagerBase.sol lets the owner upgrade and add transceivers. Project: Ripple's RLUSD whitepaper names the token address, and the token source carries bugs@ripple.com. Rated MEDIUM like the other NTT managers: the owner's setting is the fix, but it needs a post-quantum verifier that does not exist yet.

### History

- 2026-12-11: filed by parithosh:01a25f3a-cd7a from the Wormhole NTT pass of the discover task (#1891).
- 2026-12-27: code facts corrected (#5760): the implementation has no verified source of its own. Nothing else changes.

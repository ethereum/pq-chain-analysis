---
id: wormholeexecutoradapter-302e8608-rotate-signer-before-migrating
format: 2
title: Clovis Wormhole adapter needs guardians to rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a guardian moves its account to real code; Wormhole's guardians can install a new
  set first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  name: WormholeExecutorAdapter
  project: clovis-protocol
  code: verified
  code_url: https://etherscan.io/address/0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe#code
  copies: 6
  family: 137d07a225c48e5fe100519cb7ae9de3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Ask Wormhole to replace a guardian's key in a new guardian set before that guardian's account takes real
  code.
evidence_level: source
checks:
- id: entry
  source: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  file: lib/wormhole-solidity-sdk/src/Executor/Integration.sol
  lines:
  - 232
  - 242
  has: function executeVAAv1(bytes calldata multiSigVaa) external payable virtual {
  says: executeVAAv1 is the adapter's receiving entry point
  for:
  - evidence-1
  - what
- id: verify
  source: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  file: lib/wormhole-solidity-sdk/src/Executor/Integration.sol
  line: 242
  has: ) = CoreBridgeLib.decodeAndVerifyVaaCd(address(_coreBridge), multiSigVaa);
  says: executeVAAv1 verifies the message's guardian signatures before it acts on the message
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  file: lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol
  lines:
  - 340
  - 341
  has: address signatory = ecrecover(hash, v, r, s); address guardian = guardians.readUnchecked(guardianIndex);
  says: each guardian signature is recovered with ecrecover and set against the guardian at its index
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  source: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  file: lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol
  line: 357
  has: signatory != guardian
  says: a recovered address that is not the guardian fails the message
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  file: lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol
  lines:
  - 53
  - 54
  has: return numGuardians * 2 / 3 + 1;
  says: 'a message needs two thirds of the guardians plus one: 13 of 19'
  for:
  - evidence-1
  - what
- id: gset-read
  source: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  file: lib/wormhole-solidity-sdk/src/libraries/CoreBridge.sol
  lines:
  - 313
  - 325
  has: GuardianSet memory guardianSet = ICoreBridge(coreBridge).getGuardianSet(guardianSetIndex);
  says: the guardian keys are read from Wormhole's core bridge for each message
  for:
  - action
  - evidence-1
  - what
- id: core-const
  bytecode: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the adapter's code holds Wormhole's core bridge address
  for:
  - evidence-1
  - what
- id: gset-idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: guardian set 7 is current
  for:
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
  - evidence-1
  - what
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-2
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Governance.sol
  lines:
  - 79
  - 111
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: the core bridge installs a new guardian set from a governance message
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-gov
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Governance.sol
  lines:
  - 83
  - 84
  has: (bool isValid, string memory reason) = verifyGovernanceVM(vm); require(isValid, reason);
  says: a new guardian set takes effect only on a verified governance message
  for:
  - action
  - evidence-2
  - justification
  - what
- id: forward
  source: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  file: src/protocol/mba/adapters/base/BaseBridgeAdapter.sol
  lines:
  - 329
  - 330
  has: CONTROLLER.call(abi.encodeWithSignature("receiveMessage(bytes)", message));
  says: a verified message is forwarded to the controller
  for:
  - what
- id: controller
  call: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  fn: CONTROLLER()(address)
  is: '0xdd1fdf9cd3a7dd5e60a09c322fbb5775b9d03da4'
  says: the adapter's controller is 0xdd1fdf9c
  for:
  - evidence-3
  - what
- id: listed
  call: '0xdd1fdf9cd3a7dd5e60a09c322fbb5775b9d03da4'
  fn: getBridges(uint256)(address[])
  args:
  - 8453
  is:
  - '0xEB4f52b321CC5FFDAEe708217AfaAAA64b056645'
  - '0x55c1cffe068bDF6BfFfd3258C41f36CB9Bdc14F3'
  - '0x6f9873663918945A9Dc779CACFbaa34488203251'
  - '0xe7De4A2C0F3a6B59ebAD02F1721A5FA15535a0B8'
  - '0xaCD0Ef300EfE17326368a7c153319Ec8df58B1d7'
  - '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  says: the controller lists this adapter among six bridge adapters for chain 8453
  for:
  - evidence-3
- id: ctl-impl
  storage: '0xdd1fdf9cd3a7dd5e60a09c322fbb5775b9d03da4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cbb2331d9a56263d5431980d1d9abfa08517cf50'
  says: the controller runs implementation 0xcbb2331d
  for:
  - evidence-3
- id: remove
  source: '0xcbb2331d9a56263d5431980d1d9abfa08517cf50'
  file: src/protocol/mba/core/CrossMessageController.sol
  line: 229
  has: function removeBridgeAdapter(uint256 chainId, address bridge) external override onlyRole(MBA_ADMIN_ROLE)
    {
  says: the controller's admin role can remove a bridge adapter
  for:
  - notes
- id: operational
  call: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  fn: isOperational()(bool)
  is: true
  says: the adapter is operational at the block
  for:
  - notes
- id: chains
  call: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  fn: supportedChains()(uint256[])
  is:
  - 1
  - 1329
  - 56
  - 8453
  says: the adapter is configured for chains 1, 1329, 56 and 8453
  for:
  - notes
- id: author
  source: '0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe'
  file: src/protocol/mba/adapters/WormholeExecutorAdapter.sol
  line: 21
  has: '@author Clovis Protocol'
  says: the verified source names Clovis Protocol as its author
  for:
  - project
  - what
- id: g1
  code: '0x5893b5a76c3f739645648885bdccc06cd70a3cd3'
  is: empty
  says: guardian 1 of set 7 has no code
  for:
  - notes
- id: g2
  code: '0xff6cb952589bde862c25ef4392132fb9d4a42157'
  is: empty
  says: guardian 2 of set 7 has no code
  for:
  - notes
- id: g3
  code: '0x114de8460193bdf3a2fcf81f86a09765f4762fd1'
  is: empty
  says: guardian 3 of set 7 has no code
  for:
  - notes
- id: g4
  code: '0x107a0086b32d7a0977926a205131d8731d39cbeb'
  is: empty
  says: guardian 4 of set 7 has no code
  for:
  - notes
- id: g5
  code: '0x8c82b2fd82faed2711d59af0f2499d16e726f6b2'
  is: empty
  says: guardian 5 of set 7 has no code
  for:
  - notes
- id: g6
  code: '0x42579bffbcf4276e290ab8e4c162bd4052b97970'
  is: empty
  says: guardian 6 of set 7 has no code
  for:
  - notes
- id: g7
  code: '0x938f104aeb5581293216ce97d771e0cb721221b1'
  is: empty
  says: guardian 7 of set 7 has no code
  for:
  - notes
- id: g8
  code: '0xf3ea0ad4ffb5a178ae4ebc21861651b25bdcbb91'
  is: empty
  says: guardian 8 of set 7 has no code
  for:
  - notes
- id: g9
  code: '0x9d16870160e703324d057c3361c34c5befba2c34'
  is: empty
  says: guardian 9 of set 7 has no code
  for:
  - notes
- id: g10
  code: '0x000ac0076727b35fbea2dac28fee5ccb0fea768e'
  is: empty
  says: guardian 10 of set 7 has no code
  for:
  - notes
- id: g11
  code: '0xaf45ced136b9d9e24903464ae889f5c8a723fc14'
  is: empty
  says: guardian 11 of set 7 has no code
  for:
  - notes
- id: g12
  code: '0xf93124b7c738843cbb89e864c862c38cddcccf95'
  is: empty
  says: guardian 12 of set 7 has no code
  for:
  - notes
- id: g13
  code: '0xd2cc37a4dc036a8d232b48f62cdd4731412f4890'
  is: empty
  says: guardian 13 of set 7 has no code
  for:
  - notes
- id: g14
  code: '0xda798f6896a3331f64b48c12d1d57fd9cbe70811'
  is: empty
  says: guardian 14 of set 7 has no code
  for:
  - notes
- id: g15
  code: '0xae565927bb8db25cd8bf3e7bb663d70023e4ea78'
  is: empty
  says: guardian 15 of set 7 has no code
  for:
  - notes
- id: g16
  code: '0x3f851ad586a47cef8d04748f33ab0d71395f06b4'
  is: empty
  says: guardian 16 of set 7 has no code
  for:
  - notes
- id: g17
  code: '0x178e21ad2e77ae06711549cfbb1f9c7a9d8096e8'
  is: empty
  says: guardian 17 of set 7 has no code
  for:
  - notes
- id: g18
  code: '0x7899ceab1dc961dae9defdb7a4f521269a5448fc'
  is: empty
  says: guardian 18 of set 7 has no code
  for:
  - notes
- id: g19
  code: '0x61d9800f9fcb4160fb0c6cf3a0902592bac2b434'
  is: empty
  says: guardian 19 of set 7 has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-302e8608, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Clovis Wormhole executor adapter: delivers messages only after 13 of guardian set 7''s 19 keys sign
    with ECDSA (no ERC-1271 path); a guardian moved to real code stops counting until Wormhole installs a new set.
    Moved from PQ-19 to PQ-17 rotate-signer-before-migrating, INFORMATIONAL (was LOW). Reader correction: reworded
    the action to ask Wormhole to replace a guardian''s key in a new guardian set before that guardian''s account
    takes code. Refuter agreed.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok at the block; the card's signer, setter and pattern match the source and state; INFORMATIONAL migration notice"
  claims: "172c174d1f086ed5f9e9402da983784fbed26516b6cc0b68b4c750d9987486ad"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: executeVAAv1 needs 13 of 19 ECDSA guardian signatures against set 7, all keys plain accounts; the core bridge rotates sets on a governance VAA"
  claims: "172c174d1f086ed5f9e9402da983784fbed26516b6cc0b68b4c750d9987486ad"
related: []
---

## What happens

This Clovis adapter passes cross-chain messages to its controller only when 13 of Wormhole's 19 guardian keys sign them with ECDSA. A guardian whose account takes real code stops counting until Wormhole replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x302e8608f1e64af7b5f49bcbcd03f5ae22fa5ebe#code) recovers each guardian signature with ecrecover against Wormhole's current set and needs 13 of 19.
- Wormhole's [core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) installs a new guardian set on a governance message the guardians sign.
- Its [controller](https://etherscan.io/address/0xcbb2331d9a56263d5431980d1d9abfa08517cf50#code) lists this adapter among the six bridges it accepts messages from for chain 8453.

## Reviewer notes

### Mechanism

executeVAAv1 (Wormhole SDK Integration.sol 232-242) calls CoreBridgeLib.decodeAndVerifyVaaCd with the immutable core bridge 0x98f3c9e6. It reads the VAA's guardian set from the core bridge (getGuardiansOrLatest, CoreBridge.sol 313-325; an expired set falls back to the current one), requires n*2/3+1 signatures (lines 53-54) and, per signature, ecrecover must equal the guardian at its index (_failsVerification, lines 340-357); there is no ERC-1271 branch. The adapter then checks the peer and replay and forwards the payload to the Clovis CrossMessageController (BaseBridgeAdapter 314-341), which counts confirmations from several adapters toward a preset quorum. Guardian set 7 (19 keys, none with code at the block) is current; the core bridge replaces it only through submitNewGuardianSet with a verified governance VAA (Governance.sol 79-111). A guardian whose account takes real code stops counting here until a new set is installed; nothing in this adapter can change the keys.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: the old root issue (a signed shortcut beside a direct call): no function delivers a message here without guardian signatures; the relayer that calls executeVAAv1 is not checked, so this is a trusted signer set, not a user's shortcut.
- Ruled out: a fixed gas amount: the recovery is Solidity ecrecover with all gas forwarded (CoreBridge.sol 340).
- Ruled out: a pending message voided by migration (rated): the guardian quorum can re-sign any undelivered body, and the controller's admin can force-resolve a stuck message (CrossMessageController.sol 350), as ruled for the Wormhole v1 bridge.
- Ruled out: the state at the block: no guardian of set 7 has code (checks g1-g19); the adapter is operational and listed by its controller.
- Ruled out: the controller can drop this adapter (removeBridgeAdapter, MBA_ADMIN_ROLE, CrossMessageController.sol 229), but who holds that role was not read (the access control is not enumerable), so the card does not offer it as the fix.
- Ruled out: copies: the dossier names no copy address; the rest of the six-address family was not examined.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for #6132. Holds.

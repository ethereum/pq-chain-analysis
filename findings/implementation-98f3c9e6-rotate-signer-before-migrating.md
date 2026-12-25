---
id: implementation-98f3c9e6-rotate-signer-before-migrating
format: 2
title: Wormhole's verifier stops passing messages if seven guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' money locks for good; only the guardians can change the keys first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  name: Implementation
  project: wormhole
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b#code
  proxy_of: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: Install a new guardian set, signed by 13 guardians, before any guardian's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: each guardian signature is recovered with ecrecover and must give the guardian at its index
  for:
  - what
  - evidence-1
  - justification
- id: quorum-src
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 175
  has: return ((numGuardians * 2) / 3) + 1;
  says: a message needs two thirds of the guardians plus one
  for:
  - what
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - evidence-1
  - action
  - justification
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: the current guardian set is set 8
  for:
  - evidence-1
  - action
- id: set8
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - '8'
  is:
  - - '0x5893b5a76c3f739645648885bdccc06cd70a3cd3'
    - '0xff6cb952589bde862c25ef4392132fb9d4a42157'
    - '0x114de8460193bdf3a2fcf81f86a09765f4762fd1'
    - '0x107a0086b32d7a0977926a205131d8731d39cbeb'
    - '0x8c82b2fd82faed2711d59af0f2499d16e726f6b2'
    - '0xd6f87b891281c60ca7bfa29f6e0841ccc44bea47'
    - '0x938f104aeb5581293216ce97d771e0cb721221b1'
    - '0xf3ea0ad4ffb5a178ae4ebc21861651b25bdcbb91'
    - '0x9d16870160e703324d057c3361c34c5befba2c34'
    - '0x000ac0076727b35fbea2dac28fee5ccb0fea768e'
    - '0xfcdfb20f61b97344b2f96cf5c27054641349dbbf'
    - '0x9f7b6d72f80eb007ed4d2171cd3845beb8c095d1'
    - '0xd2cc37a4dc036a8d232b48f62cdd4731412f4890'
    - '0xda798f6896a3331f64b48c12d1d57fd9cbe70811'
    - '0x19f2632345169199706289289ca794b14b30fd26'
    - '0x3f851ad586a47cef8d04748f33ab0d71395f06b4'
    - '0x178e21ad2e77ae06711549cfbb1f9c7a9d8096e8'
    - '0x7899ceab1dc961dae9defdb7a4f521269a5448fc'
    - '0x61d9800f9fcb4160fb0c6cf3a0902592bac2b434'
  - '0'
  says: set 8 has 19 guardians and no expiration time
  for:
  - what
  - evidence-1
  - justification
- id: set7
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getGuardianSet(uint32)((address[],uint32))
  args:
  - '7'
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
  - '1797636227'
  says: set 7 expires at timestamp 1797636227, about 1.7 hours after the block (timestamp 1797630215)
  for:
  - notes
- id: expired-src
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  lines:
  - 44
  - 45
  has: guardian set has expired
  says: a set other than the current one counts only until its expiration time
  for:
  - notes
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: a new guardian set is installed only from a governance message
  for:
  - evidence-2
  - action
  - justification
  - what
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for:
  - evidence-2
  - action
  - justification
  - what
- id: expire
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Setters.sol
  line: 14
  has: _state.guardianSets[index].expirationTime = uint32(block.timestamp) + 86400;
  says: the replaced set expires 86,400 seconds after a new one is installed
  for:
  - notes
- id: upgrade
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 27
  - 48
  has: upgradeImplementation(upgrade.newContract);
  says: the code is upgraded only by a governance message the same guardians sign
  for:
  - evidence-2
  - what
  - upgradeable
- id: admin
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is empty; the proxy has no admin outside the governance messages
  for:
  - notes
- id: project
  source: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  file: /home/name/Desktop/jump/wormhole/ethereum/contracts/Wormhole.sol
  line: 8
  has: contract Wormhole is ERC1967Proxy {
  says: the proxy's verified source names it Wormhole
  for:
  - project
- id: direct
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  data: '0x6606b4e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003a01000000080000000000000000000100000000000000000000000000000000000000000000000000000000000000040000000000000001010000000000000000'
  from: '0x5893b5a76c3f739645648885bdccc06cd70a3cd3'
  reverts_with: no quorum
  says: a guardian sending a set change itself, without signatures, is refused
  for:
  - evidence-1
  - what
- id: set8tx
  tx: '0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc'
  to: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  ok: true
  says: set 8 was installed by a submitNewGuardianSet in block 26,653,327 sent by 0x4fc070292253ae17fc91d12099b6521e22877bc8,
    not a guardian
  for:
  - evidence-2
  - justification
- id: tb-core
  call: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: Wormhole's token bridge uses this contract as its verifier
  for:
  - what
  - evidence-3
- id: tb-verify
  source: '0x381752f5458282d317d12c30d2bd4d6e1fd8841e'
  file: /contracts/bridge/Bridge.sol
  lines:
  - 495
  - 496
  has: wormhole().parseAndVerifyVM(encodedVm);
  says: the token bridge pays out a transfer only after this contract verifies the message
  for:
  - what
  - evidence-3
- id: tb-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  is: '7785772620541'
  says: the token bridge holds 7,785,772.62 USDC
  for:
  - evidence-3
- id: tb-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  is: '53490075132160000000000'
  says: the token bridge holds 53,490.08 WETH
  for:
  - evidence-3
- id: tb-tx
  tx: '0xab10aca7714259dd97851795bd1adc0b810797ce5c3b1173743bc887e8af2bef'
  to: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  ok: true
  says: a completeTransfer on the token bridge in block 26,659,965 succeeded
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account vouches in the same transaction
  for:
  - what
  - justification
- id: c1
  code: '0x5893b5a76c3f739645648885bdccc06cd70a3cd3'
  is: empty
  says: guardian 0x5893b5a76c3f739645648885bdccc06cd70a3cd3 has no code
  for:
  - evidence-1
- id: c2
  code: '0xff6cb952589bde862c25ef4392132fb9d4a42157'
  is: empty
  says: guardian 0xff6cb952589bde862c25ef4392132fb9d4a42157 has no code
  for:
  - evidence-1
- id: c3
  code: '0x114de8460193bdf3a2fcf81f86a09765f4762fd1'
  is: empty
  says: guardian 0x114de8460193bdf3a2fcf81f86a09765f4762fd1 has no code
  for:
  - evidence-1
- id: c4
  code: '0x107a0086b32d7a0977926a205131d8731d39cbeb'
  is: empty
  says: guardian 0x107a0086b32d7a0977926a205131d8731d39cbeb has no code
  for:
  - evidence-1
- id: c5
  code: '0x8c82b2fd82faed2711d59af0f2499d16e726f6b2'
  is: empty
  says: guardian 0x8c82b2fd82faed2711d59af0f2499d16e726f6b2 has no code
  for:
  - evidence-1
- id: c6
  code: '0xd6f87b891281c60ca7bfa29f6e0841ccc44bea47'
  is: empty
  says: guardian 0xd6f87b891281c60ca7bfa29f6e0841ccc44bea47 has no code
  for:
  - evidence-1
- id: c7
  code: '0x938f104aeb5581293216ce97d771e0cb721221b1'
  is: empty
  says: guardian 0x938f104aeb5581293216ce97d771e0cb721221b1 has no code
  for:
  - evidence-1
- id: c8
  code: '0xf3ea0ad4ffb5a178ae4ebc21861651b25bdcbb91'
  is: empty
  says: guardian 0xf3ea0ad4ffb5a178ae4ebc21861651b25bdcbb91 has no code
  for:
  - evidence-1
- id: c9
  code: '0x9d16870160e703324d057c3361c34c5befba2c34'
  is: empty
  says: guardian 0x9d16870160e703324d057c3361c34c5befba2c34 has no code
  for:
  - evidence-1
- id: c10
  code: '0x000ac0076727b35fbea2dac28fee5ccb0fea768e'
  is: empty
  says: guardian 0x000ac0076727b35fbea2dac28fee5ccb0fea768e has no code
  for:
  - evidence-1
- id: c11
  code: '0xfcdfb20f61b97344b2f96cf5c27054641349dbbf'
  is: empty
  says: guardian 0xfcdfb20f61b97344b2f96cf5c27054641349dbbf has no code
  for:
  - evidence-1
- id: c12
  code: '0x9f7b6d72f80eb007ed4d2171cd3845beb8c095d1'
  is: empty
  says: guardian 0x9f7b6d72f80eb007ed4d2171cd3845beb8c095d1 has no code
  for:
  - evidence-1
- id: c13
  code: '0xd2cc37a4dc036a8d232b48f62cdd4731412f4890'
  is: empty
  says: guardian 0xd2cc37a4dc036a8d232b48f62cdd4731412f4890 has no code
  for:
  - evidence-1
- id: c14
  code: '0xda798f6896a3331f64b48c12d1d57fd9cbe70811'
  is: empty
  says: guardian 0xda798f6896a3331f64b48c12d1d57fd9cbe70811 has no code
  for:
  - evidence-1
- id: c15
  code: '0x19f2632345169199706289289ca794b14b30fd26'
  is: empty
  says: guardian 0x19f2632345169199706289289ca794b14b30fd26 has no code
  for:
  - evidence-1
- id: c16
  code: '0x3f851ad586a47cef8d04748f33ab0d71395f06b4'
  is: empty
  says: guardian 0x3f851ad586a47cef8d04748f33ab0d71395f06b4 has no code
  for:
  - evidence-1
- id: c17
  code: '0x178e21ad2e77ae06711549cfbb1f9c7a9d8096e8'
  is: empty
  says: guardian 0x178e21ad2e77ae06711549cfbb1f9c7a9d8096e8 has no code
  for:
  - evidence-1
- id: c18
  code: '0x7899ceab1dc961dae9defdb7a4f521269a5448fc'
  is: empty
  says: guardian 0x7899ceab1dc961dae9defdb7a4f521269a5448fc has no code
  for:
  - evidence-1
- id: c19
  code: '0x61d9800f9fcb4160fb0c6cf3a0902592bac2b434'
  is: empty
  says: guardian 0x61d9800f9fcb4160fb0c6cf3a0902592bac2b434 has no code
  for:
  - evidence-1
sources:
- who: skylenet:T-01a28dd5-ce9a-776e-a076-369119958316, Anthropic Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: quorum() gives 13 of 19, ecdsa recovers each signature to the guardian at its index (Messages.sol:93,175), sets and upgrades change only by signed governance (Governance.sol:79,197), relayers submit, no ERC-1271 branch."
  claims: "b84fe8e0f2531d296f0e3e2032f379cd76c9a43a05a332b10cb96677505373d9"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time. The checks were re-read at the card's block."
  claims: "88b495ef02b6416e5c43733db22b2b1d3a0d7501cae4c3ec2baee5ef64f9a949"
related:
- bridgeimplementation-3ee18b22-rotate-signer-before-migrating
---

## What happens

Wormhole's core contract passes a message when 13 of its 19 guardians sign it with ECDSA; relayers submit it, and the token bridge pays out on it. A guardian whose account takes real code recovers nothing here, and a new set or an upgrade needs the same signatures, so seven such guardians end it.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) needs ECDSA signatures from 13 of the 19 guardians of set 8, none with code; a guardian sending a set change alone is refused.
- [submitNewGuardianSet](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) and upgrades take only messages the current set signed; [set 8](https://etherscan.io/tx/0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc) was sent by a relayer.
- The [token bridge](https://etherscan.io/address/0x3ee18b2214aff97000d974cf647e7c347e8fa585) pays out only on messages verified here and holds 7.79M USDC and 53,490 WETH.

## Reviewer notes

### Mechanism

parseAndVerifyVM and verifyVM (Messages.sol 16-66) take the set the message names: it must have keys and be current or not yet expired (44-45); 13 signatures for 19 keys (175); each, in ascending index order, must ecrecover to the guardian at its index (93), else the message is invalid. There is no ERC-1271 or code branch. Consumers (the token bridge's _completeTransfer, Bridge.sol 495-496) call it and revert on an invalid answer. submitNewGuardianSet (Governance.sol 79-115) and submitContractUpgrade (27-48) accept only a governance message that verifyVM passes and the current set signed (197-199); the old set then expires after 86,400 seconds (Setters.sol 14). These functions have no sender restriction: relayers deliver what the guardians signed off chain, so a guardian's code never runs in that transaction to vouch, and warming does not help. With seven of the 19 guardians holding real code, 12 remain, below 13: no transfer, set change or upgrade passes again, and what the token bridge holds stays. The message hash covers only the body, so another guardian can sign a pending body instead of one that migrated.

### Checks

- Header facts at block 26,660,000; the proxy's admin slot is empty and upgrades run only through a signed governance message.
- Guardian set 8 was installed in block 26,653,327 by a sender that is not a guardian; set 7 still counts until timestamp 1797636227, about 1.7 hours after the block.
- All 19 guardians of set 8 have no code at the block.
- A guardian calling submitNewGuardianSet with a message that carries no signatures reverts with no quorum.
- The token bridge names this contract as its verifier and verifies every payout through it; its own upgrades go through the same verification (BridgeGovernance.sol 79-80).
- Ruled out: a break with nobody migrating: the core passes all remaining gas to ecrecover.
- Not read: the other consumers of this verifier (NFT bridge, NTT managers, CCTP integration, relayers' contracts).

### History

- 2026-12-19: filed for the bridge-verifier discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-19: review set whose to users (held: misdirected transfers) and named the token bridge card in related.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only Wormhole's guardians, who govern this contract by signature, can change their set or upgrade it in time.

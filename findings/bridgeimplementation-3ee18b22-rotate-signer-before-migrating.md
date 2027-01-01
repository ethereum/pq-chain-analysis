---
id: bridgeimplementation-3ee18b22-rotate-signer-before-migrating
format: 2
title: Wormhole token bridge payouts stop if seven guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, users' money locks for good; only the guardians can change the keys first."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  name: BridgeImplementation
  project: wormhole
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x3ee18b2214aff97000d974cf647e7c347e8fa585#code
  proxy_of: '0x381752f5458282d317d12c30d2bd4d6e1fd8841e'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: null
value:
  usd: 231361462
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: Install a new Wormhole guardian set, signed by 13 guardians, before any guardian's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0x381752f5458282d317d12c30d2bd4d6e1fd8841e'
  file: /contracts/bridge/Bridge.sol
  lines:
  - 495
  - 496
  has: wormhole().parseAndVerifyVM(encodedVm);
  says: a transfer message is paid only after the Wormhole core verifies it
  for:
  - what
  - evidence-1
- id: payout
  source: '0x381752f5458282d317d12c30d2bd4d6e1fd8841e'
  file: /contracts/bridge/Bridge.sol
  line: 573
  has: SafeERC20.safeTransfer(transferToken, transferRecipient, transferAmount);
  says: a verified transfer pays the recipient out of the bridge's tokens
  for:
  - what
  - evidence-3
- id: core
  call: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the bridge's verifier is the Wormhole core
  for:
  - what
  - evidence-1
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
- id: expire
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Setters.sol
  line: 14
  has: _state.guardianSets[index].expirationTime = uint32(block.timestamp) + 86400;
  says: the replaced set expires 86,400 seconds after a new one is installed
  for:
  - notes
- id: upgrade
  source: '0x381752f5458282d317d12c30d2bd4d6e1fd8841e'
  file: /contracts/bridge/BridgeGovernance.sol
  lines:
  - 43
  - 47
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = verifyGovernanceVM(encodedVM);
  says: the bridge is upgraded only by a governance message
  for:
  - evidence-2
  - what
  - upgradeable
- id: gov-verify
  source: '0x381752f5458282d317d12c30d2bd4d6e1fd8841e'
  file: /contracts/bridge/BridgeGovernance.sol
  lines:
  - 79
  - 80
  has: wormhole().parseAndVerifyVM(encodedVM);
  says: a governance message to the bridge is verified by the same guardian signatures
  for:
  - evidence-2
  - what
- id: admin
  storage: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0'
  says: the EIP-1967 admin slot is empty; the proxy has no admin outside the governance messages
  for:
  - notes
- id: project
  source: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  file: /home/hhofstadt/Dev/certus/wormhole/ethereum/contracts/bridge/TokenBridge.sol
  line: 8
  has: contract TokenBridge is ERC1967Proxy {
  says: the proxy's verified source is Wormhole's TokenBridge
  for:
  - project
- id: direct
  call: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  data: '0xc68785190000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003a01000000080000000000000000000100000000000000000000000000000000000000000000000000000000000000040000000000000001010000000000000000'
  from: '0x5893b5a76c3f739645648885bdccc06cd70a3cd3'
  reverts_with: no quorum
  says: a guardian sending completeTransfer itself, without signatures, is refused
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
- id: tx
  tx: '0xab10aca7714259dd97851795bd1adc0b810797ce5c3b1173743bc887e8af2bef'
  to: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  ok: true
  says: a completeTransfer in block 26,659,965 succeeded
  for:
  - evidence-3
  - justification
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
- id: holds-rndr
  call: "0x6de037ef9ad2725eb40118bb1702ebb27e4aeb24"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3ee18b2214aff97000d974cf647e7c347e8fa585"]
  is: "458662339648970690000000000"
  says: "the token bridge holds 458.7 million RNDR"
  for: [evidence-3, notes]
- id: sends-rndr
  call: "0x6de037ef9ad2725eb40118bb1702ebb27e4aeb24"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000000000000000000000017b658741158a1ddc431400"
  from: "0x3ee18b2214aff97000d974cf647e7c347e8fa585"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the bridge can send all of them to anyone"
  for: [evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: payout runs only after wormhole().parseAndVerifyVM (Bridge.sol:495) and pays at :573; the core needs 13 of 19 recovered signatures; upgrades go through the same verification; no ERC-1271 or owner escape moves the bridge's tokens."
  claims: "cf439ca60cd7d737dfb6f4d48764d5b889c8d1dd0438d1ec69f5a47c9a764617"
- who: "siriusthemaster:reader-5514, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 39 checks re-ran ok at block 26660000 (1 written-record checks skipped): payout needs 13 of 19 guardian ECDSA signatures submitted by others, and set changes or upgrades need the same signatures."
  claims: "3710ee50755f5aab1b943caf9902e7408d69634a1d382dd9a1e257e6a6e046cb"
related:
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

Wormhole's token bridge pays out a transfer when 13 of the 19 guardians sign it with ECDSA; relayers or users submit it. A guardian whose account takes real code recovers nothing there, and a new set or an upgrade needs the same signatures, so seven such guardians lock what the bridge holds.

## Evidence

- [completeTransfer](https://etherscan.io/address/0x381752f5458282d317d12c30d2bd4d6e1fd8841e#code) pays only on 13 of the 19 guardians' ECDSA signatures, none with code; a guardian sending it alone is refused.
- [New guardians](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) and bridge upgrades need messages the current set signed; [set 8](https://etherscan.io/tx/0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc) was sent by a relayer.
- The bridge holds 458.7 million RNDR, 7.79M USDC and 53,490 WETH; a [completeTransfer](https://etherscan.io/tx/0xab10aca7714259dd97851795bd1adc0b810797ce5c3b1173743bc887e8af2bef) just before the block succeeded.

## Reviewer notes

### Mechanism

completeTransfer and its variants (Bridge.sol 443-480) run _completeTransfer (495), which asks the Wormhole core to verify the message (496) and reverts when it is invalid; a verified transfer pays the recipient from the bridge's balance (573) or mints a wrapped token. The core (Messages.sol 44-45, 93, 175 of 0x3c3d457f) needs 13 ECDSA signatures of the 19 guardians of set 8, each recovering to the guardian at its index, with no ERC-1271 or code branch. Guardian sets change only by submitNewGuardianSet on the core, signed by the current set (Governance.sol 79-115, 197-199); the bridge's own upgrade and chain registration go through the same verification (BridgeGovernance.sol 43-56, 79-80). These functions have no sender restriction: relayers deliver what the guardians signed off chain, so a guardian's code never runs in that transaction to vouch, and warming does not help. Seven guardians with real code leave 12, below 13: no payout, set change or upgrade passes again. The message hash covers only the body, so another guardian can sign a pending body instead of one that migrated.

### Checks

- Header facts at block 26,660,000; the proxy's admin slot is empty and upgrades run only through a signed governance message.
- Guardian set 8 was installed in block 26,653,327 by a sender that is not a guardian; set 7 still counts until timestamp 1797636227, about 1.7 hours after the block.
- All 19 guardians of set 8 have no code at the block.
- A guardian calling completeTransfer with a message that carries no signatures reverts with no quorum.
- Not read: the unwrap path's 2,300-gas ETH transfer to the recipient (Bridge.sol 567), a separate question.
- Ruled out: a break with nobody migrating: the core passes all remaining gas to ecrecover.
- `value.usd` leaves out tokens our tool does not price, about $540M in all; the RNDR is about $449M of it. The prices are DefiLlama's at block 26,738,500, which no check re-runs.

### History

- 2026-12-19: filed for the bridge-verifier discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-19: review set whose to users (held: users' escrowed transfers).
- 2026-12-26: INFORMATIONAL to HIGH (R4; the owner, 2026-12-26, #5325): users' funds lock, and only an upgrade the guardians vote for can change the verification; that is an upgrade path.
- 2026-12-31: the RNDR it holds, its largest token, named (#209).

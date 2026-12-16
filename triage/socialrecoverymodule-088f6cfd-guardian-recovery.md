---
id: socialrecoverymodule-088f6cfd-guardian-recovery
format: 2
title: Candide recovery module replaces a Safe's owners on guardian approvals
status: candidate
severity: MEDIUM
justification: Forging a threshold of guardian keys replaces the owners after the
  delay; each Safe's owners can disable the module.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-15
block: 26638910
contract:
  address: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  name: "SocialRecoveryModule"
  project: candide
  label:
  code: verified
  code_url: https://etherscan.io/address/0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move each guardian to a contract key verifying post-quantum signatures,
  or disable the module.
evidence_level: source
checks:
- id: sigcheck
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 116
  has: "require(SignatureChecker.isValidSignatureNow(_signer, _signHash, _signature), \"SM: Invalid guardian signature\");"
  says: a guardian's approval is an ECDSA signature, with an ERC-1271 fallback
  for:
  - what
  - evidence-1
  - justification
- id: guardian-confirm
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 129
  has: "require(isGuardian(_wallet, msg.sender), \"SM: sender not a guardian\");"
  says: a guardian can also confirm a recovery by calling the module directly
  for:
  - what
- id: schedule
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 215
  has: "uint64 executeAfter = uint64(block.timestamp + recoveryPeriod);"
  says: once the guardian threshold approves, the owner swap is scheduled for
    the recovery period later
  for:
  - what
  - justification
- id: finalize
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 226
  has: "function finalizeRecovery(address _wallet) external whenRecovery(_wallet) {"
  says: anyone finalizes the recovery once the recovery period is over
  for:
  - what
- id: swap
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 256
  has: "data: abi.encodeCall(IOwnerManager.swapOwner, (SENTINEL_OWNERS, owners[i], newOwners[i])),"
  says: finalizing swaps the Safe's owners through execTransactionFromModule
  for:
  - what
  - evidence-1
  - justification
- id: remove
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 240
  has: "data: abi.encodeCall(IOwnerManager.removeOwner, (owners[i - 1], owners[i], 1)),"
  says: finalizing removes every old owner before installing the new ones
  for:
  - what
- id: cancel
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 293
  has: "function cancelRecovery() external whenRecovery(msg.sender) {"
  says: only the wallet itself cancels an ongoing recovery
  for:
  - what
  - justification
- id: guardian-mgmt
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/storage/GuardianStorage.sol"
  line: 44
  has: "function addGuardianWithThreshold(address _guardian, uint256 _threshold) external onlyWhenModuleIsEnabled() {"
  says: the wallet's owners manage the guardians, so they can replace or drop
    them
  for:
  - action
  - justification
- id: author
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 9
  has: "/// @author CANDIDE Labs"
  says: the verified source names CANDIDE Labs as its author
  for:
  - project
- id: period
  bytecode: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  has: "93a80"
  says: the recovery period immutable is 604800 seconds, 7 days
  for:
  - what
  - notes
- id: wallet-module
  call: "0x404f52fc696ca47df4989387a97a49cc9cc4594d"
  fn: isModuleEnabled(address)(bool)
  args:
  - "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  is: true
  says: the example Safe has this module enabled
  for:
  - evidence-2
- id: wallet-guardians
  call: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  fn: getGuardians(address)(address[])
  args:
  - "0x404f52fc696ca47df4989387a97a49cc9cc4594d"
  is:
  - "0x43b570b904d4dd10f49ffdd0d82734ba93287418"
  says: the example Safe's only guardian is an externally owned account
  for:
  - evidence-2
- id: wallet-guardian-threshold
  call: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  fn: threshold(address)(uint256)
  args:
  - "0x404f52fc696ca47df4989387a97a49cc9cc4594d"
  is: 1
  says: one guardian approval is enough to schedule the example Safe's owner swap
  for:
  - evidence-2
- id: wallet-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x404f52fc696ca47df4989387a97a49cc9cc4594d"
  is: 2887898960000000000
  says: the example Safe holds 2.89 ETH
  for:
  - evidence-2
  - whose
sources:
- who: "skylenet:T-01a27b7e-342d-71e3-a1a2-b9372747cff0"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The module stores a guardian set and threshold per Safe. Guardians approve a new owner set with ECDSA signatures or an on-chain call; once the threshold approves, anyone finalizes the owner swap after the recovery period, removing every old owner. Migrating the owners keeps this guardian path.

## Evidence

- The [verified source](https://etherscan.io/address/0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2#code) checks each guardian's ECDSA signature, schedules the owner swap once the threshold approves, and lets anyone finalize it; finalizing swaps the owners through the module.
- [0x404f…594D](https://etherscan.io/address/0x404f52fc696ca47df4989387a97a49cc9cc4594d) holds 2.89 ETH, enables this module, and its single guardian, an externally owned account, replaces its owner alone.

## Reviewer notes

### Mechanism

confirmRecovery requires the caller to be a guardian (line 129); multiConfirmRecovery validates ECDSA signatures over the EIP-712 recovery hash through OpenZeppelin's SignatureChecker (line 116), which recovers with ecrecover first and falls back to ERC-1271. Once threshold guardians approve, _executeRecovery schedules the swap at block.timestamp + recoveryPeriod (line 215). finalizeRecovery (line 226) has no caller restriction: it removes every old owner (line 240) and installs the new set through swapOwner, addOwnerWithThreshold and changeThreshold via execTransactionFromModule (line 256 and following). cancelRecovery (line 293) and invalidateNonce are only callable by the wallet itself, so only the owners can cancel. Guardian management (GuardianStorage.addGuardianWithThreshold, line 44) is guarded by onlyWhenModuleIsEnabled, so the wallet's owners manage guardians through Safe transactions; a guardian change invalidates pending confirmations. The module is a singleton deployed deterministically; the recovery period is an immutable (7 days for this address, pinned by the bytecode check; the 3-day variant 0x38275826e1933303e508433dd5f289315da2541c, the 14-day variant 0x9bacd92f4687db306d7ded5d4513a51ea05df25b and one v0.2.0 instance 0xeac444e2f28469e641215f129874aff8294cafe0 are the same source with different periods; their Safes hold dust).

### Checks

- Header facts from tools/new_finding.py at block 26,638,910: not a proxy, no owner or admin, 1 address runs this code.
- Enablement count: the Safe transaction service (`api.safe.global/tx-service/eth/api/v2/modules/0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2/safes/`) lists 517 Safes that have this module enabled; across them the survey read 7.78 ETH total, the largest 0x404f52fc696ca47df4989387a97a49cc9cc4594d at 2.89 ETH. The sibling variants' counts (159 on the 3-day, 4 on the 14-day, 1 on the v0.2.0 instance) and their dust balances come from the same endpoints.
- The guardian of the example Safe was read as an externally owned account: eth_getCode returns empty for 0x43b570b904d4dd10f49ffdd0d82734ba93287418.
- Ruled out: an owner path around the module — the owners cancel (line 293) and manage guardians (GuardianStorage line 44), which is the fix, not an exposure.
- Ruled out: upgradeability — the scaffold found no EIP-1967/EIP-1822 slot and no upgrade selector; the recovery period is an immutable.
- The 517-Safe count and the balances were read through the Safe transaction service and the archive node on 2026-12-15; the archive node intermittently returned empty state for batched calls, so every count was re-read directly.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638910.

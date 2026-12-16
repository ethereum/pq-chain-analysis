---
id: safel2-404f52fc-guardian-recovery
format: 2
title: A Safe with a passkey owner keeps an EOA guardian recovery path
status: candidate
severity: MEDIUM
justification: Forging the guardian's key replaces the passkey owner after the
  delay; the owners can drop the guardian.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-15
block: 26638910
contract:
  address: "0x404f52fc696ca47df4989387a97a49cc9cc4594d"
  name: "SafeL2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x404f52fc696ca47df4989387a97a49cc9cc4594d#code
  proxy_of: "0x29fcb43b46531bca003ddc8fcb67ffe91900c762"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 4048
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Drop the guardian, or replace it with a contract key verifying
  post-quantum signatures.
evidence_level: source
checks:
- id: enabled
  call: "0x404f52fc696ca47df4989387a97a49cc9cc4594d"
  fn: isModuleEnabled(address)(bool)
  args:
  - "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  is: true
  says: the Safe enables Candide's social recovery module
  for:
  - what
  - evidence-1
- id: guardian
  call: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  fn: getGuardians(address)(address[])
  args:
  - "0x404f52fc696ca47df4989387a97a49cc9cc4594d"
  is:
  - "0x43b570b904d4dd10f49ffdd0d82734ba93287418"
  says: the module stores one guardian for this Safe
  for:
  - what
  - evidence-1
  - justification
- id: guardian-threshold
  call: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  fn: threshold(address)(uint256)
  args:
  - "0x404f52fc696ca47df4989387a97a49cc9cc4594d"
  is: 1
  says: that guardian's approval alone schedules the owner swap
  for:
  - what
  - justification
- id: swap
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 256
  has: "data: abi.encodeCall(IOwnerManager.swapOwner, (SENTINEL_OWNERS, owners[i], newOwners[i])),"
  says: the module's finalization swaps the Safe's owners
  for:
  - what
  - evidence-1
- id: schedule
  source: "0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2"
  file: "candide-contracts/contracts/modules/social_recovery/SocialRecoveryModule.sol"
  line: 215
  has: "uint64 executeAfter = uint64(block.timestamp + recoveryPeriod);"
  says: the swap runs after the recovery period
  for:
  - what
- id: owners
  call: "0x404f52fc696ca47df4989387a97a49cc9cc4594d"
  fn: getOwners()(address[])
  is:
  - "0x50fbe088477928e400498507e0a5e51acd66e33b"
  says: the Safe's owner is the contract its passkey lives in
  for:
  - what
  - notes
- id: wallet-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x404f52fc696ca47df4989387a97a49cc9cc4594d"
  is: 2887898960000000000
  says: the Safe holds 2.89 ETH
  for:
  - evidence-2
  - whose
sources:
- who: "skylenet:T-01a27b7e-342d-71e3-a1a2-b9372747cff0"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related:
- safel2-404f52fc-passkey-owner
---

## What happens

The Safe's owner is a contract verifying a passkey; the Candide recovery module it enables lets one guardian, an externally owned account, replace the owner set after a 7-day delay, and anyone finalizes. Forging the guardian's key takes the wallet; migrating the owner does not remove this path.

## Evidence

- The Safe enables [Candide's recovery module](https://etherscan.io/address/0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2#code); its one guardian, an externally owned account, alone schedules an owner swap that anyone finalizes after the recovery period.
- The [Safe](https://etherscan.io/address/0x404f52fc696ca47df4989387a97a49cc9cc4594d) holds 2.89 ETH.

## Reviewer notes

### Mechanism

The wallet is a Safe L2 (singleton 0x29fcb43b46531bca003ddc8fcb67ffe91900c762) with one owner, a contract that verifies a passkey. It enables Candide's SocialRecoveryModule 0x088f6cfd8bb1ddb1bb069ccb3fc1a98927d233f2 (7-day variant). The module stores one guardian (0x43b570b904d4dd10f49ffdd0d82734ba93287418, an externally owned account) with guardian threshold 1. That guardian signs an EIP-712 recovery hash (ECDSA, ERC-1271 fallback); once recorded, the swap is scheduled at block.timestamp + 604800 and finalizeRecovery is permissionless: it removes the passkey owner and installs the guardian's chosen owners. The wallet's owners cancel via cancelRecovery and can drop the guardian through Safe transactions (GuardianStorage).

### Checks

- Header facts from tools/new_finding.py at block 26,638,910: Safe proxy of 0x29fcb43b46531bca003ddc8fcb67ffe91900c762, value $4,048 (2.89 ETH plus priced tokens).
- The guardian was read as an externally owned account: eth_getCode returns empty for 0x43b570b904d4dd10f49ffdd0d82734ba93287418.
- Ruled out: the module's cancel path is the owners' (cancelRecovery is only callable by the wallet itself), which is the fix, not an exposure.
- Ruled out: an upgradeable proxy — the Safe's singleton is fixed at creation; the scaffold read no upgrade path.
- The passkey owner is this Safe's other exposure, filed separately as safel2-404f52fc-passkey-owner (PQ-9); this card is the guardian side authority.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638910.

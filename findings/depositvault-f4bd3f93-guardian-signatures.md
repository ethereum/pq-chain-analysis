---
id: depositvault-f4bd3f93-guardian-signatures
format: 2
title: "Sui deposit vault pays withdrawals on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged withdrawals wait out a dispute period in which the team can cancel them or move the deposits."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7"
  name: "DepositVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7#code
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
action: "Pause the vault and move deposits to the treasury once forged guardian signatures become possible."
evidence_level: source
checks:
- id: "core"
  call: "0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify"
  source: "0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7"
  file: "src/DepositVault.sol"
  line: 359
  has: "(IWormhole.VM memory vm_, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVAA);"
  says: "a withdrawal has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "pay"
  source: "0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7"
  file: "src/DepositVault.sol"
  line: 467
  has: "IERC20(w.token).safeTransfer(w.user, w.amount);"
  says: "the payout goes to the user named in the message"
  for: [what, evidence-1]
- id: "wait"
  source: "0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7"
  file: "src/DepositVault.sol"
  line: 462
  has: "if (block.timestamp < uint256(requestedAt) + disputePeriodSeconds) {"
  says: "a payout waits for the dispute period"
  for: [justification, notes]
- id: "cancel"
  source: "0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7"
  file: "src/DepositVault.sol"
  line: 497
  has: "function invalidateWithdrawal(bytes32 withdrawalId, string calldata reason) external onlyRole(COLD_ROLE) {"
  says: "the cold role can cancel a queued withdrawal"
  for: [justification, action]
- id: "treasury"
  source: "0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7"
  file: "src/DepositVault.sol"
  line: 609
  has: "function emergencyTreasuryWithdraw(address token, uint256 amount) external onlyRole(TREASURY_ROLE) {"
  says: "the treasury role can move the deposits out"
  for: [justification, action]
- id: "core-impl"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the core bridge runs implementation 0x3c3d457f"
  for: [evidence-2, notes]
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core bridge recovers each guardian signature with ecrecover"
  for: [what, evidence-2, justification]
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: 13
  says: "a message needs 13 of 19 guardian signatures"
  for: [what, evidence-2]
- id: "set-now"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: 8
  says: "guardian set 8 is current at the block"
  for: [evidence-3, notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [evidence-3, justification]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [evidence-3, justification, action]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ab11-ece8-73f9-b015-e8cbd3a15c0e, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the release or redeem path is source-checked, the consumer-side gates (pause, withdraw, upgrade or the roles) read at the block with the owner's calls passing, and the rating case under the ruling on live signers is stated"
  claims: "56d6363c7993df62d79aa2b6bb59a809be6a0a28ac0743ef3c1148481c63cc8a"
related:
- wormhole-98f3c9e6-guardian-signatures
- depositvault-f4bd3f93-rotate-signer-before-migrating
---

## What happens

This vault holds users' deposits for a Sui application and pays a withdrawal when a Wormhole message names it. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can queue withdrawals of everything the vault holds.

## Evidence

- [submitWithdrawalVAA](https://etherscan.io/address/0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7#code) has Wormhole's core bridge verify a message, then queues a payout to the user the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

submitWithdrawalVAA calls wormhole.parseAndVerifyVM, checks the Sui emitter and stores the withdrawal. After the dispute period anyone finalizes it and the vault pays. Within that period the cold role can invalidate it, the lockers can pause the vault, and the treasury role can move the tokens out. The core bridge's address is fixed at construction. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). The vault's roles (the cold role's invalidation, the lockers' pause, the treasury's withdrawal) stop the service or move deposits out but change no check. Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification.

### Checks

- eth_getCode at block 26,700,000: 15,562 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xf4bd3f93cc1acc9ca6a1e18000089c65ecbf4cb7: verified, name DepositVault
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the dispute period stopping a theft by itself: someone has to act within it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; MEDIUM kept (exposure rubric, step 3).

---
id: contract-bc51bbb3-guardian-signatures
format: 2
title: "Yield withdrawals follow forgeable Wormhole signatures"
status: confirmed
severity: CRITICAL
justification: "Forged guardian signatures approve withdrawals of the pooled USDC; the yield contract can't name another verifier."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xbc51bbb31d822fa793ec795d922a464e4e2483dc"
  name:
  project:
  label:
  code: decompiled
  code_url: code/080a7033e85e148417dbf9e60a208bcf32c2371f2af1e703cc3b550b9c141dda.sol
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
action: "Withdraw every deposit while the guardians' keys can't be forged, then move to a contract with a post-quantum check."
evidence_level: source
checks:
- id: "core"
  call: "0xbc51bbb31d822fa793ec795d922a464e4e2483dc"
  fn: "wormholeCore()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "calls-core"
  bytecode: "0xbc51bbb31d822fa793ec795d922a464e4e2483dc"
  has: "0x607ec5ef"
  says: "the code calls the core bridge's parseAndVerifyVM"
  for: [what, evidence-1, justification]
- id: "verify-fn"
  selector: "0xbc51bbb31d822fa793ec795d922a464e4e2483dc"
  fn: "verifyAndConsumeMessage((bytes32,bytes32,address,uint32,bytes32,bytes32,bytes32,bytes32,bytes32,uint32,bytes32,bytes32,bytes32,bytes32,uint256,uint256,uint256,uint64,uint64,bytes32,bool),bytes)"
  says: "the yield contract asks this function"
  for: [evidence-1, notes]
- id: "real-tx"
  tx: "0x1d83d5d92ddb077ad6d0a59e35048a3a63b4cd14845eb146acbe3bae667a18a1"
  to: "0xb86f060b5f7b51c0a62a72292d1e9a18385dea55"
  ok: true
  says: "the yield contract made a real withdrawal after a guardian-signed message"
  for: [what, evidence-1, notes]
- id: "real-pay"
  logs: "0x98c23e9d8f34fefb1b7bd6a91b7ff122f4e16f5c"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000055cc77eb2a92df51ea7dc4c0585773c6de3ddfd4"]
  from: 25569328
  to: 25569328
  min: 1
  says: "the same transaction burned the Aave position behind it"
  for: [what, evidence-1, notes]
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
  for: [notes]
- id: "set-before"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  at: 26600000
  is: 7
  says: "set 7 was current 100,000 blocks earlier, so the guardians still sign and replace their set"
  for: [notes]
- id: "rotate"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set is installed by a governance message"
  for: [notes]
- id: "current-only"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "only the current guardian set signs that message"
  for: [notes]
- id: "verifier-is"
  call: "0xb86f060b5f7b51c0a62a72292d1e9a18385dea55"
  fn: "withdrawalVerifier()(address)"
  is: "0xbc51bbb31d822fa793ec795d922a464e4e2483dc"
  says: "the yield contract asks this verifier"
  for: [evidence-3, justification, notes]
- id: "verifier-fixed"
  bytecode: "0xb86f060b5f7b51c0a62a72292d1e9a18385dea55"
  has: "0xbc51bbb31d822fa793ec795d922a464e4e2483dc"
  says: "this verifier's address is part of the yield contract's code"
  for: [action, evidence-3, justification, notes]
- id: "no-exit"
  call: "0xb86f060b5f7b51c0a62a72292d1e9a18385dea55"
  data: "0x574f48d6b798d7a095ad809551aa11f68310959973994b1350d87bd7ff098da39d34761c00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6d0c8d799c4e041ea45e02e456a36a360f3bc142"
  reverts_with: "0xfeb2c7a9"
  at: 25569238
  says: "a position's own owner can't withdraw it without a guardian-signed message: VerifiedWithdrawalRequired()"
  for: [action, evidence-3, justification, notes]
- id: "no-exit-other"
  call: "0xb86f060b5f7b51c0a62a72292d1e9a18385dea55"
  data: "0x574f48d6b798d7a095ad809551aa11f68310959973994b1350d87bd7ff098da39d34761c00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000d00d"
  reverts_with: "0x23019e67"
  at: 25569238
  says: "another account is refused earlier, so the first call came from the position owner: NotController()"
  for: [notes]
- id: "no-verifier-setter"
  selector: "0xb86f060b5f7b51c0a62a72292d1e9a18385dea55"
  fn: "setWithdrawalVerifier(address)"
  absent: true
  says: "the yield contract has no setter for the verifier"
  for: [notes]
- id: "no-setter"
  selector: "0xbc51bbb31d822fa793ec795d922a464e4e2483dc"
  fn: "setWormhole(address)"
  absent: true
  says: "no function sets another Wormhole address"
  for: [notes]
- id: "no-upgrade"
  selector: "0xbc51bbb31d822fa793ec795d922a464e4e2483dc"
  fn: "upgradeTo(address)"
  absent: true
  says: "the contract has no upgradeTo"
  for: [notes]
- id: "no-upgrade2"
  selector: "0xbc51bbb31d822fa793ec795d922a464e4e2483dc"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the contract has no upgradeToAndCall"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: the relay or mint path is source or decompile checked, the consumer has no switch away from the core verifier, and the rating case under the ruling on live signers is stated with the card's checks"
  claims: "935381aa17a04556e0fdeadac74c66de5d33dddc1eaf7364c2942c6339d62374"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled verifyAndConsumeMessage has the fixed Wormhole core verify a message; the yield contract fixes this verifier in code, releases USDC on the message, and refuses a position owner without one."
  claims: "d8aa67804e08cab139bea460275380b988628f65e14119908fa859f53448d6f5"
related:
- wormhole-98f3c9e6-guardian-signatures
- contract-bc51bbb3-rotate-signer-before-migrating
---

## What happens

This verifier tells a yield contract that a withdrawal was approved on another chain, and that contract then takes USDC out of Aave and sends it on. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can approve withdrawals.

## Evidence

- [verifyAndConsumeMessage](code/080a7033e85e148417dbf9e60a208bcf32c2371f2af1e703cc3b550b9c141dda.sol) has Wormhole's core bridge verify a message; the [yield contract](https://etherscan.io/address/0xb86f060b5f7b51c0a62a72292d1e9a18385dea55) then releases the USDC it names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The [yield contract](https://etherscan.io/address/0xb86f060b5f7b51c0a62a72292d1e9a18385dea55#code) has this verifier fixed in its code, and refuses a depositor from another chain who asks for the money without a guardian-signed message.

## Reviewer notes

### Mechanism

Decompiled code. executeVerifiedWithdrawal on the yield contract calls verifyAndConsumeMessage here, which has the core bridge verify the message and compares it with the withdrawal. In the transaction cited in the checks the yield contract then withdrew USDC from Aave and bridged it through Circle. No function of this verifier changes the core bridge's address. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover.

### Checks

- eth_getCode at block 26,700,000: 4,732 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xbc51bbb31d822fa793ec795d922a464e4e2483dc: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: this verifier holding money: the yield contract does.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Who can fix it: the yield contract carries this verifier's address in its code, and its decompiled owner functions only unpause it and hand over the role; a guardian account can pause it. A depositor from another chain can't leave alone: withdrawAndReturn, called by the position's owner at a block when the position was open, reverts with VerifiedWithdrawalRequired(). The deposits therefore leave only on a guardian-signed message. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; severity kept.
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25): nothing on this contract's own side can change the check, and the Wormhole guardians' keys are no longer counted as its fix.

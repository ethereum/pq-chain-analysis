---
id: galntpool-33a48e64-guardian-signatures
format: 2
title: "Gallant bridge pool pays USDC out on forgeable Wormhole signatures"
status: confirmed
severity: MEDIUM
justification: "Forged guardian signatures empty the pool; the owner can upgrade it, and the guardians can change their keys."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4"
  name: "GalntPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4#code
  proxy_of: "0xc5174fc20aedd142b6615ad41cd2e018b4f35ac6"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc94e526b2d597702c8fc10dabf7aaacaf89c2d49"
value:
  usd: 31
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Prepare an upgrade to a post-quantum check, and pause it until Wormhole's guardians hold post-quantum keys."
evidence_level: source
checks:
- id: "core"
  call: "0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract's verifier is Wormhole's core bridge"
  for: [what, evidence-1]
- id: "verify"
  source: "0xc5174fc20aedd142b6615ad41cd2e018b4f35ac6"
  file: "contracts/GallantPool.sol"
  line: 194
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVM);"
  says: "unlockToken has the core bridge verify the message"
  for: [what, evidence-1, justification]
- id: "unlock-fn"
  source: "0xc5174fc20aedd142b6615ad41cd2e018b4f35ac6"
  file: "contracts/GallantPool.sol"
  line: 193
  has: "function unlockToken(bytes memory encodedVM) external {"
  says: "anyone may submit the message"
  for: [evidence-1, notes]
- id: "real-pay"
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000033a48e64e4c7163ccbb78ade0a0a4a28e91cade4"]
  from: 20300473
  to: 20300473
  min: 1
  says: "a real message paid USDC out of the pool"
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
- id: "proxy-admin"
  storage: "0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000c94e526b2d597702c8fc10dabf7aaacaf89c2d49"
  says: "the proxy's admin contract is 0xc94e…2d49"
  for: [justification, action, notes, upgradeable]
- id: "upgrader"
  call: "0xc94e526b2d597702c8fc10dabf7aaacaf89c2d49"
  fn: "owner()(address)"
  is: "0xd937666c647b2723a5b000e9ee1d461ff3dbee70"
  says: "the admin contract's owner is 0xd937…ee70"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade"
  call: "0xc94e526b2d597702c8fc10dabf7aaacaf89c2d49"
  data: "0x99a88ec400000000000000000000000033a48e64e4c7163ccbb78ade0a0a4a28e91cade4000000000000000000000000c5174fc20aedd142b6615ad41cd2e018b4f35ac6"
  from: "0xd937666c647b2723a5b000e9ee1d461ff3dbee70"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xd937…ee70 calls the admin contract"
  for: [justification, action, notes, upgradeable]
- id: "do-upgrade-other"
  call: "0xc94e526b2d597702c8fc10dabf7aaacaf89c2d49"
  data: "0x99a88ec400000000000000000000000033a48e64e4c7163ccbb78ade0a0a4a28e91cade4000000000000000000000000c5174fc20aedd142b6615ad41cd2e018b4f35ac6"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [justification, action, notes, upgradeable]
- id: "admin"
  storage: "0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000c94e526b2d597702c8fc10dabf7aaacaf89c2d49"
  says: "the proxy admin can upgrade the implementation"
  for: [upgradeable, admin]
- id: "balance-0"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4"]
  is: "30512312"
  says: "the contract holds this USDC balance"
  for: [whose]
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
  claims: "22535cc162ce0b4f564d1aea2f32127fd157e8994077a30f7e490b78006d5f42"
related:
- wormhole-98f3c9e6-guardian-signatures
- galntpool-33a48e64-rotate-signer-before-migrating
---

## What happens

This pool holds liquidity providers' USDC and pays it to the recipient named in a Wormhole message. Wormhole accepts ECDSA signatures from 13 of 19 guardians. A quantum attacker who derives 13 guardian keys can take the pool's USDC and mint itself pool shares.

## Evidence

- [unlockToken](https://etherscan.io/address/0xc5174fc20aedd142b6615ad41cd2e018b4f35ac6#code) has Wormhole's core bridge verify a message, then pays USDC to the recipient the message names.
- [Wormhole's core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ECDSA and needs 13 of the 19 current guardians.
- The guardians [install a new set](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) by a message the current set signs; guardian set 8 has replaced set 7.

## Reviewer notes

### Mechanism

unlockToken calls wormhole.parseAndVerifyVM, checks the emitter and the pool address, and pays up to the pool's liquidity to the recipient. redeemLiquidityRemote mints pool shares on such a message. The core bridge's address has no setter. The core bridge accepts a message on 13 of the 19 current guardians' signatures, each recovered with ecrecover. The guardians replace their set by a message the current set signs, so the lasting fix sits there: post-quantum guardian keys, checked by an upgraded core bridge (see its card). Rated MEDIUM (exposure rubric, step 3): the fix is the guardians' key rotation, several parties acting; by the ruling on live signers, the signers are Wormhole's guardians, whose governance can change both the keys and, through the core, the verification, so the pool does not depend on them moving it.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xc5174fc20aedd142b6615ad41cd2e018b4f35ac6
- EIP-1967 admin slot at block 26,700,000: 0xc94e526b2d597702c8fc10dabf7aaacaf89c2d49
- Sourcify for 0x33a48e64e4c7163ccbb78ade0a0a4a28e91cade4: verified, name TransparentUpgradeableProxy
- Sourcify for 0xc5174fc20aedd142b6615ad41cd2e018b4f35ac6: verified, name GalntPool
- value at block 26,700,000: 0.00 ETH + 1 priced token = $31
- Ruled out: the liquidity check limiting the loss to less than the pool: it allows all of it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by a second reader: the fix and the case under the ruling on live signers stated with the checks the card has; MEDIUM kept (exposure rubric, step 3).

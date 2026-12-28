---
id: swiftsource-5bd484dd-signer-quorum
format: 2
title: "Swap source contract refunds orders on forgeable Wormhole guardian signatures"
status: confirmed
severity: CRITICAL
justification: "Forged guardian signatures release every open deposit; Mayan can pause new orders, but can't change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  name: "SwiftSource"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5bd484dde8db2f79782edbc76f0c3c405d1ff350#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 684
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pause new orders, close the open ones, and move to a contract that checks post-quantum signatures."
evidence_level: source
checks:
- id: "core"
  call: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  fn: "wormhole()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "the contract reads Wormhole core as its verifier"
  for:
  - what
  - evidence-1
- id: "verify"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "src/swift/SwiftSource.sol"
  line: 259
  has: "(vm, valid,reason) = wormhole.parseAndVerifyVM(encodedVm);"
  says: "the contract accepts a message only after Wormhole verifies its guardian signatures"
  for:
  - what
  - evidence-1
  - justification
- id: "immutable"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "src/swift/SwiftSource.sol"
  line: 30
  has: "IWormhole public immutable wormhole;"
  says: "the Wormhole verifier is fixed at construction"
  for:
  - evidence-3
  - justification
- id: "no-setter"
  selector: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  fn: "setWormhole(address)"
  absent: true
  says: "there is no external Wormhole setter"
  for:
  - evidence-3
- id: "ecdsa"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Messages.sol"
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: "the core recovers each guardian signature with ecrecover"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: "quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "19 guardians need 13 signatures"
  for:
  - what
  - evidence-2
- id: "idx"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: "8"
  says: "the current guardian set is set 8"
  for:
  - notes
- id: "balance-0"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"]
  is: "649525280"
  says: "the contract holds this USDC balance"
  for:
  - what
  - whose
- id: "balance-1"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"]
  is: "21979302483198922"
  says: "the contract holds this WETH balance"
  for:
  - what
  - whose
- id: "core-proxy"
  storage: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  says: "the Wormhole core is a proxy of the implementation 0x3c3d457f"
  for:
  - notes
- id: "core-upgrade"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "/contracts/Governance.sol"
  line: 27
  has: "function submitContractUpgrade(bytes memory _vm) public {"
  says: "the core upgrades on a governance message its guardians sign"
  for:
  - notes
  - justification
- id: "lock-in"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "src/swift/SwiftSource.sol"
  line: 87
  has: "amountIn = pullTokensFrom(tokenIn, amountIn, msg.sender);"
  says: "an order locks its trader's tokens in the contract"
  for:
  - whose
- id: "fees-out"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "src/swift/SwiftSource.sol"
  line: 242
  has: "try IERC20(tokenIn).transfer(address(feeManager), totalFee) {} catch {}"
  says: "fees leave for the fee manager when an order unlocks, so what stays is locked orders"
  for:
  - whose
- id: "unlock-pays"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "src/swift/SwiftSource.sol"
  line: 245
  has: "IERC20(tokenIn).safeTransfer(receiver, deNormalizeAmount(netAmount, decimals));"
  says: "an unlock pays the order's tokens to the receiver the message names"
  for:
  - what
  - notes
- id: "not-paused"
  call: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused; the flag gates only new orders"
  for:
  - notes
- id: "refund-core"
  call: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  fn: "refundVerifier()(address)"
  is: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  says: "fast refunds use the same Wormhole core"
  for:
  - notes
- id: "refund-setter"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "src/swift/SwiftSource.sol"
  line: 417
  has: "function setRefundVerifier(bytes memory encodedVm) public {"
  says: "the refund verifier can be replaced on a Wormhole message; the unlock verifier cannot"
  for:
  - notes
- id: "fixed-core"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "SwiftSource.sol"
  line: 30
  has: "IWormhole public immutable wormhole;"
  says: "the core bridge address is fixed at construction"
  for: [evidence-3, justification, notes]
- id: "pause-orders"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "SwiftSource.sol"
  line: 79
  has: "if (paused) {"
  says: "a pause is checked when an order is created"
  for: [evidence-3, notes, justification]
- id: "refund-message"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "SwiftSource.sol"
  line: 259
  has: "wormhole.parseAndVerifyVM(encodedVm);"
  says: "a refund needs a verified message too"
  for: [evidence-3, notes]
- id: "rescue-message"
  source: "0x5bd484dde8db2f79782edbc76f0c3c405d1ff350"
  file: "SwiftSource.sol"
  line: 386
  has: "IWormhole(wormhole).parseAndVerifyVM(encodedVm);"
  says: "the guardian account's rescue needs a verified message too"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa0c-fe38-727a-b2a4-cbbf3fbd287f, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock paths verify through the immutable Wormhole core (13 of 19 ecrecover'd guardians) and pay CREATED orders to the named receiver; pause gates only new orders"
  claims: "97a2a5fd4aa63398159e4040ba71f42c09ae6cccc6b5d2e64973a353e8923a18"
- who: "skylenet:T-01a2adcf-94dd-72d5-8900-c1788eb7eab9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source fixes the Wormhole core, pauses only new orders, and requires a verified message to unlock, refund or rescue, so a forged quorum takes open deposits and users cannot exit."
  claims: "9dbaec4d543fe7198adc72bc505db245da447bd2d7823986733dff24aef6198f"
related:
- swiftsource-5bd484dd-rotate-signer-before-migrating
---

## What happens

This contract locks the tokens of users' cross-chain swap orders. It releases or refunds them on a Wormhole message, which needs ECDSA signatures of 13 of 19 guardians. A quantum attacker who derives 13 keys can release locked orders to itself.

## Evidence

- [The contract](https://etherscan.io/address/0x5bd484dde8db2f79782edbc76f0c3c405d1ff350#code) acts on a message only after the Wormhole core verifies it.
- [The core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 are enough.
- [Mayan's guardian account](https://etherscan.io/address/0x5bd484dde8db2f79782edbc76f0c3c405d1ff350#code) can pause new orders, but no function changes the verifier of unlocks, and the contract is not a proxy.

## Reviewer notes

### Mechanism

Each release path calls parseAndVerifyVM on the immutable core and checks the emitter, then pays the locked tokens.

### Checks

- eth_getCode at block 26,700,000: 22,504 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x5bd484dde8db2f79782edbc76f0c3c405d1ff350: verified, name SwiftSource
- value at block 26,700,000: 0.00 ETH + 2 priced tokens = $684
- Ruled out: a setter for the Wormhole address: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- Guards at the block: unlockSingle and unlockCompressedBatch check no pause flag (paused is false and gates only new orders) and pay only orders in CREATED status. Fast refunds use refundVerifier, the same core today; the guardian role can replace it on a Wormhole message, never the unlock verifier.
- whose: orders lock their traders' tokens and fees leave on unlock, so what stays is users' locked orders.
- Who can fix it: Mayan's guardian account can pause, but a pause stops new orders only. An open order is released or refunded only on a guardian-signed message, which is an ordinary payout, so users can't leave without the forgeable keys. Its rescue needs such a message as well. The refund verifier can be replaced, but not the one that unlocks ask. Wormhole's guardians can change their keys and upgrade the core bridge by messages they sign, which would end the forgery (see the core bridge's card). They're outside this contract's administration, so under R1/R2 (the owner, 2026-12-25) that doesn't lower the rating.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: guards, refund verifier and whose checked; MEDIUM kept (step 3: the Wormhole guardians' upgrade of the core, or a new deployment).
- 2026-12-25: #5330: MEDIUM to CRITICAL under R1/R2 (the owner, 2026-12-25): nothing on this contract's own side can change the check, and the Wormhole guardians' keys are no longer counted as its fix.

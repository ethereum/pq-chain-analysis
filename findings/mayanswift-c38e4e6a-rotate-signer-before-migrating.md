---
id: mayanswift-c38e4e6a-rotate-signer-before-migrating
format: 2
title: Mayan Swift order unlocks stop if seven Wormhole guardians take real code
status: confirmed
severity: CRITICAL
justification: Only the guardians' own vote changes the verifier or set; Mayan's guardian cannot change it, so seven
  lock the orders.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  name: MayanSwift
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xc38e4e6a15593f908255214653d3d947ca1c2338#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 36454
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: Move open orders to a contract with a replaceable verifier before any Wormhole guardian's account takes real code.
evidence_level: source
checks:
- id: core
  call: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: MayanSwift verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: immutable
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 28
  has: IWormhole public immutable wormhole;
  says: the core bridge address is fixed in the code
  for:
  - what
  - evidence-2
  - evidence-3
  - upgradeable
- id: verify
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  lines:
  - 630
  - 633
  has: function unlockSingle(bytes memory encodedVm) nonReentrant public { (IWormhole.VM memory vm, bool valid, string memory
    reason) = wormhole.parseAndVerifyVM(encodedVm); require(valid, reason);
  says: an unlock runs only on a message the core bridge verifies, with no pause check
  for:
  - what
  - evidence-1
- id: unlock
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 525
  has: IERC20(tokenIn).safeTransfer(recipient, amountIn);
  says: an unlock pays a created order's locked amount to the recipient in the message
  for:
  - what
  - evidence-1
  - whose
- id: unlock-eth
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 523
  has: payViaCall(recipient, amountIn);
  says: ETH orders are paid the same way
  for:
  - what
- id: no-upgradeto
  selector: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - upgradeable
  - evidence-2
  - evidence-3
  - what
- id: no-upgradetoandcall
  selector: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall
  for:
  - upgradeable
  - evidence-2
  - evidence-3
  - what
- id: delegate-lib
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: '@openzeppelin/contracts/utils/Address.sol'
  line: 185
  has: (bool success, bytes memory returndata) = target.delegatecall(data);
  says: the only delegatecall in the verified source is OpenZeppelin's Address library
  for:
  - upgradeable
  - notes
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover and compares it with the guardian at its index
  for:
  - what
  - justification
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
  - justification
  - evidence-1
  - action
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: the current guardian set is set 8
  for:
  - what
  - action
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: a new guardian set is installed only from a governance message
  for:
  - justification
  - action
  - evidence-2
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for:
  - justification
  - action
  - evidence-2
- id: set8tx
  tx: '0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc'
  to: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  ok: true
  says: set 8 was installed by a submitNewGuardianSet in block 26,653,327 sent by an account that is not a guardian
  for:
  - justification
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account vouches in the same transaction
  for:
  - what
  - justification
- id: no-refund-setter
  selector: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: setRefundVerifier(bytes)
  absent: true
  says: the code has no setRefundVerifier
  for:
  - what
  - evidence-3
  - justification
  - action
  - notes
- id: guardian-pause
  selector: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: setPause(bool)
  says: the guardian can pause the contract
  for:
  - what
  - justification
  - notes
- id: guardian-fees
  selector: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: setFeeManager(address)
  says: the guardian can set the fee manager
  for:
  - what
  - justification
  - notes
- id: guardian-consistency
  selector: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: setConsistencyLevel(uint8)
  says: the guardian can set the consistency level
  for:
  - what
  - notes
- id: guardian-change
  selector: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: changeGuardian(address)
  says: the guardian can name a new guardian
  for:
  - what
  - notes
- id: guardian-guard
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  lines:
  - 1010
  - 1012
  has: if (msg.sender != guardian) {
  says: the guardian functions check msg.sender against guardian
  for:
  - what
  - justification
  - notes
- id: refund-fn
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 574
  has: function refundOrder(bytes memory encodedVm) nonReentrant() public {
  says: a refund takes a Wormhole message
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund-core
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 575
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVm);
  says: refunds also need the Wormhole core's guardian signatures
  for:
  - what
  - evidence-3
  - justification
  - notes
sources:
- who: skylenet:T-01a28e35-9d4c-7749-beea-2f6fe8802d31, Anthropic Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock and refund both verify with the immutable core (MayanSwift.sol 28, 575, 631), no upgrade selectors, guardian role only pauses and sets fees"
  claims: "bc8c433e27bdc403c56d4e18e5598b523f8880ccd146bd1d80286716a7ea02ab"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock and refund both verify with the immutable core (MayanSwift.sol 28, 575, 631); unlock (525) pays users' order amounts; no upgrade selectors or admin sweep"
  claims: "93f85906c811691c4e604d57cddf26e077df4318ae0d0a62c3dbab46e05878f2"
- who: "siriusthemaster:reader-5391, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts re-ran ok at block 26,660,000: unlockSingle and refundOrder both require Wormhole core (immutable, 13-of-19 guardian ECDSA signatures), not a proxy, and no setRefundVerifier exists; guardian-set upgrade is not an update by a live admin/owner under R4 (#5481), so CRITICAL."
  claims: "543b4437727c783583923c97e5db96bbdc3a9431b34713482e1d2d58f5ad9b8f"
related:
- mayanswift-c38e4e6a-guardian-signatures
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

Mayan Swift pays out an open order once the Wormhole core verifies an unlock message: 13 of 19 guardians' ECDSA signatures, which solvers or relayers submit. Its verifier is fixed and it cannot be upgraded; its guardian cannot change it, so seven guardians with real code lock users' orders.

## Evidence

- [unlockSingle](https://etherscan.io/address/0xc38e4e6a15593f908255214653d3d947ca1c2338#code) pays an order out only after the Wormhole core verifies 13 of 19 guardians' ECDSA signatures.
- The [verifier](https://etherscan.io/address/0xc38e4e6a15593f908255214653d3d947ca1c2338#code) is immutable and the contract has no upgrade; new guardian sets need the current set, and [set 8](https://etherscan.io/tx/0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc) was sent by a relayer.
- [refundOrder](https://etherscan.io/address/0xc38e4e6a15593f908255214653d3d947ca1c2338#code) also asks the Wormhole core, and the code has no function that replaces the verifier.

## Reviewer notes

### Mechanism

unlockSingle and unlockBatch (MayanSwift.sol 630-633) have the immutable Wormhole core (28) verify the unlock message, check its emitter, and pay order.amountIn of the order's token to the message's recipient (523-525). The core needs 13 of the 19 guardians of set 8 (Messages.sol 93) with no code branch, and new guardian sets need the current set (Governance.sol 79, 197-199). Solvers or relayers submit, so a guardian's code never runs to vouch. The contract is not a proxy and its guardian role can only pause, set the fee manager, the consistency level and a new guardian (checks guardian-pause, guardian-fees, guardian-consistency, guardian-change, guardian-guard). refundOrder (574-575) also asks the core, and the code has no setRefundVerifier (check no-refund-setter). Seven guardians with code leave 12, below 13: users' open orders are never paid out. Only the guardians' own vote changes the verifier or the set, which the owner's answer of 2026-12-25 (#5481) does not count as an update by a live admin or owner; the card is CRITICAL.

### Checks

- eth_getCode at block 26,660,000: 23,669 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0xc38e4e6a15593f908255214653d3d947ca1c2338: verified, name MayanSwift
- value at block 26,660,000: 5.76 ETH + 5 priced tokens = $36,454
- Not a proxy; no upgrade or delegatecall in the verified source.
- Not a proxy: its DELEGATECALL opcode comes from OpenZeppelin's Address library (Address.sol 185); MayanSwift.sol has neither a delegatecall nor an upgrade function.
- The refund path (574-575) also asks the Wormhole core; the guardian role can only pause, set fees, set the consistency level and name a new guardian; the code has no setRefundVerifier (checks refund-fn, refund-core, guardian-*, no-refund-setter).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-19: review set whose to users (held: the locked amounts of users' open orders).
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the guardians' own key change is no update by a live admin or owner (R4); Mayan's guardian cannot change the verifier or the set, and refunds also need the core, so seven migrated guardians lock open orders.

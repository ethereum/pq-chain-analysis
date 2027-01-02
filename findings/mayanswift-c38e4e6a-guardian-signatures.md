---
id: mayanswift-c38e4e6a-guardian-signatures
format: 2
title: MayanSwift releases locked swap orders on forgeable Wormhole guardian keys
status: confirmed
severity: CRITICAL
justification: "Forged guardian signatures release every open deposit; Mayan can pause new orders, but can't change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xc38e4e6a15593f908255214653d3d947ca1c2338"
  name: "MayanSwift"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc38e4e6a15593f908255214653d3d947ca1c2338#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 36365
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Pause new orders, and move to a contract that checks post-quantum signatures."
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
  - action
  - upgradeable
  - notes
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
  - notes
- id: unlock
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 525
  has: IERC20(tokenIn).safeTransfer(recipient, amountIn);
  says: an unlock pays a created order's locked amount to the recipient in the message
  for:
  - what
  - evidence-1
  - justification
- id: unlock-eth
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 523
  has: payViaCall(recipient, amountIn);
  says: ETH orders are paid the same way
  for:
  - what
- id: paused
  call: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: paused()(bool)
  is: false
  says: MayanSwift is not paused
  for:
  - what
- id: guardian
  call: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  fn: guardian()(address)
  is: '0x95d50ebee133c14e2355c7a72b254b3b6eeed6bc'
  says: its guardian can pause it, set fees and hand over the role
  for:
  - notes
- id: pause
  source: '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  file: MayanSwift.sol
  line: 1010
  has: function setPause(bool _pause) public {
  says: the guardian can pause new activity
  for:
  - notes
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-2
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ecrecover
  for:
  - action
  - what
  - evidence-2
  - justification
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: 13
  says: a message needs 13 of the 19 guardians
  for:
  - what
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc38e4e6a15593f908255214653d3d947ca1c2338'
  is: 5764724133928903243
  says: MayanSwift holds about 5.76 ETH locked in orders
  for:
  - evidence-3
  - whose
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
  - what
  - evidence-2
- id: pause-ok
  call: "0xc38e4e6a15593f908255214653d3d947ca1c2338"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x95d50ebee133c14e2355c7a72b254b3b6eeed6bc"
  is: "0x"
  says: "Mayan's guardian account can pause with setPause(true)"
  for: [justification, action, notes]
- id: pause-no
  call: "0xc38e4e6a15593f908255214653d3d947ca1c2338"
  data: "0xbedb86fb0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x0000000000000000000000000000000000001234"
  reverts: true
  says: "another account cannot pause"
  for: [notes]
- id: re-1
  source: "0xc38e4e6a15593f908255214653d3d947ca1c2338"
  file: MayanSwift.sol
  line: 214
  has: "if (paused) {"
  says: "a pause is checked when an order is created"
  for: [justification, notes]
- id: re-2
  source: "0xc38e4e6a15593f908255214653d3d947ca1c2338"
  file: MayanSwift.sol
  line: 574
  has: "function refundOrder(bytes memory encodedVm) nonReentrant() public {"
  says: "a refund needs a signed message as well"
  for: [justification, notes]
- id: re-3
  source: "0xc38e4e6a15593f908255214653d3d947ca1c2338"
  file: MayanSwift.sol
  line: 575
  has: "wormhole.parseAndVerifyVM(encodedVm);"
  says: "and the same core bridge verifies it"
  for: [justification, notes]
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlockSingle verifies through the immutable core bridge with no pause check and pays the order; gset-keys and quorum show 13 of 19 guardians"
  claims: "64dff824d1fb9854a247ced181a7a9465389ee7416a54136cc2715586f4882ed"
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlockSingle verifies through the immutable core bridge with no pause check and pays the order; gset-keys and quorum show 13 of 19 guardians"
  claims: "cbfb79001daee18691c2955e4654e30cf4384fa0707a92cb2828fa5eaf755f38"
related:
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

MayanSwift holds what users lock in cross-chain swap orders and releases an order to the recipient named in an unlock message. It trusts Wormhole, which accepts a message 13 of its 19 guardians sign with ECDSA, so a quantum attacker who derives 13 keys can unlock every open order to themselves.

## Evidence

- [MayanSwift](https://etherscan.io/address/0xc38e4e6a15593f908255214653d3d947ca1c2338#code) unlocks an open order to the recipient of a message the Wormhole core bridge verifies, and its core bridge address is fixed in the code.
- The [core bridge](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover and needs 13 of 19.
- It holds about 5.76 [ETH](https://etherscan.io/address/0xc38e4e6a15593f908255214653d3d947ca1c2338) and tokens locked in open orders.

## Reviewer notes

### Mechanism

unlockSingle and unlockBatch call wormhole.parseAndVerifyVM, require the emitter chain to be the order's destination and the emitter to be the Solana emitter or this contract's address on that chain, then unlockOrder: for an order still CREATED it marks it UNLOCKED and pays order.amountIn of tokenIn to the recipient in the message, by payViaCall for ETH or safeTransfer for a token. A forger with 13 guardian keys signs an unlock as that emitter for any open order. The contract is not a proxy and wormhole is immutable; its guardian 0x95d50ebe can only pause, set the fee manager, set the consistency level and hand over the role; unlockSingle carries no pause check, so a pause does not stop unlocks. The core bridge is upgraded by guardian messages (see its card).

Who can fix it: nobody on this contract's side. Mayan's guardian account can pause, but a pause stops new orders only. An open order leaves only on a message the guardians sign, for a refund as for an unlock, so users can't take their deposits out without the forgeable keys. Wormhole's guardians could replace their keys or upgrade the core bridge by messages they sign. That could be done, but they are outside this contract's administration, so it doesn't lower the rating.

### Checks

- eth_getCode at block 26,600,000: 23,669 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: the verified MayanSwift.sol has no upgrade function and no delegatecall, and wormhole is immutable (check immutable).
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0xc38e4e6a15593f908255214653d3d947ca1c2338: verified, name MayanSwift
- value at block 26,600,000: 5.76 ETH + 5 priced tokens = $36,365, locked by users in open orders (`eth`)
- Found as an emitter of Wormhole messages in six 1,000-block windows of the core bridge's logs between blocks 26,149,001 and 26,600,000. The Mayan contracts beside it (SwiftDest 0xd78d199f, MayanCircle 0x875d6d37) were not read.
- The verifier itself is carded (wormhole-98f3c9e6).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: checked for #1403 against verified source; added the reads of the guards, the guardian set and the names noted in Checks.
- 2026-12-10: checked for #1403 against verified source; added the guardian set read.
- 2027-01-02: #7479: MEDIUM to CRITICAL, step 3: a change of Wormhole's guardians is an act of shared infrastructure, not a fix, as on Mayan's other order contracts (the census).

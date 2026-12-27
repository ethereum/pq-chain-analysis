---
id: swiftsource-40ffe85a-rotate-signer-before-migrating
format: 2
title: Mayan Swift source unlocks stop if seven Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: Relayers submit guardian signatures; Mayan's guardian can set a working refund verifier before the
  guardians migrate.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x40ffe85a28dc9993541449464d7529a922142960'
  name: SwiftSource
  project: mayan
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x40ffe85a28dc9993541449464d7529a922142960#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 31508
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
unfixed: third-party
action: 'Mayan: set a refund verifier that needs no guardian, or close the open orders, before seven guardians'' accounts take real code.'
evidence_level: source
checks:
- id: wormhole
  call: '0x40ffe85a28dc9993541449464d7529a922142960'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the contract's unlock verifier is the Wormhole core
  for:
  - what
  - evidence-1
- id: unlock
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  line: 339
  has: function unlockSingle(bytes memory encodedVm) nonReentrant public {
  says: a solver unlocks an order's deposit with a Wormhole VAA
  for:
  - what
  - evidence-1
- id: vaa
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  line: 340
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVm);
  says: the source contract has Wormhole verify the VAA's signatures
  for:
  - what
  - evidence-1
- id: pay
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  line: 247
  has: IERC20(tokenIn).safeTransfer(receiver, deNormalizeAmount(netAmount, decimals));
  says: unlockOrder pays the deposit to the receiver named in the VAA
  for:
  - what
  - evidence-1
  - whose
- id: refundverifier
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  line: 449
  has: refundVerifier = IWormhole(payload.verifier);
  says: only the refund path's verifier is set by a message
  for:
  - evidence-2
  - notes
- id: refund-core
  call: '0x40ffe85a28dc9993541449464d7529a922142960'
  fn: refundVerifier()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the refund path's verifier is the same Wormhole core, so refunds need the guardians too
  for:
  - what
  - notes
- id: project
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  line: 67
  has: keccak256("Mayan Swift"),
  says: the contract's EIP-712 domain names Mayan Swift
  for:
  - project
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
- id: refund-fast
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  lines:
  - 258
  - 259
  has: if (fast && address(refundVerifier) != address(0)) {
  says: a fast refund asks the refund verifier instead of the Wormhole core
  for:
  - what
  - justification
  - action
  - notes
- id: refund-pay
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  line: 333
  has: IERC20(tokenIn).safeTransfer(trader, netAmount);
  says: a refund pays the order's depositor the net amount
  for:
  - what
  - justification
  - action
  - notes
- id: refund-setter
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  line: 423
  has: function setRefundVerifier(bytes memory encodedVm) public {
  says: Mayan's guardian account can replace the refund verifier
  for:
  - what
  - justification
  - action
  - notes
- id: refund-setter-guard
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  lines:
  - 423
  - 425
  has: if (msg.sender != guardian) {
  says: only the contract's guardian can call setRefundVerifier
  for:
  - what
  - justification
  - action
  - notes
- id: refund-setter-message
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  line: 427
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = IWormhole(wormhole).parseAndVerifyVM(encodedVm);
  says: it needs a guardian-signed message, so only before seven guardians migrate
  for:
  - what
  - justification
  - action
  - notes
- id: guardian-set
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  line: 56
  has: guardian = msg.sender;
  says: the constructor sets the guardian to the deployer
  for:
  - notes
- id: guardian-now
  call: '0x40ffe85a28dc9993541449464d7529a922142960'
  fn: guardian()(address)
  is: '0xb4cdc16e6afcca48b6fade7302b6590c664dca5a'
  says: the contract's guardian at the block is 0xb4cdc16e
  for:
  - what
  - justification
  - action
  - notes
- id: guardian-code
  code: '0xb4cdc16e6afcca48b6fade7302b6590c664dca5a'
  is: empty
  says: the guardian account 0xb4cdc16e has no code at the block
  for:
  - notes
- id: emitters-1
  call: '0x40ffe85a28dc9993541449464d7529a922142960'
  fn: emitters(uint16)(bytes32)
  args:
  - '1'
  is: '0xffcec24e0f2cdeade143c339b81a2e8861c0bffcb7e46dfb705e28d6dff9d8cf'
  says: the refund-verifier message must come from Mayan's emitter on chain 1
  for:
  - what
  - justification
  - action
  - notes
- id: refund-pay-eth
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  line: 321
  has: payEth(trader, netAmount, true);
  says: an ETH refund pays the order's depositor the net amount
  for:
  - notes
- id: rescue
  source: '0x40ffe85a28dc9993541449464d7529a922142960'
  file: src/swift/SwiftSource.sol
  lines:
  - 384
  - 388
  has: IWormhole(wormhole).parseAndVerifyVM(encodedVm);
  says: rescue needs a guardian-signed Wormhole message
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: unlock verifies with the core; refund-core reads the refund verifier as the same core, set only by a guardian message (449); rescue also needs one"
  claims: "2c2cb881b2af0b816e7490b20a36ce07a98cf1a9483a76785499c1faadb3363a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock verifies with the core and pays users' deposits (247); refund-core reads the refund verifier as the same core, set only by a guardian message (449)"
  claims: "340d786ed9344418ed617904f635e94c8518ac823d2919df1f7324fc05204f76"
- who: "siriusthemaster:reader-5391, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts re-ran ok at block 26,660,000: unlockSingle uses immutable Wormhole core (13-of-19 guardian ECDSA), but Mayan's guardian can call setRefundVerifier before seven guardians migrate so fast refunds pay the depositor; stays HIGH under R4's update row (#5481, lead 07:57 UTC on #5391)."
  claims: "485ca5e7489f7cb18b0fe06edcdc98e47d0308d9aa9481d1f4253846c3eed969"
related:
- swiftsource-40ffe85a-guardian-signatures
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

This Mayan Swift contract pays out a locked order once the Wormhole core verifies an unlock message: 13 of 19 guardians' ECDSA signatures, which relayers submit. Its unlock verifier is fixed, so seven guardians with real code lock users' orders, unless Mayan has set a refund verifier that works.

## Evidence

- [unlockSingle](https://etherscan.io/address/0x40ffe85a28dc9993541449464d7529a922142960#code) pays an order out only after the Wormhole core verifies 13 of 19 guardians' ECDSA signatures.
- Only refunds take a [verifier](https://etherscan.io/address/0x40ffe85a28dc9993541449464d7529a922142960#code) set later, by Mayan's guardian with a guardian-signed message; new guardian sets need the current set, and [set 8](https://etherscan.io/tx/0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc) was sent by a relayer.

## Reviewer notes

### Mechanism

unlockSingle (SwiftSource.sol 339-340) has the Wormhole core verify the unlock message, checks the order's destination chain and emitter (353), and unlockOrder transfers the deposit to the message's receiver (247). The core needs 13 of the 19 guardians of set 8 (Messages.sol 93) with no code branch, and new guardian sets need the current set (Governance.sol 79, 197-199). Relayers submit, so a guardian's code never runs to vouch. The contract is not a proxy; setRefundVerifier (423-449) is callable only by the contract's guardian (checks guardian-now, refund-setter-guard) and needs a Wormhole message from Mayan's emitter on chain 1 (checks emitters-1, refund-setter-message), signed by the current guardians, so Mayan can set a refund verifier that works before seven guardians migrate. A fast refund (258-259) then asks that verifier and pays the order's depositor (333). The unlock verifier is fixed; rescue (384-388) also needs a Wormhole message. Seven guardians with code leave 12, below 13: open orders are never unlocked. Only the guardians' own vote changes the unlock verifier or the set, which the owner's answer of 2026-12-25 (#5481) does not count as an update by a live admin or owner; Mayan's own setRefundVerifier is an update the team can make in time, so the card stays HIGH by R4's update row (the lead's 07:57 UTC reading on #5391).

### Checks

- eth_getCode at block 26,660,000: 22,153 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x40ffe85a28dc9993541449464d7529a922142960: verified, name SwiftSource
- value at block 26,660,000: 0.00 ETH + 3 priced tokens = $31,508
- Not a proxy; no upgrade in the verified source.
- A fast refund pays the order's depositor (trader) the net amount (321, 333); unlocks pay the filler. The refund verifier is the Wormhole core at the block (check refund-core).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
- 2026-12-19: review set whose to users (held: users' order deposits).
- 2026-12-19: review added that the refund path's verifier is the Wormhole core at the block, so refunds lock too.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-26: HIGH stands under the owner's answer of 2026-12-25: the guardians' own key change is no update by a live admin or owner (R4), but Mayan's guardian can set a refund verifier with a guardian-signed message while the guardians still sign, and the refund path then pays the depositor (R4's update row; the lead's 07:57 reading on #5391).

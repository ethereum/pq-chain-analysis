---
id: bridgeimplementation-3ee18b22-guardian-signatures
format: 2
title: Wormhole's token bridge pays out on guardian keys a quantum computer could forge
status: confirmed
severity: HIGH
justification: "Forged guardian keys release every locked token; only 13 of the 19 guardians together can sign the fix."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x3ee18b2214aff97000d974cf647e7c347e8fa585"
  name: "BridgeImplementation"
  project: wormhole
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3ee18b2214aff97000d974cf647e7c347e8fa585#code
  proxy_of: "0x381752f5458282d317d12c30d2bd4d6e1fd8841e"
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 230541078
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the guardians move to post-quantum signatures and upgrade the core bridge and this token bridge to check them.
evidence_level: source
checks:
- id: holds-rndr
  call: "0x6de037ef9ad2725eb40118bb1702ebb27e4aeb24"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3ee18b2214aff97000d974cf647e7c347e8fa585"]
  is: "458595850208970690000000000"
  says: "the contract holds 458.6 million RNDR"
  for: [evidence-2, notes]
- id: sends-rndr
  call: "0x6de037ef9ad2725eb40118bb1702ebb27e4aeb24"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000000000000000000000017b5772dabe8e4483d31400"
  from: "0x3ee18b2214aff97000d974cf647e7c347e8fa585"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its RNDR to anyone"
  for: [evidence-2, notes]
- id: holds-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3ee18b2214aff97000d974cf647e7c347e8fa585"]
  is: "268940782317"
  says: "the contract holds 2,689 WBTC"
  for: [evidence-2, notes]
- id: sends-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000000000000000000000000000000000003e9e1eaaed"
  from: "0x3ee18b2214aff97000d974cf647e7c347e8fa585"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its WBTC to anyone"
  for: [evidence-2, notes]
- id: holds-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3ee18b2214aff97000d974cf647e7c347e8fa585"]
  is: "53008174735800000000000"
  says: "the contract holds 53,008 WETH"
  for: [evidence-2, notes]
- id: sends-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee000000000000000000000000000000000000000000000b39943378dd1acb3000"
  from: "0x3ee18b2214aff97000d974cf647e7c347e8fa585"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its WETH to anyone"
  for: [evidence-2, notes]
- id: core
  call: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the token bridge verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: verify
  source: '0x381752f5458282d317d12c30d2bd4d6e1fd8841e'
  file: Bridge.sol
  line: 496
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = wormhole().parseAndVerifyVM(encodedVm);
  says: completing a transfer starts by verifying the guardian-signed message
  for:
  - what
  - evidence-1
- id: pay
  source: '0x381752f5458282d317d12c30d2bd4d6e1fd8841e'
  file: Bridge.sol
  line: 573
  has: SafeERC20.safeTransfer(transferToken, transferRecipient, transferAmount);
  says: the bridge then pays the amount in the message to its recipient
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: quorum
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  lines:
  - 54
  - 56
  has: 'if (vm.signatures.length < quorum(guardianSet.keys.length)){ return (false, "no quorum");'
  says: a message needs a quorum of guardian signatures
  for:
  - what
  - evidence-1
- id: coreimpl
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '7'
  says: the current guardian set is index 7
  for:
  - notes
- id: upgrade
  source: '0x381752f5458282d317d12c30d2bd4d6e1fd8841e'
  file: BridgeGovernance.sol
  line: 43
  has: function upgrade(bytes memory encodedVM) public {
  says: the token bridge is upgraded only by a guardian-signed governance message
  for:
  - upgradeable
  - action
  - justification
  - evidence-3
  - notes
- id: sdk
  ref: https://github.com/wormhole-foundation/wormhole-sdk-ts/blob/9008e5cd24262c34a5884fbc9c47621901d29691/core/base/src/constants/contracts/tokenBridge.ts
  says: Wormhole's own SDK lists this address as the Ethereum token bridge
  for:
  - project
- id: "fix-quorum"
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: "quorum(uint256)(uint256)"
  args: ["19"]
  is: "13"
  says: "any message that changes the check needs 13 of the 19 guardians"
  for:
  - justification
  - notes
- id: "fix-current-set"
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: "contracts/Governance.sol"
  line: 198
  has: "getCurrentGuardianSetIndex()"
  says: "a governance message counts only when the current guardians signed it"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: core, verify, ecdsa and quorum show transfers verified on ECDSA guardian signatures; pay shows the payout; upgrade shows upgrades also run on guardian messages"
  claims: "aece014520144ca0e9ad7737040c064202df2593c705833cddec5cc57aad0148"
- who: "skylenet:T-01a260d3-894a-76fa-a9ed-77ecb5df83c6, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: completeTransfer verifies the VAA at the core bridge, which recovers guardian ECDSA signatures and needs a quorum, pays the recipient, and upgrades only on a guardian governance VAA; no other card covers this issue."
  claims: "9013bb5b9a9818b5e8f03c6d06daf01a250955c8397d8914449dfd800d41d9dc"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 9 checks re-ran ok at block 26,598,000 (1 written-record check skipped): completeTransfer pays out on the core bridge's guardian ECDSA quorum; upgrade runs only on a guardian governance VAA, 13 of 19."
  claims: "eda76297eeb7674de48f3e61264ba654da9f7fde72cc1712e145ea3f93c4a8f4"
- who: "skylenet:T-01a2d0ac-c4d9-763e-8797-cb2b059ba4d8, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran: completeTransfer pays on the core bridge's guardian ECDSA quorum (13 of 19), and balance and transfer calls show 458.6M RNDR, 2,689 WBTC and 53,008 WETH held and movable."
  claims: "93505e07518d08a40888c7a69c62c1607b364aa7e4622875a4b11ff2768cee01"
related:
- wormhole-98f3c9e6-guardian-signatures
- bridgeimplementation-3ee18b22-sender-gas-limits
---

## What happens

Wormhole's token bridge holds the tokens users send from Ethereum and pays them out when a transfer message is signed with ECDSA by a quorum of Wormhole's guardians. A quantum attacker who derives a quorum of guardian keys can sign transfers that empty it.

## Evidence

- Transfers are verified by the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b), which [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA.
- [completeTransfer](https://etherscan.io/address/0x381752f5458282d317d12c30d2bd4d6e1fd8841e#code) then pays the amount in the message to its recipient. The bridge holds 458.6 million RNDR, 2,689 WBTC and 53,008 WETH.
- The bridge is [upgraded](https://etherscan.io/address/0x381752f5458282d317d12c30d2bd4d6e1fd8841e#code) only by a governance message the same guardians sign.

## Reviewer notes

### Mechanism

completeTransfer and its variants (_completeTransfer, line 495) call wormhole().parseAndVerifyVM on the encoded VAA, require the emitter to be the registered token bridge of the source chain (verifyBridgeVM), mark the hash completed, and for a token native to Ethereum safeTransfer the normalized amount to the recipient (line 573); wrapped tokens are minted instead. The core bridge (0x98f3c9e6, implementation 0x3c3d457f) checks that enough signatures for quorum of the guardian set are present and recovers each with ecrecover against the guardian key at its index (Messages.sol 93). The guardian set rotates only by a governance message signed by the current set. BridgeGovernance.upgrade and registerChain also run on governance VAAs, so the same forged quorum can replace this contract's code. The fix has no path outside that quorum: the guardians must rotate to post-quantum keys and sign the upgrade.

### Checks

- eth_getCode at block 26,598,000: 680 bytes
- EIP-1967 implementation slot at block 26,598,000: 0x381752f5458282d317d12c30d2bd4d6e1fd8841e
- EIP-1967 admin slot empty; upgrade(bytes) in BridgeGovernance runs only on a guardian governance VAA (check upgrade); upgradeable yes
- Sourcify/Blockscout for 0x3ee18b2214aff97000d974cf647e7c347e8fa585: verified, name TokenBridge
- Sourcify/Blockscout for 0x381752f5458282d317d12c30d2bd4d6e1fd8841e: verified, name BridgeImplementation
- value at block 26,598,000: 3.30 ETH + 39 priced tokens = $230,541,078
- Header facts: the EIP-1967 admin slot is empty; the upgrade is the governance function, backed by the upgrade check.
- Value: the header's $230,541,078 counts ETH and priced tokens; unpriced tokens are not counted.
- The core bridge has its own card (guardian signatures, same pattern); this card covers what the token bridge pays out on it. The PQ-18 card on this address is a different issue.
- Rated HIGH (step 3; the owner's census session, 2026-12-26): only a message signed by 13 of the 19 independent guardians can fix it, and more than ten is many.
- Not in `value.usd`, at DefiLlama's prices of block 26,738,500, which no check re-runs: RNDR $449.0M. So large a holding may not sell at that price.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: checked at block 26,598,000 and moved to findings.
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): only 13 of the 19 guardians together can sign the fix.
- 2026-12-31: its largest holdings named (#209).

---
id: mayanswap-bf5f3f65-rotate-signer-before-migrating
format: 2
title: MayanSwap payouts lock if seven Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, tokens on their way stay locked; only guardians can upgrade the core."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  name: "MayanSwap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Have Wormhole's guardians upgrade the core's signature check, or install a new set, before seven guardians' accounts take real code."
evidence_level: source
sources:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem pays only through completeTransferWithPayload (MayanSwap.sol 183, 201), which needs 13 of 19 guardian signatures; only guardian-signed messages change the set, so third-party holds"
  claims: "d22f9142cf2575a72848c71538ec7a3dacaeaa26d59a4509878981397fdfa734"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH on reading: another party loses, nothing but the guardians' 13-of-19 vote (rotate, current-only) prevents it, and no single key is needed (19 keys at the block). Card corrected to say who loses. Checks re-ran."
  claims: "40954718123e3596abf63060f0c0cb7bbd7fd810d7a6172abd58de806cbfe966"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 18 checks and the header facts re-ran ok at the card's block (ref checks are written records). The contract's Wormhole verifier is fixed (no setter or upgrade, or an owner that is dead, zero or cannot replace it, as its checks show), so only the guardians' own guardian-set upgrade could prevent the loss. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "5e35fa6b843717eac1e2cf2e7aa6845738f2e65832f4b7b67b9bb43877857f58"
related: []
checks:
- id: core-upgrade
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Governance.sol
  line: 27
  has: 'function submitContractUpgrade(bytes memory _vm) public {'
  says: a governance message that the guardians sign installs new code in the core
  for:
  - justification
  - action
  - notes
- id: core-upgrade-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/19c080520c3f6cfc33b52b5ad0fc9ce9712fb84f/verifier-upgrades/README.md'
  says: on a fork, 13 of 19 stand-in guardians upgrade the core and its answers then come from the new code; 12 are refused
  for:
  - justification
  - action
  - notes
- id: bridge-core
  call: '0x3ee18b2214aff97000d974cf647e7c347e8fa585'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the token bridge has messages verified by the core's proxy, the address an upgrade changes
  for:
  - justification
  - notes
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: the Wormhole core installs a new guardian set from a governance message
  for: [justification, action, notes]
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for: [justification, action, notes]
- id: redeem
  source: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  file: src/MayanSwap.sol
  line: 165
  has: "function redeem(bytes memory encodedVm) public payable {"
  says: any caller redeems a transfer with payload, for the recipient it names and a relayer fee
  for: [what, evidence-1]
- id: complete
  source: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  file: src/MayanSwap.sol
  line: 183
  has: "tokenBridge.completeTransferWithPayload(encodedVm);"
  says: redeem completes the Wormhole token transfer, which verifies the VAA
  for: [what, evidence-1]
- id: pay
  source: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  file: src/MayanSwap.sol
  line: 201
  has: "IERC20(tokenAddr).safeTransfer(recipient, amount - relayerFee);"
  says: redeem pays the recipient named in the verified payload
  for: [what, evidence-1, whose]
- id: bridgecomplete
  source: "0x381752f5458282d317d12c30d2bd4d6e1fd8841e"
  file: /contracts/bridge/Bridge.sol
  line: 443
  has: "function completeTransferWithPayload(bytes memory encodedVm) public returns (bytes memory) {"
  says: the token bridge completes the transfer with payload
  for: [what, evidence-2]
- id: verify
  source: "0x381752f5458282d317d12c30d2bd4d6e1fd8841e"
  file: /contracts/bridge/Bridge.sol
  line: 496
  has: "(IWormhole.VM memory vm, bool valid, string memory reason) = wormhole().parseAndVerifyVM(encodedVm);"
  says: the token bridge verifies the VAA's guardian signatures before releasing tokens
  for: [what, evidence-2]
- id: tokenbridge
  storage: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  slot: 0
  is: "0x0000000000000000000000003ee18b2214aff97000d974cf647e7c347e8fa585"
  says: the contract's token bridge is the Wormhole token bridge 0x3ee18b22
  for: [what, evidence-2]
- id: ecdsa
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: /contracts/Messages.sol
  line: 93
  has: "if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){"
  says: the core recovers each guardian signature with ecrecover
  for: [what, evidence-2, justification]
- id: quorum
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: quorum(uint256)(uint256)
  args: ["19"]
  is: "13"
  says: 19 guardians need 13 signatures
  for: [what, evidence-2]
- id: newset
  source: "0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0"
  file: /contracts/Governance.sol
  lines: [79, 84]
  has: "(bool isValid, string memory reason) = verifyGovernanceVM(vm);"
  says: a new guardian set is installed only by a message the current guardians signed
  for: [justification, notes]
- id: idx
  call: "0x98f3c9e6e3face36baad05fe09d375ef1464288b"
  fn: getCurrentGuardianSetIndex()(uint32)
  is: "8"
  says: the current guardian set is set 8
  for: [notes]
- id: live
  call: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  fn: isPaused()(bool)
  is: false
  says: the contract is not paused, so it takes new swaps; redeem checks no pause
  for: [what]
- id: weth
  call: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  fn: getWeth()(address)
  is: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  says: the wrapped native token the contract unwraps to
  for: [notes]
- id: no-setter
  selector: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  fn: setTokenBridge(address)
  absent: true
  says: there is no external token bridge setter
  for: [justification, evidence-3, action]
- id: no-wormhole
  selector: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  fn: setWormhole(address)
  absent: true
  says: there is no external Wormhole setter
  for: [justification, evidence-3, action]
- id: guardian
  source: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  file: src/MayanSwap.sol
  line: 308
  has: "require(msg.sender == guardian, 'only guardian');"
  says: the guardian can only pause, change the guardian or sweep, not change the verifier
  for: [notes, action]
- id: sweep
  source: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  file: src/MayanSwap.sol
  line: 326
  has: "function sweepToken(address token, uint256 amount, address to) public {"
  says: the guardian can sweep tokens sent to the contract
  for: [notes, whose]
---

## What happens

MayanSwap pays out a cross-chain swap to the recipient named in a Wormhole token transfer, which the token bridge releases only with ECDSA signatures from 13 of 19 guardians. If seven guardian accounts take real code, redeem fails and the tokens stay locked in the bridge.

## Evidence

- [MayanSwap](https://etherscan.io/address/0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4#code) pays the recipient in `redeem` after `completeTransferWithPayload` releases the bridged token.
- The [token bridge](https://etherscan.io/address/0x3ee18b2214aff97000d974cf647e7c347e8fa585#code) verifies the VAA through the Wormhole core, which recovers 13 of 19 guardian signatures.
- [MayanSwap](https://etherscan.io/address/0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4#code) has no function that replaces the token bridge or the Wormhole core.

## Reviewer notes

### Mechanism

The swap's recipient loses.

`redeem` (line 165) parses the transfer with payload and calls `tokenBridge.completeTransferWithPayload` (line 183) on the Wormhole token bridge (storage slot 0, 0x3ee18b22). The bridge's `_completeTransfer` calls `wormhole().parseAndVerifyVM(encodedVm)` (Bridge.sol line 496) and requires the result valid; the core recovers each guardian signature with `ecrecover` (Messages.sol line 93) and needs 13 of 19 (quorum). The token is then paid to the recipient named in the payload (line 201) and the relayer fee to the caller (line 200). Under EIP-8151 a guardian with real code recovers no address, so once seven of the 19 cannot sign, no VAA verifies, the bridge keeps the tokens and the recipient of the swap is not paid. Whoever sends `redeem` submits the guardians' signatures and cannot make a guardian vouch, and only guardian signatures replace the guardian set, so the amended text does not cover it. The guardian's functions only pause, change the guardian or sweep (lines 307-334); the token bridge and Wormhole core are fixed in the code (no setters), and the Wormhole guardian set is replaced only by guardian-signed governance messages. The update is a guardian-set upgrade in the Wormhole core (submitNewGuardianSet), signed by the current set's 13-of-19 quorum: one guardian migrating leaves 18 of 19, enough for 13. The core itself can be upgraded by a message that 13 of its 19 guardians sign (submitContractUpgrade), and the new code then answers the check made here (core-upgrade-run).

### Checks

- Read at block 26,680,000: MayanSwap is not a proxy, not paused, holds no ETH and one priced token of negligible value (value.usd 0).
- The token bridge is the Wormhole token bridge proxy 0x3ee18b22 (implementation 0x381752f5), whose `completeTransferWithPayload` verifies the VAA through the core (0x98f3c9e6, implementation 0x3c3d457f).
- No setter replaces the token bridge or the Wormhole core; the guardian can sweep tokens and ETH (`sweep`), so the contract holds nothing by design.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-21: #4320 (second reader): redeem pays the swap's recipient, not a solver, so the impact is funds-locked, not funds-loss; unfixed third-party added; confirmed.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-25: #5360 (second reader): HIGH rests on the lead's reading (#5325, 13:05 UTC), not yet confirmed by the owner. The card now says who loses and why nothing else prevents it.
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
- 2026-12-27: #5701: CRITICAL to HIGH by the census session's reading on #5690 (#5330's Q1) and R4: Wormhole's guardians can upgrade the core's check.

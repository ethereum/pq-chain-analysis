---
id: mayanswap-bf5f3f65-rotate-signer-before-migrating
format: 2
title: MayanSwap repayments stop if Wormhole's guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and only the guardians can replace their set.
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
impact: funds-loss
action: Deploy a successor before any Wormhole guardian account takes real code; this contract cannot change the verifier.
evidence_level: source
sources:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: redeem
  source: "0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4"
  file: src/MayanSwap.sol
  line: 165
  has: "function redeem(bytes memory encodedVm) public payable {"
  says: a relayer redeems a transfer with payload to pay the solver and itself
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
  says: the contract is not paused, so redemptions are live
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

MayanSwap pays a solver for a cross-chain swap when a Wormhole transfer with payload is redeemed: the token bridge verifies the guardians' ECDSA signatures, 13 of 19 needed. If seven guardian accounts take real code, the VAA fails and the solver who delivered on the destination chain is not repaid.

## Evidence

- [MayanSwap](https://etherscan.io/address/0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4#code) pays the recipient in `redeem` after `completeTransferWithPayload` releases the bridged token.
- The [token bridge](https://etherscan.io/address/0x3ee18b2214aff97000d974cf647e7c347e8fa585#code) verifies the VAA through the Wormhole core, which recovers 13 of 19 guardian signatures.
- [MayanSwap](https://etherscan.io/address/0xbf5f3f65102ae745a48bd521d10bab5bf02a9ef4#code) has no function that replaces the token bridge or the Wormhole core.

## Reviewer notes

### Mechanism

`redeem` (line 165) parses the transfer with payload and calls `tokenBridge.completeTransferWithPayload` (line 183) on the Wormhole token bridge (storage slot 0, 0x3ee18b22). The bridge's `_completeTransfer` calls `wormhole().parseAndVerifyVM(encodedVm)` (Bridge.sol line 496) and requires the result valid; the core recovers each guardian signature with `ecrecover` (Messages.sol line 93) and needs 13 of 19 (quorum). The token is then paid to the recipient named in the payload (line 201) and the relayer fee to the caller (line 200). Under EIP-8151 a guardian with real code recovers no address, so once seven of the 19 cannot sign, no VAA verifies and the solver that delivered on the destination chain is not repaid. The guardian's functions only pause, change the guardian or sweep (lines 307-334); the token bridge and Wormhole core are fixed in the code (no setters), and the Wormhole guardian set is replaced only by guardian-signed governance messages.

### Checks

- Read at block 26,680,000: MayanSwap is not a proxy, not paused, holds no ETH and one priced token of negligible value (value.usd 0).
- The token bridge is the Wormhole token bridge proxy 0x3ee18b22 (implementation 0x381752f5), whose `completeTransferWithPayload` verifies the VAA through the core (0x98f3c9e6, implementation 0x3c3d457f).
- No setter replaces the token bridge or the Wormhole core; the guardian can sweep tokens and ETH (`sweep`), so the contract holds nothing by design.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26680000.

---
id: wormholebridgeadapter-acffec28-guardian-signatures
format: 2
title: M^0's Wormhole adapter releases M on forgeable guardian signatures
status: candidate
severity: MEDIUM
justification: Forged guardian signatures release the M the portal holds; the fix needs the guardians to move and an M^0 upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xacffec28c4eee21c889a4e6c0704c540ed9d4fdd"
  name: "WormholeBridgeAdapter"
  project: m0
  label:
  code: verified
  code_url: https://etherscan.io/address/0xacffec28c4eee21c889a4e6c0704c540ed9d4fdd#code
  proxy_of: "0x7f97e8d204a82633486eac545ff37984f643912c"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Wormhole's guardians to post-quantum signatures and upgrade the core bridge, which this adapter trusts for every transfer.
evidence_level: source
checks:
- id: verify
  source: '0x7f97e8d204a82633486eac545ff37984f643912c'
  file: lib/m-portal-v2/evm/src/bridgeAdapters/wormhole/WormholeBridgeAdapter.sol
  line: 136
  has: (CoreBridgeVM memory vm, bool valid, string memory reason) = ICoreBridge(coreBridge).parseAndVerifyVM(encodedMessage);
  says: the adapter has Wormhole's core bridge verify the VAA's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: portal
  call: '0xacffec28c4eee21c889a4e6c0704c540ed9d4fdd'
  fn: portal()(address)
  is: '0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd'
  says: the adapter passes a verified message to M^0's hub portal
  for:
  - what
  - evidence-1
- id: receive
  source: '0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee'
  file: lib/m-portal-v2/evm/src/Portal.sol
  line: 696
  has: _mintOrUnlock(sourceChainId, recipient, amount, index);
  says: the portal's token branch unlocks M to the recipient named in the message
  for:
  - what
  - evidence-2
  - justification
- id: pay
  source: '0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee'
  file: lib/m-portal-v2/evm/src/HubPortal.sol
  line: 353
  has: IERC20(mToken).transfer(recipient, amount);
  says: the hub portal transfers M it holds to the recipient
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: mtoken
  call: '0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd'
  fn: mToken()(address)
  is: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  says: the portal releases the M token
  for:
  - what
  - evidence-2
- id: balance
  call: '0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd'
  is: '178361967147274'
  says: the hub portal holds 178,361,967 M at the block
  for:
  - whose
  - notes
- id: core
  call: '0xacffec28c4eee21c889a4e6c0704c540ed9d4fdd'
  fn: coreBridge()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the adapter verifies with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ECDSA
  for:
  - what
  - evidence-3
  - justification
- id: quorum
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: contracts/Messages.sol
  lines:
  - 54
  - 56
  has: if (vm.signatures.length < quorum(guardianSet.keys.length)){ return (false, "no quorum");
  says: a message needs a quorum of guardian signatures
  for:
  - what
  - evidence-3
  - justification
- id: project
  source: '0x7f97e8d204a82633486eac545ff37984f643912c'
  file: lib/m-portal-v2/evm/src/bridgeAdapters/wormhole/WormholeBridgeAdapter.sol
  line: 45
  has: '/// @author M0 Labs'
  says: the verified source names M0 Labs as the author
  for:
  - project
sources:
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec (DeepSeek)"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

M^0's Wormhole adapter accepts a transfer message when Wormhole's guardians sign it with ECDSA. It passes the message to M^0's hub portal, which releases the M it holds to the recipient. A quantum attacker who recovers 13 of the 19 guardian keys can sign such a message.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x7f97e8d204a82633486eac545ff37984f643912c#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verify the message before the adapter acts on it.
- The portal's token branch [unlocks M](https://etherscan.io/address/0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee#code) to the recipient, and the hub portal [transfers the M it holds](https://etherscan.io/address/0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee#code).
- The core bridge [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA and needs 13 of the 19 current guardians.

## Reviewer notes

### Mechanism

executeVAAv1 (WormholeBridgeAdapter.sol 134-157) calls the core bridge's parseAndVerifyVM (line 136), requires the payload's target chain to be the portal's chain and its target adapter to be this adapter, records the VAA hash, checks the emitter against the stored sender peer, then calls IPortal(portal).receiveMessage. The portal's receiveMessage (Portal.sol 248) checks the adapter is supported for the source chain, decodes the payload type, and for a TokenTransfer calls _receiveToken (688-702). With destinationToken == mToken it calls _mintOrUnlock (696); HubPortal._mintOrUnlock (349-355) decreases the source spoke's bridged principal and transfers M from the portal to the recipient (353). The core bridge accepts a message when 13 of the 19 current guardian keys sign it with ecrecover (Messages.sol 54-56, 93). The bridged principal of a spoke caps a single forged message; the portal's balance is the upper bound, and it holds 178,361,967 M at the block. The adapter and portal are UUPS proxies; M^0's admin can upgrade them, but the guardian verification is in the core bridge, so the guardians must move to post-quantum keys and the core must be upgraded before the adapter can check them.

### Checks

- eth_getCode at block 26,600,000: 141 bytes; EIP-1967 implementation 0x7f97e8d204a82633486eac545ff37984f643912c; admin slot empty; the implementation's _authorizeUpgrade in BridgeAdapter does not always revert, so upgradeable yes.
- Sourcify: the proxy is ERC1967Proxy; the implementation is WormholeBridgeAdapter, source from lib/m-portal-v2.
- Portal 0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd is an ERC-1967 proxy whose implementation 0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee is verified as HubPortal; mToken() is 0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b.
- value: the adapter holds 0 ETH and no priced tokens; the M token is not in tools/tokens.json, so the header value is $0. The portal's M balance is the amount a forged message can release, read by the balance check.
- The bridged principal per spoke (the exact cap on one message) is stored in HubPortal's spokeConfig mapping and is not read here; the portal balance is the upper bound.
- Ruled out: another verifier. The adapter's coreBridge is immutable and the only verification is parseAndVerifyVM at line 136.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.

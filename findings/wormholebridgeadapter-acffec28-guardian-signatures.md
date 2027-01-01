---
id: wormholebridgeadapter-acffec28-guardian-signatures
format: 2
title: M^0's Wormhole adapter releases M on forgeable guardian signatures
status: confirmed
severity: MEDIUM
justification: Forged guardian signatures release the M the portal holds; M^0's multisig can switch once a post-quantum bridge exists.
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
  admin: "0x48670b46380fe1645f0e3e821a25162db2589d19"
value:
  usd: 178361967
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Switch the hub portal to a post-quantum bridge adapter once one exists, or have Wormhole move its guardians to post-quantum keys.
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
- id: replay
  source: '0x7f97e8d204a82633486eac545ff37984f643912c'
  file: lib/m-portal-v2/evm/src/bridgeAdapters/wormhole/WormholeBridgeAdapter.sol
  line: 149
  has: if ($.consumedMessages[vm.hash]) revert MessageAlreadyConsumed(vm.hash);
  says: the adapter refuses a VAA it has already consumed, which a fresh forged VAA passes
  for:
  - notes
- id: emitter
  source: '0x7f97e8d204a82633486eac545ff37984f643912c'
  file: lib/m-portal-v2/evm/src/bridgeAdapters/wormhole/WormholeBridgeAdapter.sol
  line: 154
  has: if (vm.emitterAddress != $.remoteSenderPeer[sourceChainId]) revert UnsupportedSender(vm.emitterAddress);
  says: the adapter accepts only the stored sender peer as emitter, which is a field the guardians sign
  for:
  - notes
- id: chain-base
  call: '0xacffec28c4eee21c889a4e6c0704c540ed9d4fdd'
  fn: getChainId(uint256)(uint32)
  args:
  - 30
  is: 8453
  says: Wormhole chain 30 maps to M^0's chain 8453 (Base), one of six source chains configured
  for:
  - notes
- id: peer-base
  call: '0xacffec28c4eee21c889a4e6c0704c540ed9d4fdd'
  fn: getSenderPeer(uint32)(bytes32)
  args:
  - 8453
  is: '0x000000000000000000000000acffec28c4eee21c889a4e6c0704c540ed9d4fdd'
  says: the trusted sender on Base is the adapter's own address there
  for:
  - notes
- id: supported
  call: '0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd'
  fn: supportedBridgeAdapter(uint32,address)(bool)
  args:
  - 8453
  - '0xacffec28c4eee21c889a4e6c0704c540ed9d4fdd'
  is: true
  says: the portal accepts messages from this adapter for Base
  for:
  - what
  - notes
- id: portal-adapter-guard
  source: '0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee'
  file: lib/m-portal-v2/evm/src/Portal.sol
  line: 249
  has: _revertIfUnsupportedBridgeAdapter(sourceChainId, msg.sender);
  says: the portal takes a message only from an adapter supported for its source chain
  for:
  - notes
- id: portal-replay
  source: '0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee'
  file: lib/m-portal-v2/evm/src/Portal.sol
  line: 262
  has: if ($.processedMessages[messageId]) revert MessageAlreadyProcessed(messageId);
  says: the portal refuses a message id it has processed, which the message itself carries
  for:
  - notes
- id: receive-paused
  call: '0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd'
  fn: receivePaused()(bool)
  is: false
  says: receiving is not paused at the block
  for:
  - what
  - notes
- id: cross-base
  call: '0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd'
  fn: crossSpokeTokenTransferEnabled(uint32)(bool)
  args:
  - 8453
  is: true
  says: Base is a connected spoke, for which the portal tracks no bridged amount
  for:
  - justification
  - notes
- id: no-cap
  source: '0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee'
  file: lib/m-portal-v2/evm/src/HubPortal.sol
  line: 363
  has: if (spokeConfig.crossSpokeTokenTransferEnabled) return;
  says: for a connected spoke the unlock skips the bridged-amount cap
  for:
  - justification
  - notes
- id: upgrade
  source: '0x7f97e8d204a82633486eac545ff37984f643912c'
  file: lib/m-portal-v2/evm/src/bridgeAdapters/BridgeAdapter.sol
  line: 105
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(DEFAULT_ADMIN_ROLE) { }
  says: the holder of the default admin role upgrades the adapter
  for:
  - upgradeable
  - admin
  - notes
- id: admin-role
  call: '0xacffec28c4eee21c889a4e6c0704c540ed9d4fdd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x48670b46380fe1645f0e3e821a25162db2589d19'
  is: true
  says: 0x48670b46 holds the adapter's default admin role
  for:
  - admin
  - notes
- id: portal-admin
  call: '0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x48670b46380fe1645f0e3e821a25162db2589d19'
  is: true
  says: the same address holds the portal's default admin role
  for:
  - notes
- id: admin-safe
  call: '0x48670b46380fe1645f0e3e821a25162db2589d19'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin is a Safe with a threshold of 3
  for:
  - notes
- id: set-adapter
  source: '0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee'
  file: lib/m-portal-v2/evm/src/Portal.sol
  line: 309
  has: function setSupportedBridgeAdapter(uint32 destinationChainId, address bridgeAdapter, bool supported) external onlyRole(OPERATOR_ROLE) {
  says: the portal's operator can drop or add a bridge adapter per chain
  for:
  - action
  - justification
- id: portal-operator
  call: '0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xcfb72f136102559008e960aa33b94b2da94f3f88'
  is: true
  says: 0xcfb72f13 holds the portal's operator role
  for:
  - action
  - notes
- id: operator-safe
  call: '0xcfb72f136102559008e960aa33b94b2da94f3f88'
  fn: getThreshold()(uint256)
  is: 3
  says: the operator is a Safe with a threshold of 3
  for:
  - notes
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-3
- id: gset-quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: 13
  says: a message needs 13 of 19 guardians
  for:
  - what
  - evidence-3
- id: gset-index
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: guardian set 7 is current
  for:
  - notes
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
  - evidence-3
sources:
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeVAAv1 trusts parseAndVerifyVM (adapter 136), Messages.sol 93 ecrecover with 13/19 quorum; portal live (receivePaused false, adapter supported) and HubPortal 353 transfers held M"
  claims: "f81de3599b941df4c872473ebcbdb6b0cf56ee5f6c7b50a9802e43ffb0c58be5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the value changed: the hub portal this adapter can release from holds 178,361,967 M at the block (balance check), counted at M's $1 peg; the rest of the card is as before."
  claims: "2901d38f81ad49c8c55d4df78d35c26457935c6bf4de2eab2c301932b848a0e7"
related: [safe-48670b46-admin-owner-keys]
---

## What happens

M^0's Wormhole adapter accepts a transfer message when Wormhole's guardians sign it with ECDSA. It passes the message to M^0's hub portal, which releases the M it holds to the recipient. A quantum attacker who recovers 13 of the 19 guardian keys can sign such a message.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x7f97e8d204a82633486eac545ff37984f643912c#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verify the message before the adapter acts on it.
- The portal's token branch [unlocks M](https://etherscan.io/address/0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee#code) to the recipient, and the hub portal [transfers the M it holds](https://etherscan.io/address/0xf1c63a35b68a5513b97e05fa2e111d7cc55beaee#code).
- The core bridge [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA and needs 13 of the 19 current guardians.

## Reviewer notes

### Mechanism

executeVAAv1 (adapter 134-157) calls the core bridge's parseAndVerifyVM (136), requires the payload's target chain and adapter to be this portal's chain and this adapter, refuses a consumed VAA hash (149), maps the emitter chain to M^0's chain id and requires the emitter to be the stored sender peer (154), then calls the portal's receiveMessage. The portal (248-283) requires the adapter to be supported for that chain (249), not paused (receivePaused false), and a message id not yet processed (262); for a TokenTransfer it calls _receiveToken, which unlocks M to the recipient (696) or wraps it first. HubPortal._mintOrUnlock (349-355) decreases the spoke's bridged principal and transfers M (353), but the cap is skipped for a connected spoke (363). Target, emitter, message id, amount and recipient are all signed fields, so 13 forged guardian keys pass every guard. The core bridge recovers each signature with ecrecover and needs 13 of the 19 keys of guardian set 7 (Messages.sol 54-56, 93); it is upgraded only by guardian messages (see its card).

### Checks

- Six source chains are configured (Wormhole ids 1, 23, 30, 48, 63, 67 map to M^0 ids 1399811149, 42161, 8453, 143, 2288, 16661), each with this adapter supported on the portal. Solana, Arbitrum, Base and Monad are connected spokes with no cap, so one forged message can release up to the portal's whole balance of 178,361,967 M; ids 2288 and 16661 are isolated spokes capped by their bridged principal. Base is in the checks; the others read the same way.
- Upgrade and switch: the adapter and the portal are UUPS (BridgeAdapter.sol 105, Portal.sol 358), and the default admin role of both is held by Safe 0x48670b46 (threshold 3; the deployer's roles were revoked). The portal's operator, Safe 0xcfb72f13 (threshold 3), can drop or add an adapter per chain (309). The coreBridge address is immutable in the adapter. A pauser can pause receiving. The fix needs a post-quantum bridge to switch to, which does not exist yet: MEDIUM, like the NTT manager card.
- Value: the 178,361,967 M the hub portal holds (balance check), counted at M's $1 peg, as escrow. Cards of other verifiers in front of that portal count the same M: don't add them up. The adapter itself holds 0.000000003 ETH. The portal's orderBook 0xe39b012a, reached by fill and cancel reports, holds about 26.3 USDC and 2 wM at the block; its release logic was not read.
- Ruled out: another verifier; the only signature check is at 136.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-12: checked independently for #2178: read every guard from executeVAAv1 to the M transfer, the configured chains and caps, the admin and operator Safes and the guardian set; corrected the per-spoke cap note (four of six spokes are uncapped), set admin, rewrote action and justification to the multisig's switch; MEDIUM kept.
- 2026-12-25: value 0 to 178,361,967: M counted at its $1 peg (the owner, 2026-12-25).

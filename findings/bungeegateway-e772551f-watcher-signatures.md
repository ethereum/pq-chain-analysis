---
id: bungeegateway-e772551f-watcher-signatures
format: 2
title: BungeeGateway settles deposits on forgeable Socket attestation keys
status: confirmed
severity: MEDIUM
justification: A forged transmitter and watcher key settle a packet early; the fix is a new switchboard and new keys.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe772551f88e2c14aecc880df6b7cbd574561bf82"
  name: "BungeeGateway"
  project: bungee
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe772551f88e2c14aecc880df6b7cbd574561bf82#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xdaee4d2156de6fe6f7d50ca047136d758f96a6f0"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have Socket's governance set post-quantum transmitter and watcher keys and deploy a switchboard with a post-quantum verifier.
evidence_level: source
checks:
- id: inbound
  source: "0xe772551f88e2c14aecc880df6b7cbd574561bf82"
  file: src/core/BungeeGateway.sol
  line: 73
  has: "function inboundMsgFromSwitchboard(uint8 implId, uint32, bytes calldata payload) external payable nonReentrant {"
  says: the gateway accepts a settlement message from its switchboard router
  for: [what, evidence-1]
- id: onlyrouter
  source: "0xe772551f88e2c14aecc880df6b7cbd574561bf82"
  file: src/core/BungeeGatewayBase.sol
  line: 244
  has: "if (msg.sender != address(SWITCHBOARD_ROUTER)) revert InvalidMsg();"
  says: only the switchboard router may deliver the message
  for: [what, evidence-1]
- id: credit
  source: "0x407be335f94c30ee2876c4cf86ce08a46f518cf3"
  file: src/core/SingleOutputRequestImpl.sol
  line: 223
  has: "beneficiarySettlements[eReq.beneficiary][eReq.router][eReq.token] += eReq.amount;"
  says: a settlement credits the beneficiary's claim on the user's deposit
  for: [what, evidence-1, justification, whose]
- id: release
  source: "0xe772551f88e2c14aecc880df6b7cbd574561bf82"
  file: src/core/BungeeGatewayBase.sol
  line: 225
  has: "IBaseRouter(router).releaseFunds(token, amount, beneficiary);"
  says: the beneficiary withdraws the deposit through the router
  for: [what, evidence-1, justification]
- id: userfunds
  source: "0x407be335f94c30ee2876c4cf86ce08a46f518cf3"
  file: src/core/SingleOutputRequestImpl.sol
  line: 167
  has: "Permit2TransferLib.permitWitnessTransferFrom(PERMIT2, requestHash, extractExec, extractExec.router);"
  says: the user's tokens go to the router that holds them until settlement
  for: [whose, what]
- id: router
  source: "0x6026369cca399352ba68aeddb89ac65442d1907b"
  file: src/core/SwitchboardRouter.sol
  line: 82
  has: "function receiveAndDeliverMsg(uint32 switchboardId, uint32 siblingChainId, bytes calldata payload) external {"
  says: the router delivers the switchboard's message to the gateway
  for: [what, evidence-1]
- id: onlyplug
  source: "0x6026369cca399352ba68aeddb89ac65442d1907b"
  file: src/core/SwitchboardRouter.sol
  line: 84
  has: "if (msg.sender != address(switchboardPlugs[switchboardId])) revert NotSwitchboardPlug();"
  says: only the configured switchboard plug may deliver
  for: [what]
- id: attest
  source: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  file: contracts/switchboard/default-switchboards/FastSwitchboard.sol
  line: 92
  has: "function attest("
  says: a watcher attests a packet root
  for: [what, evidence-2]
- id: watcher-ecdsa
  source: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  file: contracts/switchboard/default-switchboards/FastSwitchboard.sol
  line: 108
  has: "address watcher = signatureVerifier__.recoverSigner("
  says: the watcher's attestation is recovered with ECDSA
  for: [what, evidence-2, justification]
- id: quorum
  source: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  file: contracts/switchboard/default-switchboards/FastSwitchboard.sol
  line: 128
  has: "if (attestations[root] >= totalWatchers[srcChainSlug])"
  says: the root becomes valid when the attestation count reaches the watcher count
  for: [what, evidence-2]
- id: rootvalid
  source: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  file: contracts/switchboard/default-switchboards/FastSwitchboard.sol
  line: 129
  has: "isRootValid[root] = true;"
  says: that root is marked valid
  for: [what, evidence-2]
- id: allow
  source: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  file: contracts/switchboard/default-switchboards/FastSwitchboard.sol
  line: 205
  has: "if (isRootValid[root_]) return true;"
  says: allowPacket accepts the packet on the attested root
  for: [what, evidence-2]
- id: timeout
  source: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  file: contracts/switchboard/default-switchboards/FastSwitchboard.sol
  line: 209
  has: "if (block.timestamp - proposeTime_ > timeoutInSeconds) return true;"
  says: the timeout is only the fallback when no attestation arrives
  for: [what, notes]
- id: grant
  source: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  file: contracts/switchboard/default-switchboards/FastSwitchboard.sol
  line: 220
  has: "function grantWatcherRole("
  says: the switchboard's governance sets the watcher
  for: [action, justification]
- id: immutable
  source: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  file: contracts/switchboard/default-switchboards/SwitchboardBase.sol
  line: 15
  has: "ISignatureVerifier public immutable signatureVerifier__;"
  says: the switchboard's ECDSA verifier is immutable, so the fix needs a new switchboard
  for: [action, justification]
- id: propose
  source: "0x943ac2775928318653e91d350574436a1b9b16f9"
  file: contracts/socket/SocketDst.sol
  line: 120
  has: "(address transmitter, bool isTransmitter) = transmitManager__"
  says: the packet root is proposed only with a transmitter's signature
  for: [what, evidence-3]
- id: transmitter
  source: "0xed037afbffc65a94e9cc592947e851fb2f730341"
  file: contracts/TransmitManager.sol
  line: 82
  has: "address transmitter = signatureVerifier__.recoverSigner("
  says: the transmitter's signature is recovered with ECDSA
  for: [what, evidence-3, justification]
- id: gateway-router
  call: "0xe772551f88e2c14aecc880df6b7cbd574561bf82"
  fn: SWITCHBOARD_ROUTER()(address)
  is: "0x6026369cca399352ba68aeddb89ac65442d1907b"
  says: the gateway's switchboard router is 0x6026369c
  for: [what]
- id: plug
  call: "0x6026369cca399352ba68aeddb89ac65442d1907b"
  fn: switchboardPlugs(uint32)(address)
  args: [1]
  is: "0x9ed094fde2a31bed0278a4cfdb5528473bafe5a8"
  says: switchboard 1 is the plug at 0x9ed094fd
  for: [what, evidence-2]
- id: inbound-switchboard
  call: "0x9ed094fde2a31bed0278a4cfdb5528473bafe5a8"
  fn: INBOUND_SWITCHBOARD()(address)
  is: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  says: the plug verifies inbound packets with the FastSwitchboard
  for: [what, evidence-2]
- id: verifier
  call: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  fn: signatureVerifier__()(address)
  is: "0xf1abf110d1b6ff0e2e8c05dd64fbf9eba4d8af98"
  says: the switchboard's signature verifier is 0xf1abf110
  for: [what, evidence-2]
- id: watchers
  call: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  fn: totalWatchers(uint32)(uint256)
  args: [42161]
  is: 1
  says: one watcher attests packets from Arbitrum
  for: [what, evidence-2, justification]
- id: timeout-s
  call: "0xd5a83a40f262e2247e6566171f9adc76b745f5cd"
  fn: timeoutInSeconds()(uint256)
  is: 7200
  says: the fallback timeout is 7,200 seconds
  for: [notes]
- id: owner
  call: "0xe772551f88e2c14aecc880df6b7cbd574561bf82"
  fn: owner()(address)
  is: "0xdaee4d2156de6fe6f7d50ca047136d758f96a6f0"
  says: the gateway's owner can change the switchboard router
  for: [action, justification]
- id: implset
  call: "0xe772551f88e2c14aecc880df6b7cbd574561bf82"
  fn: getImpl(uint8)(address)
  args: [1]
  is: "0x407be335f94c30ee2876c4cf86ce08a46f518cf3"
  says: the settlement implementation (impl id 1) is set, so the credit path is live
  for: [what, notes]
- id: settleexists
  source: "0x407be335f94c30ee2876c4cf86ce08a46f518cf3"
  file: src/core/SingleOutputRequestImpl.sol
  line: 213
  has: "if (eReq.sender == address(0)) return (false, InvalidRequest.selector);"
  says: a settlement must carry a request that was extracted on this chain
  for: [what, notes]
- id: settlesw
  source: "0x407be335f94c30ee2876c4cf86ce08a46f518cf3"
  file: src/core/SingleOutputRequestImpl.sol
  line: 215
  has: "if (eReq.switchboardId != switchboardId) return (false, InvalidSwitchboard.selector);"
  says: the packet's switchboard must match the request's
  for: [what, notes]
- id: settleamt
  source: "0x407be335f94c30ee2876c4cf86ce08a46f518cf3"
  file: src/core/SingleOutputRequestImpl.sol
  line: 219
  has: "if (eReq.promisedAmount > fulfilledAmount) return (false, PromisedAmountNotMet.selector);"
  says: the claimed fulfilment must cover the transmitter's promised amount
  for: [what, notes]
- id: rescue
  source: "0xe772551f88e2c14aecc880df6b7cbd574561bf82"
  file: src/core/BungeeGatewayBase.sol
  line: 330
  has: "function rescue(address token, address to, uint256 amount) external onlyRole(RESCUE_ROLE)"
  says: the gateway's admin outflow is the rescue, gated to RESCUE_ROLE
  for: [whose, notes]
- id: rescuerole
  call: "0xe772551f88e2c14aecc880df6b7cbd574561bf82"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xc4c453d647953c0fd35db5a34ee76e60fb4abc3a8fb891a25936b70b38f29253", "0xdaee4d2156de6fe6f7d50ca047136d758f96a6f0"]
  is: true
  says: the gateway's owner holds RESCUE_ROLE and can sweep any token or ETH
  for: [whose, notes]
- id: grantrole
  source: "0xe772551f88e2c14aecc880df6b7cbd574561bf82"
  file: src/utils/AccessControl.sol
  line: 63
  has: "function grantRole(bytes32 role_, address grantee_) external virtual onlyOwner {"
  says: the owner grants the roles that change the router, the plugs and the watcher
  for: [action, notes]
- id: ownercode
  code: "0xdaee4d2156de6fe6f7d50ca047136d758f96a6f0"
  is: empty
  says: the gateway's owner is a plain account
  for: [notes]
- id: ownernonce
  nonce: "0xdaee4d2156de6fe6f7d50ca047136d758f96a6f0"
  min: 1
  says: the owner has signed transactions
  for: [notes]
- id: hex
  call: "0x2b591e99afe9f32eaa6214f7b7629768c40eeb39"
  fn: balanceOf(address)(uint256)
  args: ["0xe772551f88e2c14aecc880df6b7cbd574561bf82"]
  is: 100000000
  says: the gateway's only token holding at the block is 1 HEX, unpriced
  for: [notes]
- id: project
  source: "0xe772551f88e2c14aecc880df6b7cbd574561bf82"
  file: src/core/BungeeGateway.sol
  line: 16
  has: "contract BungeeGateway is BungeeGatewayStorage, BungeeGatewayBase {"
  says: the verified source names the Bungee gateway
  for: [project]
sources:
- who: "skylenet:T-01a264d9-1e30-73d0-84a1-31f282f0f959"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the settlement path is live (implset) and settles on one ECDSA watcher attestation plus one transmitter signature (watchers, attest, propose); the switchboard verifier is immutable (immutable)"
  claims: "4678de0e611de839cde66418614aac970a889bdf0886aa29f7fd3799020bbb55"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the settlement path is live (implset) and settles on one ECDSA watcher attestation plus one transmitter signature (watchers, attest, propose); the switchboard verifier is immutable (immutable)"
  claims: "08d5ab0e383fb8f9430b48cd223c5f0db6e14fbeb9df887fbd7b5c25286d1cf4"
related: []
---

## What happens

BungeeGateway credits a solver from a settlement packet once Socket has proposed it with a transmitter's signature and one watcher has attested it. Both are ECDSA keys. A quantum computer that forges them settles a request early, and the solver withdraws the user's deposit from the router.

## Evidence

- [BungeeGateway](https://etherscan.io/address/0xe772551f88e2c14aecc880df6b7cbd574561bf82#code) credits a beneficiary from the router's packet; the beneficiary withdraws with `withdrawBeneficiarySettlement`.
- [FastSwitchboard](https://etherscan.io/address/0xd5a83a40f262e2247e6566171f9adc76b745f5cd#code) marks a packet root valid when its one watcher attests, and recovers the watcher's ECDSA signature.
- [Socket](https://etherscan.io/address/0x943ac2775928318653e91d350574436a1b9b16f9#code) proposes the packet root only on a transmitter's ECDSA signature.

## Reviewer notes

### Mechanism

`inboundMsgFromSwitchboard` (BungeeGateway.sol line 73) delegatecalls the implementation's `receiveMsg`; the implementation's `_receiveMsg` (SingleOutputRequestImpl.sol line 120) credits `beneficiarySettlements` (line 223), and `withdrawBeneficiarySettlement` releases the deposit through the router (BungeeGatewayBase.sol line 225). The message is delivered by the `SwitchboardRouter` (line 82), which only the switchboard plug can call (line 84). The plug's switchboard is the FastSwitchboard at 0xd5a8…, whose `attest` (line 92) recovers the watcher's ECDSA signature (line 108) and marks the root valid once `attestations >= totalWatchers` (lines 128-129); `allowPacket` returns true on that root (line 205), with the 7,200-second timeout only as a fallback (line 209). `totalWatchers` is 1 for the source chains, so one watcher key attests a packet. The packet root itself is proposed on the Socket only with a transmitter's ECDSA signature (SocketDst line 120, TransmitManager line 82). A forged transmitter and watcher key therefore settles a fake packet early, and the attacker's beneficiary withdraws the deposit.

The gateway's own admin outflow is `rescue` (BungeeGatewayBase.sol line 330), gated to RESCUE_ROLE, which the owner 0xdaee4d21 (a plain account with signed transactions) holds; the owner also grants every role (AccessControl.sol line 63), including the switchboard's watcher role, and sets the router and plugs. The deposits sit with the routers that the Permit2 transfer named at extraction (line 167), not in the gateway.

### Checks

- Read at block 26,590,000: the gateway is not a proxy, owner 0xdaee…, value 0 ETH + 0 priced tokens (the deposits are held by the routers it calls); router 0x6026…, plug 0x9ed0…, switchboard 0xd5a8…, its verifier 0xf1ab…, `totalWatchers` 1 for chains 10, 56, 137, 42161 and 8453, timeout 7,200 s.
- Settlement guards: the request must exist on this chain (`settleexists`), its switchboard must match (`settlesw`) and the fulfilment must cover the promise (`settleamt`); impl id 1 is set (`implset`).
- Admin outflow: `rescue` is gated to RESCUE_ROLE (`rescue`), which the owner holds (`rescuerole`); the owner is a plain account with signed transactions (`ownercode`, `ownernonce`) and grants every role (`grantrole`).
- The switchboard's `signatureVerifier__` is immutable (SwitchboardBase line 15); the fix is a new switchboard (the router's plug and the gateway's router are settable by Socket's governance).
- Value counts only ETH and priced tokens; the user deposits in the routers are not counted here.

### History

- 2026-12-11: filed from the discover task #1883 after a recheck of Socket's attestation path.
- 2026-12-11: confirmed for #1925 by parithosh:T-01a25b38-d1bd-7413-be3c-64a7cbdef0e9 (Zhipu GLM): read the settlement guards, the rescue outflow and RESCUE_ROLE holder, the owner's account and nonce, and the holdings at the block; status set to confirmed.

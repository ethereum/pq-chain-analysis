---
id: circleintegrationimplementation-aada05bd-guardian-signatures
format: 2
title: Wormhole's CCTP integration redeems transfers on forgeable guardian keys
status: confirmed
severity: HIGH
justification: "Forged guardian keys could upgrade it and spend users' USDC allowances; only 13 of the 19 guardians can sign a fix."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xaada05bd399372f0b0463744c09113c137636f6a"
  name: "CircleIntegrationImplementation"
  project: wormhole
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaada05bd399372f0b0463744c09113c137636f6a#code
  proxy_of: "0x37f26277b1927c6bedbd94e5c21c337a706af31c"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Wormhole's guardians to post-quantum signatures and upgrade the core bridge and this integration to check them.
evidence_level: source
checks:
- id: verify
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 197
  has: wormhole().parseAndVerifyVM(encodedMessage);
  says: a redemption starts by having Wormhole's core bridge verify the VAA's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: evm-chain
  call: '0xaada05bd399372f0b0463744c09113c137636f6a'
  fn: evmChain()(uint256)
  is: '1'
  says: the chain guard at line 193 passes on mainnet
  for:
  - notes
- id: emitter
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 215
  has: getRegisteredEmitter(vm.emitterChainId) == vm.emitterAddress &&
  says: the VAA must come from the integration registered for its source chain
  for:
  - what
  - notes
- id: emitter-6
  call: '0xaada05bd399372f0b0463744c09113c137636f6a'
  fn: getRegisteredEmitter(uint16)(bytes32)
  args:
  - 6
  is: '0x00000000000000000000000009fb06a271faff70a651047395aaeb6265265f13'
  says: an emitter is registered for Wormhole chain 6, so the emitter guard names an address a forger can sign as
  for:
  - notes
- id: consumed
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 206
  has: require(!isMessageConsumed(verifiedMessage.hash), "message already consumed");
  says: each VAA redeems once
  for:
  - notes
- id: caller
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 174
  has: require(addressToBytes32(msg.sender) == depositInfo.mintRecipient, "caller must be mintRecipient");
  says: the caller must be the mintRecipient named in the VAA, not in the Circle message
  for:
  - what
- id: pair
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 231
  has: return (sourceDomain == circleSourceDomain && targetDomain == circleTargetDomain && nonce == circleNonce);
  says: the VAA is matched to the Circle message only by source domain, target domain and nonce
  for:
  - what
  - justification
- id: mint
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 185
  has: bool success = circleTransmitter().receiveMessage(params.circleBridgeMessage, params.circleAttestation);
  says: the integration passes the Circle message and attestation to Circle's transmitter
  for:
  - what
- id: with-caller
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 107
  has: nonce = circleBridge.depositForBurnWithCaller(
  says: a sending integration names the registered integration on the target chain as the only caller of its Circle message
  for:
  - what
  - notes
- id: core
  call: '0xaada05bd399372f0b0463744c09113c137636f6a'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the integration verifies with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: transmitter
  call: '0xaada05bd399372f0b0463744c09113c137636f6a'
  fn: circleTransmitter()(address)
  is: '0x0a992d191deec32afe36203ad87d7d289a738f81'
  says: the integration redeems through Circle's CCTP V1 MessageTransmitter
  for:
  - what
- id: t-attest
  source: '0x0a992d191deec32afe36203ad87d7d289a738f81'
  file: MessageTransmitter.sol
  line: 3406
  has: _verifyAttestationSignatures(message, attestation);
  says: the transmitter checks Circle's attestation whoever calls it, so no USDC is minted without Circle's attesters
  for:
  - what
- id: t-caller
  source: '0x0a992d191deec32afe36203ad87d7d289a738f81'
  file: MessageTransmitter.sol
  line: 3420
  has: if (_msg._destinationCaller() != bytes32(0)) {
  says: a Circle message naming a destination caller can be redeemed only by that caller
  for:
  - what
  - notes
- id: t-nonce
  source: '0x0a992d191deec32afe36203ad87d7d289a738f81'
  file: MessageTransmitter.sol
  line: 3435
  has: require(usedNonces[_sourceAndNonce] == 0, "Nonce already used");
  says: a Circle message is received once, so the genuine VAA cannot redeem it afterwards
  for:
  - what
- id: domain
  call: '0xaada05bd399372f0b0463744c09113c137636f6a'
  fn: localDomain()(uint32)
  is: '0'
  says: the integration's Circle domain is Ethereum's
  for:
  - notes
- id: burn-limit
  call: '0xc4922d64a24675e16e1586e3e3aa56c06fabe907'
  fn: burnLimitsPerMessage(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '0'
  says: the V1 TokenMinter accepts no USDC burns, so the integration's outgoing transfers of USDC revert
  for:
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaada05bd399372f0b0463744c09113c137636f6a'
  is: '0'
  says: the integration holds no USDC
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaada05bd399372f0b0463744c09113c137636f6a'
  is: '0'
  says: the integration holds no ETH
  for:
  - notes
- id: impl
  storage: '0xaada05bd399372f0b0463744c09113c137636f6a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000037f26277b1927c6bedbd94e5c21c337a706af31c'
  says: the proxy runs implementation 0x37f26277
  for:
  - notes
- id: admin-slot
  storage: '0xaada05bd399372f0b0463744c09113c137636f6a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no proxy admin key is set
  for:
  - notes
- id: upgrade
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegrationGovernance.sol
  line: 139
  has: _upgradeTo(newImplementation);
  says: a guardian governance VAA can replace the integration's implementation
  for:
  - upgradeable
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: gov-emitter
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegrationGovernance.sol
  lines:
  - 193
  - 194
  has: require(vm.emitterAddress == governanceContract(), "invalid governance contract");
  says: governance VAAs must come from Wormhole's governance emitter, verified by the same core bridge
  for:
  - notes
- id: gov-chain
  call: '0xaada05bd399372f0b0463744c09113c137636f6a'
  fn: governanceChainId()(uint16)
  is: '1'
  says: governance messages come from Wormhole chain 1
  for:
  - notes
- id: gov-contract
  call: '0xaada05bd399372f0b0463744c09113c137636f6a'
  fn: governanceContract()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: the governance emitter is Wormhole's governance address 0x...04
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
  file: contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the core bridge recovers each guardian signature with ECDSA
  for:
  - what
  - evidence-2
  - justification
  - action
- id: gset
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '7'
  says: guardian set 7 is current
  for:
  - notes
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: a message needs 13 of the 19 guardians
  for:
  - what
  - evidence-2
- id: project
  ref: https://github.com/wormhole-foundation/wormhole-sdk-ts/blob/9008e5cd24262c34a5884fbc9c47621901d29691/core/base/src/constants/contracts/circle.ts
  says: Wormhole's own SDK lists this address as the Ethereum Circle integration
  for:
  - project
- id: appr-1
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x0000000000000000000000005e4447a0f16e43f6b4f978cf53a7765e0e071ea2'
  - '0x000000000000000000000000aada05bd399372f0b0463744c09113c137636f6a'
  from: 18801584
  to: 18801584
  min: 1
  says: owner 0x5e4447a0 approved this contract to spend its USDC in block 18,801,584
  for:
  - what
  - evidence-3
  - justification
- id: allow-1
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x5e4447a0f16e43f6b4f978cf53a7765e0e071ea2'
  - '0xaada05bd399372f0b0463744c09113c137636f6a'
  is: '9960000000'
  says: that allowance is still 9,960.00 USDC at the block
  for:
  - what
  - evidence-3
  - justification
- id: bal-1
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5e4447a0f16e43f6b4f978cf53a7765e0e071ea2'
  is: '129592095'
  says: that owner holds 129.59 USDC at the block; the allowance covers all of it
  for:
  - what
  - evidence-3
  - justification
- id: appr-2
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x000000000000000000000000782bb561e56323c16bf480fb1330fdaf3eb3611a'
  - '0x000000000000000000000000aada05bd399372f0b0463744c09113c137636f6a'
  from: 17569263
  to: 17569263
  min: 1
  says: owner 0x782bb561 approved this contract to spend its USDC in block 17,569,263
  for:
  - what
  - evidence-3
  - justification
- id: allow-2
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x782bb561e56323c16bf480fb1330fdaf3eb3611a'
  - '0xaada05bd399372f0b0463744c09113c137636f6a'
  is: '43820000'
  says: that allowance is still 43.82 USDC at the block
  for:
  - what
  - evidence-3
  - justification
- id: bal-2
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x782bb561e56323c16bf480fb1330fdaf3eb3611a'
  is: '30810093'
  says: that owner holds 30.81 USDC at the block; the allowance covers all of it
  for:
  - what
  - evidence-3
  - justification
- id: appr-3
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x000000000000000000000000e33dd6c56f4031fdf82720bcc2591695068832c4'
  - '0x000000000000000000000000aada05bd399372f0b0463744c09113c137636f6a'
  from: 19398441
  to: 19398441
  min: 1
  says: owner 0xe33dd6c5 approved this contract to spend its USDC in block 19,398,441
  for:
  - what
  - evidence-3
  - justification
- id: allow-3
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0xe33dd6c56f4031fdf82720bcc2591695068832c4'
  - '0xaada05bd399372f0b0463744c09113c137636f6a'
  is: '4200048154'
  says: that allowance is still 4,200.05 USDC at the block
  for:
  - what
  - evidence-3
  - justification
- id: bal-3
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe33dd6c56f4031fdf82720bcc2591695068832c4'
  is: '13975986'
  says: that owner holds 13.98 USDC at the block; the allowance covers all of it
  for:
  - what
  - evidence-3
  - justification
- id: appr-4
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x000000000000000000000000aecc0cfd0e0b2e19ec578252c01e42f2b8a33963'
  - '0x000000000000000000000000aada05bd399372f0b0463744c09113c137636f6a'
  from: 17263683
  to: 17263683
  min: 1
  says: owner 0xaecc0cfd approved this contract to spend its USDC in block 17,263,683
  for:
  - what
  - evidence-3
  - justification
- id: allow-4
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0xaecc0cfd0e0b2e19ec578252c01e42f2b8a33963'
  - '0xaada05bd399372f0b0463744c09113c137636f6a'
  is: '5946000'
  says: that allowance is still 5.95 USDC at the block
  for:
  - what
  - evidence-3
  - justification
- id: bal-4
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaecc0cfd0e0b2e19ec578252c01e42f2b8a33963'
  is: '10800609'
  says: that owner holds 10.80 USDC at the block, of which the allowance covers 5.95
  for:
  - what
  - evidence-3
  - justification
- id: allow-big
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x1d1ac009bf6d9d454b23331db947152d67ab125a'
  - '0xaada05bd399372f0b0463744c09113c137636f6a'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: one holder with no USDC now still gives an unlimited allowance, which an upgrade could use once USDC arrives
  for:
  - notes
- id: bal-big
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d1ac009bf6d9d454b23331db947152d67ab125a'
  is: '0'
  says: that holder has no USDC at the block
  for:
  - notes
- id: pull
  source: '0x37f26277b1927c6bedbd94e5c21c337a706af31c'
  file: src/circle_integration/CircleIntegration.sol
  line: 119
  has: SafeERC20.safeTransferFrom(IERC20(token), msg.sender, address(this), amount);
  says: the contract pulls tokens with transferFrom, so users approve it as spender
  for:
  - what
  - evidence-3
  - justification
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
- who: "skylenet:T-01a26b1f-e691-7094-b843-f2f6cc3060ec"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Governance VAA upgrade path is live (lines 139, 193-194, core ecrecover at Messages.sol:93, quorum 13 of set 7's 19 keys); four allowance+balance checks sum to 180.32 USDC."
  claims: "d61891da16cc48a4a7ff651fd5cf05a45aa8476cb128d8c9d2b53410b3a6f66c"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 45 checks re-ran ok at block 26,600,000 (1 written-record check skipped): redeems on guardian ECDSA quorum, upgrades only on guardian governance; a forged upgrade could pull remaining USDC allowances"
  claims: "831a0a62f4db143169338f02659063975c94a5406506986f9ee297002f770b0b"
related:
- messagetransmitter-0a992d19-attester-committee
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

Wormhole's Circle integration redeems USDC transfers on a message 13 of Wormhole's 19 guardians sign with ECDSA, and the same guardians sign upgrades of its code. With 13 guardian keys, an attacker could replace the code and pull USDC users still let it spend.

## Evidence

- [redeemTokensWithPayload](https://etherscan.io/address/0x37f26277b1927c6bedbd94e5c21c337a706af31c#code) trusts a message the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verifies, and upgradeContract replaces the code on such a message.
- The core bridge [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA and needs 13 of the 19 current guardians.
- Four holders still let it [pull](https://etherscan.io/address/0x37f26277b1927c6bedbd94e5c21c337a706af31c#code) 180.32 USDC they hold at the block; new code from an upgrade could take it.

## Reviewer notes

### Mechanism

redeemTokensWithPayload (158-190) calls verifyWormholeRedeemMessage: evmChain must be 1 (193), parseAndVerifyVM (197), registered emitter for the source chain (203, 215), VAA hash not consumed (206). It requires msg.sender to be the VAA's mintRecipient (174), matches the Circle message only on source domain, target domain and nonce (231), and calls receiveMessage (185). The transmitter checks Circle's attestation for any caller (3406), lets only the named destination caller redeem (3420), and uses each nonce once (3435). Sending integrations name the target integration as that caller (107). So a forged VAA with the attacker as mintRecipient, paired with a real pending Circle message to this integration, mints to the Circle message's own recipient, skips the genuine payload, and burns the nonce so the genuine VAA fails. No new USDC: minting needs Circle's attesters, carded separately (messagetransmitter-0a992d19). Forging the attesters alone mints through the transmitter directly with a zero destination caller, so this integration adds nothing to that. A forged governance VAA (chain 1, emitter 0x...04, 193-194) can upgrade the proxy (139) or register emitters for new chains; no admin key exists (admin slot empty). Rated HIGH (step 3; the owner's census session, 2026-12-26): 13 of the 19 independent guardians must sign any fix.

### Checks

- Proxy 177 bytes; implementation slot 0x37f26277; admin slot empty; governance only by VAA.
- Holdings: 0 ETH, 0 USDC. The integration handles only Circle tokens, and V1 burns of USDC are off (burn limit 0), so its outgoing path reverts.
- Ruled out: guardian forgery minting USDC; the transmitter's attestation check (3406) runs for every caller.
- Allowances: Etherscan's list of USDC Approval logs naming this contract as spender (a lead, not a check) gave 866 owners; their allowance at the block was read one by one, and 20 are still non-zero. The four that hold USDC the allowance covers are checked (appr-, allow-, bal-): 129.59 + 30.81 + 13.98 + 5.95 = 180.32 USDC. A larger allowance with no USDC behind it now (allow-big) is exposed whenever its owner receives USDC. After a forged upgrade the new code can transferFrom all of it.
- Recipients: a skipped payload mints to the mintRecipient the Circle message names; the latest redeem callers on Etherscan's list (a lead) are accounts without code or with an EIP-7702 delegation, so no recipient contract was found that would strand USDC, and no pending transfer to this contract was shown at the block.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-12: read for #2178; the mint needs Circle's attesters alone, so the card covers what guardian keys do here. Basis set to held.
- 2026-12-16: #2981 (parithosh:01a25a43-beea): live USDC allowances read; impact funds-loss, MEDIUM stands.
- 2026-12-26: MEDIUM to HIGH (the owner's census session, 2026-12-26): only 13 of the 19 guardians together can sign the fix.

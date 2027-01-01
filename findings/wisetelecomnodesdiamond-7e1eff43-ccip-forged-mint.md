---
id: wisetelecomnodesdiamond-7e1eff43-ccip-forged-mint
format: 2
title: "Forged CCIP messages mint wtnUSDC shares without backing"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signer keys mint shares at will; the router is fixed, so only the master's upgrade can change the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  name: "WiseTelecomNodesDiamond"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7e1eff4301defc24936470b30bd1c686d2a295dc#code
  proxy_of:
  copies: 3
  family: '0x66af7b80ad82b28fa38169c114eca97f1a55a3947ccaa68367eda0abe463a6c1'
  upgradeable: "yes"
  admin: "0x5625d44b10f4232a8cf2aee7f79318b60567681d"
value:
  usd: 6181
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Route the receiving function to a facet that checks a post-quantum signature, once CCIP offers one."
evidence_level: executed
checks:
- id: router-gate
  source: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  file: "src/diamond/vault/helpers/WiseTelecomNodesCrossChainHelper.sol"
  line: 322
  has: 'msg.sender == ccipRouter,'
  says: "a message counts only when CCIP's router delivers it"
  for: [what, evidence-1]
- id: peer-gate
  source: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  file: "src/diamond/vault/helpers/WiseTelecomNodesCrossChainHelper.sol"
  line: 339
  has: 'crossChainPeer[srcChainSelector] == srcPeer,'
  says: "and only from the peer it has on file for that chain"
  for: [what, notes]
- id: mint
  source: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  file: "src/diamond/vault/helpers/WiseTelecomNodesCrossChainHelper.sol"
  line: 386
  has: '_mint('
  says: "the vault then mints the amount the message states to the account it names"
  for: [what, evidence-1]
- id: router
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  fn: "ccipRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "its router is CCIP's router"
  for: [what, evidence-2, notes]
- id: router-once
  source: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  file: "src/diamond/vault/helpers/WiseTelecomNodesCrossChainHelper.sol"
  line: 64
  has: 'ccipRouter == ZERO_ADDRESS,'
  says: "the router can be set only once"
  for: [justification, notes]
- id: peer
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  fn: "crossChainPeer(uint64)(address)"
  args: ["4949039107694359620"]
  is: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  says: "its peer on Arbitrum"
  for: [what, notes]
- id: peer-on
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  fn: "crossChainPeerEnabled(uint64)(bool)"
  args: ["4949039107694359620"]
  is: true
  says: "that peer is enabled, so the route is open"
  for: [what, notes]
- id: ramp
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["4949039107694359620", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
  is: true
  says: "the router lists off-ramp 0x26d3681d for Arbitrum"
  for: [what, evidence-2, notes]
- id: recover
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 318
  has: 'address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);'
  says: "that off-ramp recovers each commit signature with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: quorum
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 288
  has: 'if (rs.length != configInfo.F + 1) revert WrongNumberOfSignatures();'
  says: "a report carries exactly F+1 signatures; the next read gives F = 5"
  for: [what, evidence-2, notes]
- id: membership
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 321
  has: 'if (oracle.role != Role.Signer) revert UnauthorizedSigner();'
  says: "each recovered signer must hold the Signer role"
  for: [what, notes]
- id: transmitter
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 275
  has: 'transmitter.role == Role.Transmitter'
  says: "only a configured transmitter may send a report"
  for: [what, notes]
- id: config
  call: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  data: "0xc673e5840000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000a4629e22851b5fc99f512c204ca08926586e4596b20309d2044cc6caab70b00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008c8167acfa0dc624e88054f5f4f92853ff0300cb000000000000000000000000d33e2ea7f20e734617db6261105fb392dfe5e3ef0000000000000000000000008c027d245d800f9887adb0a0bf23fb0816fc3d83000000000000000000000000376038c76d067eae5cefa1042dd7fd382f9ebc61000000000000000000000000d7956c40e387ea45a0b28df568353436e869b4a7000000000000000000000000c3cfa4ff2a4b4fe39cf7ffdcdd44584ce57d244b0000000000000000000000000fab8d0907d1349bb9e21af4c42bdfb52ca03ce00000000000000000000000002d2251fac6871df405450337e327683822bafc5200000000000000000000000021e0fd5bc82a8760abfb9faa3ceedc5e7a77b6bf0000000000000000000000007502128af7a58e9906696ea6b60434f75d0026e00000000000000000000000000de127a00242d8b7b477df58656ffbb12783546800000000000000000000000064ef6a50875b1d9824e8e51ec1cad93c559e8e260000000000000000000000001e78d24845a94dd27cc2c746fc920a3958eca29f0000000000000000000000006ec3b0c8604043f78f8fc425a5ca47fcf4b3404d000000000000000000000000a761c71063cbdd6bce3d83b6da19bbac10aa23f7000000000000000000000000c4940a913488e924820a66dabcd0cf33830b8c1d0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000ccad6836e9e3c05f737573c4a4ca8b311a684df2000000000000000000000000be004180112433deb2f9ccb3ed17920bd13ca2ba000000000000000000000000802d353c5d8b1865f73f6669e48e7c4b752853eb000000000000000000000000ceeb4c3b08a10b4ee3dbb83996c14454d425e37f00000000000000000000000019d5d543878ce0163874faf3b5a8f8aa12bea03e00000000000000000000000069a0720c66a1f9c8893b9982ba1578ddf6137546000000000000000000000000564a5b77edc6e66b32f108b9b8df63a4e6b7ab440000000000000000000000006b0f53dadc2ce610b963788f8014ffed1b818fb4000000000000000000000000796dbe6593e339d76ad5d59ad5845951560718490000000000000000000000006d955d32713abaa10c34f27d9f5608bb737119840000000000000000000000000ee05ab47c2d68dbc821d205d876955b2289d9fb0000000000000000000000007ca4321170ede03dacf21cd2d57945226c93839a0000000000000000000000002ed0c5eedc30985feecbaa446fbc80e34742d217000000000000000000000000b0a0a0d9f00813c5e1ccd5f677263c0bc156093f00000000000000000000000066ed924143d3a20382cd70bf73813070fffe7d8c0000000000000000000000001374fe931e49b15e397a15244eb2d3dc86219bd1"
  says: "the commit plugin: F = 5, 16 signers, 16 accounts that may send reports"
  for: [what, evidence-2, notes]
- id: symbol
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  fn: "symbol()(string)"
  is: "wtnUSDC"
  says: "the vault's share symbol"
  for: [what]
- id: supply
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  fn: "totalSupply()(uint256)"
  is: 854936825170
  says: "854,936 wtnUSDC exist"
  for: [evidence-3, notes]
- id: delivers
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  data: "0x85572ffb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000044ae84d8e9a3744400000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000007e1eff4301defc24936470b30bd1c686d2a295dc000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000c0ffee77000000000000000000000000000000000000000000000000000000c70e34ad520000000000000000000000000000000000000000000000000000000000000000"
  from: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  is: "0x"
  says: "on the router's word the vault mints 854,936 wtnUSDC to an account the message names"
  for: [what, evidence-3, justification]
- id: delivers-other
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  data: "0x85572ffb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000030900000000000000000000000000000000000000000000000044ae84d8e9a3744400000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000200000000000000000000000007e1eff4301defc24936470b30bd1c686d2a295dc000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000c0ffee77000000000000000000000000000000000000000000000000000000c70e34ad520000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "the same call from another account is refused"
  for: [evidence-3, notes]
- id: master
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  fn: "master()(address)"
  is: "0x5625d44b10f4232a8cf2aee7f79318b60567681d"
  says: "the vault's master"
  for: [justification, action, notes]
- id: master-threshold
  call: "0x5625d44b10f4232a8cf2aee7f79318b60567681d"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the master is a Safe that needs two signatures"
  for: [notes]
- id: master-owners
  call: "0x5625d44b10f4232a8cf2aee7f79318b60567681d"
  fn: "getOwners()(address[])"
  is: ["0x434df135fe3b2c58d3bdf16f61d8675a22a4333f", "0x2f5170deea823099d75f200ae0524b30c3701881", "0xae2c0c6ead34b8e9156b146be8b724cdb80ba7e1"]
  says: "its three owners"
  for: [notes]
- id: upgrade
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  data: "0x2d350a0685572ffb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x5625d44b10f4232a8cf2aee7f79318b60567681d"
  is: "0x"
  says: "called by the master, the vault queues another facet for its receiving function"
  for: [justification, action, notes, upgradeable, admin]
- id: upgrade-other
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  data: "0x2d350a0685572ffb00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: upgrade-delay
  source: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  file: "src/diamond/vault/declarations/SelectorRoutingDeclaration.sol"
  line: 21
  has: 'uint256 internal constant SELECTOR_CHANGE_DELAY = 3 days;'
  says: "a queued facet takes effect after three days"
  for: [notes]
- id: usdc-held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7e1eff4301defc24936470b30bd1c686d2a295dc"]
  is: 6182238160
  says: "the vault holds 6,182 USDC"
  for: [whose, notes]
- id: cashed-interest
  storage: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  slot: "0x3c"
  is: "0x00000000000000000000000000000000000000000000000000000000bb304042"
  says: "holders are owed 3,140.50 USDC of cashed interest (totalCashedInterest, slot 60 of the verified layout)"
  for: [whose, notes]
- id: buffer-rate
  storage: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  slot: "0x12"
  is: "0x00000000000000000000000000000000000000000000000000000000000007d0"
  says: "the buffer rate is 2,000, 20% a year (bufferInterestRate, slot 18)"
  for: [whose, notes]
- id: layout-supply
  storage: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  slot: "0x5"
  is: "0x000000000000000000000000000000000000000000000000000000c70e34ad52"
  says: "slot 5 holds the share supply, as the compiled layout says"
  for: [whose, notes]
- id: buffer-needed
  source: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  file: "src/diamond/vault/helpers/WiseTelecomNodesBufferHelper.sol"
  lines: [31, 54]
  has: '+ totalCashedInterest;'
  says: "the buffer the vault keeps is two weeks of interest at that rate plus the cashed interest holders can claim"
  for: [whose, notes]
- id: overhang-only
  source: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  file: "src/diamond/vault/helpers/WiseTelecomNodesBufferHelper.sol"
  lines: [66, 92]
  has: 'worker,'
  says: "only the USDC above that buffer can be swept to the operator's worker"
  for: [whose, notes]
- id: worker
  storage: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  slot: "0x11"
  is: "0x000000000000000000000000331444ac19a4e61cd13840d5c379ef20fae99809"
  says: "the worker is 0x331444ac (workerAddress, slot 17)"
  for: [whose, notes]
- id: worker-shares
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  fn: "balanceOf(address)(uint256)"
  args: ["0x331444ac19a4e61cd13840d5c379ef20fae99809"]
  is: 0
  says: "the worker holds no shares"
  for: [whose, notes]
- id: worker-interest
  storage: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  slot: "0x5fb4a2cf9a3232c6d2b769a5b2dfd475f483a2aa7ebd7e9a7f6fdc363e0496f5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "and is owed no cashed interest (cashedInterest, slot 15, for the worker)"
  for: [whose, notes]
- id: master-shares
  call: "0x7e1eff4301defc24936470b30bd1c686d2a295dc"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5625d44b10f4232a8cf2aee7f79318b60567681d"]
  is: 0
  says: "the master holds no shares"
  for: [whose, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint path is gated (router, peer) and the master Safe (2 of 3, owners read) can reroute after 3 days; whose=users is consistent: 6,182 USDC held is below the buffer (~9,700), so nothing to sweep."
  claims: "e0029c6003c17e644463d5a9091e226106a0b14961110b03cee4e37f18fd3cbc"
related: []
---

## What happens

This vault mints wtnUSDC shares when a CCIP message from Arbitrum says so, on the word of CCIP's router. The router takes a message once six of its sixteen signer keys sign its commit report and one sender key sends it. A quantum attacker who recovers those keys mints any amount to itself.

## Evidence

- [Its code](https://etherscan.io/address/0x7e1eff4301defc24936470b30bd1c686d2a295dc#code) mints the amount a message from its Arbitrum peer states, when CCIP's router delivers it.
- [CCIP's router](https://etherscan.io/address/0x80226fc0ee2b096224eeac085bb9a8cba1146f7d#readContract) lists [an off-ramp](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) for Arbitrum that accepts reports on ECDSA signatures from 6 of 16 signers.
- A call from [the router](https://etherscan.io/address/0x80226fc0ee2b096224eeac085bb9a8cba1146f7d) that mints 854,936 wtnUSDC, as many as exist, succeeds at the block; from another account it is refused.

## Reviewer notes

### Mechanism

ccipReceive checks that CCIP's router calls it, that the source chain's peer is enabled and matches, and that the message id is new, then mints the stated amount at WiseTelecomNodesCrossChainHelper.sol line 386. The deposit cap rises with each mint, so no limit stops a large one. The router delivers what an off-ramp it lists for Arbitrum hands it; off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures and a listed sender's transaction.

Who can change it: the router is set once and cannot change. The master, 0x5625d44b, a Safe that needs two of its three owners, can route ccipReceive to another facet; the change takes effect after three days. It can also remove the peer at once, which closes the route but is no fix.

Rating: the fix is an upgrade by the vault's own master, once a check of post-quantum signatures exists to switch to: MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 12,924 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,738,500: no answer
- Sourcify for 0x7e1eff4301defc24936470b30bd1c686d2a295dc: verified, name WiseTelecomNodesDiamond
- value at block 26,738,500: 0.00 ETH + 1 priced token = $6,181
- `value.usd` is what the vault itself holds. The simulated call minted 854,936 wtnUSDC; what they would redeem for was not measured.
- Not run: forging the commit report itself, and the router's other off-ramps for Arbitrum (0xefc4a18a, 0xdf615ef8, 0x408428bc).
- `whose` is users: the 6,182 USDC is less than the buffer the code keeps for holders (two weeks of interest at 20% on 854,936 shares, 6,557.59, plus 3,140.50 cashed), so nothing is above it for the worker to sweep, and neither the worker nor the master holds shares or is owed interest. The storage slots come from compiling the verified source; slot 5 matching the supply confirms the layout.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment and checks written.
- 2026-12-30: whose read and set to users for #6707; the open question closed (#6695).

---
id: tokenrouter-70287c79-guardian-signatures
format: 2
title: Wormhole Settlement's router pays out USDC fills on forgeable guardian keys
status: confirmed
severity: MEDIUM
justification: A forged fill message takes a pending USDC transfer to this router; the fix needs the guardians or an upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-14
block: 26627000
contract:
  address: "0x70287c79ee41c5d1df8259cd68ba0890cd389c47"
  name: "TokenRouter"
  project: wormhole
  label:
  code: verified
  code_url: https://etherscan.io/address/0x70287c79ee41c5d1df8259cd68ba0890cd389c47#code
  proxy_of: "0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x420e8aa32c31626f7f31d6fcc154eeccd6e6e9cb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Wormhole's guardians to post-quantum signatures and upgrade the core bridge and this router to check them.
evidence_level: source
checks:
- id: core
  call: '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the router verifies messages with Wormhole's core bridge
  for:
  - what
  - evidence-1
- id: verify
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/shared/WormholeCctpTokenMessenger.sol
  line: 302
  has: (vaa, valid, reason) = _wormhole.parseAndVerifyVM(encodedVaa);
  says: a fill starts by having the core bridge verify the message's guardian signatures
  for:
  - what
  - evidence-1
  - justification
- id: fill
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/TokenRouter/assets/RedeemFill.sol
  line: 51
  has: (IWormhole.VM memory vaa,, uint256 amount,,, bytes memory payload) = verifyVaaAndMint(
  says: redeemFill verifies the message, mints through Circle, and takes the amount and payload from the message
  for:
  - what
  - evidence-2
- id: amount
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/shared/WormholeCctpTokenMessenger.sol
  line: 185
  has: ) = vaa.decodeDeposit();
  says: the amount comes from the guardian-signed deposit message
  for:
  - what
  - evidence-2
- id: pair
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/shared/WormholeCctpTokenMessenger.sol
  line: 345
  has: '|| vaaCctpNonce != nonce'
  says: the message is matched to the Circle message only by domains and nonce
  for:
  - what
  - evidence-2
  - justification
- id: mint
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/shared/WormholeCctpTokenMessenger.sol
  line: 356
  has: _messageTransmitter.receiveMessage(encodedCctpMessage, cctpAttestation);
  says: the router then has Circle's transmitter mint the attested transfer
  for:
  - what
  - evidence-2
- id: with-caller
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/shared/WormholeCctpTokenMessenger.sol
  line: 124
  has: cctpNonce = _tokenMessenger.depositForBurnWithCaller(
  says: a sending router names a caller for its Circle message, so the destination router redeems it
  for:
  - notes
- id: transmitter
  bytecode: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  has: 0a992d191deec32afe36203ad87d7d289a738f81
  says: the implementation embeds Circle's CCTP V1 MessageTransmitter as its transmitter
  for:
  - what
  - evidence-2
  - notes
- id: t-attest
  source: '0x0a992d191deec32afe36203ad87d7d289a738f81'
  file: MessageTransmitter.sol
  line: 3406
  has: _verifyAttestationSignatures(message, attestation);
  says: the transmitter checks Circle's attestation, so no USDC is minted without Circle's attesters
  for:
  - what
  - notes
- id: emitter
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/TokenRouter/assets/RedeemFill.sol
  line: 60
  has: if (vaa.emitterAddress != _matchingEngineAddress || emitterChain != _matchingEngineChain) {
  says: the message must come from the matching engine or a registered router
  for:
  - notes
- id: router-23
  call: '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  fn: getRouter(uint16)(bytes32)
  args:
  - 23
  is: '0x00000000000000000000000070287c79ee41c5d1df8259cd68ba0890cd389c47'
  says: a router is registered for Wormhole chain 23, an emitter a forger can sign as
  for:
  - notes
- id: redeemer
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/TokenRouter/assets/RedeemFill.sol
  line: 67
  has: _verifyRedeemer(fill.redeemer);
  says: the caller must be the redeemer the message names
  for:
  - what
  - evidence-2
- id: pay
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/TokenRouter/assets/RedeemFill.sol
  line: 70
  has: SafeERC20.safeTransfer(_orderToken, msg.sender, amount);
  says: the router pays that amount of USDC to the caller
  for:
  - what
  - evidence-2
  - justification
- id: order-token
  call: '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  fn: orderToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the router pays out USDC
  for:
  - what
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  is: '0'
  says: the router holds no USDC between fills
  for:
  - notes
- id: me-chain
  call: '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  fn: matchingEngineChain()(uint16)
  is: '1'
  says: the matching engine is on Wormhole chain 1, so fast fills are not redeemed here
  for:
  - notes
- id: paused
  call: '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  fn: isPaused()(bool)
  is: 'false'
  says: the router is not paused
  for:
  - notes
- id: upgrade
  source: '0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965'
  file: src/shared/Admin.sol
  line: 83
  has: function upgradeContract(address newImplementation) external onlyOwner {
  says: the owner can replace the router's code
  for:
  - upgradeable
  - action
  - justification
  - notes
- id: owner
  call: '0x70287c79ee41c5d1df8259cd68ba0890cd389c47'
  fn: getOwner()(address)
  is: '0x420e8aa32c31626f7f31d6fcc154eeccd6e6e9cb'
  says: the owner is 0x420e8aa3
  for:
  - admin
  - notes
- id: owner-code
  code: '0x420e8aa32c31626f7f31d6fcc154eeccd6e6e9cb'
  is: empty
  says: the owner is a plain account without code
  for:
  - notes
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
  - action
- id: core-impl
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  says: the core bridge runs implementation 0x3c3d457f
  for:
  - evidence-3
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
  - evidence-3
- id: project
  ref: https://github.com/wormhole-foundation/wormhole-docs/blob/9341a2573c8d67570c84473bcd2653b84ede7112/products/reference/contract-addresses.md
  says: Wormhole's own documentation lists this address as the Ethereum Settlement Token Router
  for:
  - project
sources:
- who: "skylenet:T-01a27399-ba69-7178-b9dc-3cdc48becc09"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemFill verifies the VAA (WormholeCctpTokenMessenger.sol 302), pairs it with Circle only by domains and nonce (345) and pays the VAA amount to the redeemer (RedeemFill.sol 70)"
  claims: "e0d75448825c1c4ddfd2760e042190267e80ce0187dc38ac1b1c1d77509053ae"
related:
- wormhole-98f3c9e6-guardian-signatures
- messagetransmitter-0a992d19-attester-committee
- circleintegrationimplementation-aada05bd-guardian-signatures
---

## What happens

Wormhole Settlement's token router pays USDC to the redeemer a fill message names, once 13 of Wormhole's 19 guardians sign it with ECDSA and Circle mints the paired transfer. A quantum attacker with 13 guardian keys can redeem a pending transfer to this router to an address of their choice.

## Evidence

- [redeemFill](https://etherscan.io/address/0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965#code) has the [core bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b) verify the fill message and takes its amount from it.
- It pairs the message with a Circle transfer only by domains and nonce, then pays the message's redeemer in [USDC](https://etherscan.io/token/0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48).
- The core bridge [recovers each guardian signature](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) with ECDSA and needs 13 of the 19 current guardians.

## Reviewer notes

### Mechanism

redeemFill (RedeemFill.sol 26-43) sends a message whose emitter is not the matching engine on this chain to _handleFill, since the matching engine is on chain 1 (Solana). _handleFill calls verifyVaaAndMint (51): parseAndVerifyVM on the core bridge (WormholeCctpTokenMessenger.sol 302), decodeDeposit for amount and CCTP domains and nonce (185), a match with the Circle message only on those three fields (340-350), and receiveMessage on Circle's V1 transmitter (356), embedded as an immutable. It then requires the emitter to be the matching engine or the router registered for the source chain (60-65), the caller to be the fill's redeemer (67), and transfers the deposit's amount of USDC to the caller (70). Sending routers burn with the destination router as Circle caller (124), so only this router redeems those Circle messages. A forger signs a deposit that copies the domains and nonce of a real pending Circle message to this router, names itself redeemer, and calls redeemFill: Circle mints the real amount to the router and the router pays the forger. The router holds no USDC between fills, so the forged amount cannot exceed what Circle mints in that call, and the burned nonce makes the genuine message fail. No new USDC: minting needs Circle's attesters, carded separately. The owner, a plain account, can upgrade the router (Admin.sol 83), so a fix does not wait on the guardians.

### Checks

- eth_getCode at block 26,627,000: 209 bytes
- EIP-1967 implementation slot at block 26,627,000: 0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify/Blockscout/Routescan for 0x70287c79ee41c5d1df8259cd68ba0890cd389c47: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xe33c682aa6f7f6e31f0e861aaccd7db9c002b965: verified, name TokenRouter
- value at block 26,627,000: 0.00 ETH + 0 priced tokens = $0
- Header facts: the scaffold did not see upgradeContract; upgradeable yes and admin 0x420e8aa3 rest on checks upgrade and owner.
- Implementation code embeds 0x0a992d19 (Circle's V1 MessageTransmitter) once; getOwner() and getOwnerAssistant() both return 0x420e8aa3, which has no code.
- Holdings: 0 ETH, 0 USDC (usd-held); value $0, so whose stays empty.
- Ruled out: guardian forgery minting USDC, since the transmitter checks Circle's attestation (3406) for every caller; the fast-fill path, which goes through the matching engine on Solana.
- Rated MEDIUM like the Circle integration and MayanSwift cards: pending transfers can be taken, and the fix is an owner upgrade or the guardians moving.
- Project from Wormhole's documentation at a pinned commit (check project).

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26627000.
- 2026-12-14: filed for #2554 against Sourcify source and the node at the block.
- 2026-12-14: confirmed for #2585: path, pairing and payout re-read in verified source and on the node; MEDIUM kept.

---
id: gatewaytanssi202509-3ffb3254-beefy-validator-signatures
format: 2
title: Tanssi gateway slashes restakers and mints TANSSI on forgeable validator votes
status: confirmed
severity: MEDIUM
justification: Forged Tanssi validator votes mint tokens, slash restaked vaults and upgrade it; the fix is an upgrade sent from Tanssi.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-14
block: 26626000
contract:
  address: "0x3ffb3254134c0a7a5125fee061c5243c9e1c2a95"
  name: "GatewayTanssi202509"
  project: tanssi
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3ffb3254134c0a7a5125fee061c5243c9e1c2a95#code
  proxy_of: "0x2ac13c6558ce656c0860add1394db47ad46537de"
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have Tanssi validators sign bridge votes with post-quantum keys, and upgrade the gateway to a client that checks them.
evidence_level: source
checks:
- id: client
  call: '0x3ffb3254134c0a7a5125fee061c5243c9e1c2a95'
  fn: BEEFY_CLIENT()(address)
  is: '0x68cfb0df884e488e362690408231c316ed7348af'
  says: the gateway trusts the BEEFY light client at 0x68cfb0df
  for:
  - what
  - evidence-1
- id: ecdsa
  source: '0x68cfb0df884e488e362690408231c316ed7348af'
  file: BeefyClient.sol
  line: 282
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: the light client checks each validator's BEEFY vote with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: quorum
  source: '0x68cfb0df884e488e362690408231c316ed7348af'
  file: BeefyClient.sol
  line: 482
  has: return numValidators - (numValidators - 1) / 3;
  says: a commitment must claim signatures from two thirds of the validator set
  for:
  - what
  - notes
- id: valset
  call: '0x68cfb0df884e488e362690408231c316ed7348af'
  fn: currentValidatorSet()(uint128,uint128,bytes32)
  is:
  - 1573
  - 24
  - '0xdce7c3bb40509f3d8f8007b23a483e1675adc905a5704fe8dbb565c54ab1f774'
  says: the current validator set has 24 keys, so 17 votes make a quorum
  for:
  - what
  - notes
- id: handover
  source: '0x68cfb0df884e488e362690408231c316ed7348af'
  file: BeefyClient.sol
  line: 381
  has: currentValidatorSet = nextValidatorSet;
  says: the next validator set is taken from a commitment the current set signed
  for:
  - notes
- id: submit
  source: '0x2ac13c6558ce656c0860add1394db47ad46537de'
  file: Gateway.sol
  line: 223
  has: if (!_verifyCommitment(commitment, headerProof)) {
  says: submitV1 dispatches a message only after it is proven against the client
  for:
  - what
- id: verify
  source: '0x2ac13c6558ce656c0860add1394db47ad46537de'
  file: Gateway.sol
  line: 664
  has: return Verification.verifyCommitment(BEEFY_CLIENT, BRIDGE_HUB_PARA_ID_ENCODED, commitment, proof);
  says: the proof must lead to a root the BEEFY client accepted
  for:
  - what
- id: slash
  source: '0x2ac13c6558ce656c0860add1394db47ad46537de'
  file: Gateway.sol
  line: 541
  has: try middleware.slash(uint48(slash.epoch), slash.operatorKey, slash.slashFraction) {}
  says: a ReportSlashes message calls the middleware's slash for each listed operator
  for:
  - what
  - evidence-2
  - justification
- id: middleware
  call: '0x3ffb3254134c0a7a5125fee061c5243c9e1c2a95'
  fn: s_middleware()(address)
  is: '0x1bbd37e4325d931aef5fedef1f87e8343835ace4'
  says: the gateway's middleware is the Tanssi Symbiotic middleware at 0x1bbd37e4
  for:
  - evidence-2
- id: mint
  source: '0x2ac13c6558ce656c0860add1394db47ad46537de'
  file: Gateway.sol
  line: 513
  has: Assets.mintForeignToken(params.foreignTokenID, params.recipient, params.amount);
  says: a MintForeignToken message mints a bridged token to any recipient
  for:
  - what
  - evidence-2
  - justification
- id: token-gateway
  call: '0x553f4cb7256d8fc038e91d36cb63fa7c13b624ab'
  fn: GATEWAY()(address)
  is: '0x3ffb3254134c0a7a5125fee061c5243c9e1c2a95'
  says: the TANSSI token on Ethereum is minted by this gateway
  for:
  - what
  - evidence-2
- id: upgrade
  source: '0x2ac13c6558ce656c0860add1394db47ad46537de'
  file: Gateway.sol
  line: 460
  has: Upgrade.upgrade(params.impl, params.implCodeHash, params.initParams);
  says: the gateway is upgraded by an Upgrade command inside a proven message
  for:
  - upgradeable
  - justification
  - action
  - evidence-3
- id: mode
  call: '0x3ffb3254134c0a7a5125fee061c5243c9e1c2a95'
  fn: operatingMode()(uint8)
  is: '0'
  says: the gateway runs in its normal mode, not halted
  for:
  - notes
- id: token-mint
  source: '0x553f4cb7256d8fc038e91d36cb63fa7c13b624ab'
  file: Token.sol
  line: 470
  has: function mint(address account, uint256 amount) external onlyGateway {
  says: only the gateway can mint TANSSI on Ethereum
  for:
  - notes
- id: supply
  call: '0x553f4cb7256d8fc038e91d36cb63fa7c13b624ab'
  fn: totalSupply()(uint256)
  is: '1020445842889166714355'
  says: about 1.02 billion TANSSI (12 decimals) exist on Ethereum
  for:
  - notes
- id: rewards-held
  call: '0x553f4cb7256d8fc038e91d36cb63fa7c13b624ab'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4bd651bbc730c77459aa92500ad642fe4faa874'
  is: '19961137444142440992'
  says: the operator rewards contract holds about 19.96 million TANSSI
  for:
  - notes
- id: total-stake
  call: '0x1bbd37e4325d931aef5fedef1f87e8343835ace4'
  fn: getTotalStake(uint48)(uint256)
  args:
  - 564
  is: '94862153502437485974336'
  says: the middleware values the stake of Tanssi's operators at epoch 564 at about 94,862 USD
  for:
  - notes
- id: docs
  ref: https://github.com/moondance-labs/tanssi-symbiotic/blob/f31ae2a8badb293ad922c9404fd0cded0d1b0f1b/contract-addresses/tanssi.json
  says: Tanssi's deployment file lists this address as its gateway and 0x1bbd37e4 as its middleware
  for:
  - project
sources:
- who: "skylenet:T-01a272e8-1290-706d-b378-122f54f3564d"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BEEFY client recovers validator votes with ECDSA (secp256k1) after a 2/3 claim; proven messages slash via the middleware, mint TANSSI and upgrade the gateway; next set via signed handover"
  claims: "2334797dac7571a201affd192ffe1b9671498576fafee7df301c53e7a5733cac"
related:
- middleware-1bbd37e4-beefy-validator-slashing
- gateway202602-27ca963c-beefy-validator-signatures
---

## What happens

Tanssi's bridge gateway carries out messages from the Tanssi chain once they are proven against a light client that checks Tanssi validators' ECDSA votes. A message can slash operators' restaked collateral, mint TANSSI to anyone or upgrade the gateway, so forged votes from two thirds do all three.

## Evidence

- Messages are proven against the [BEEFY client](https://etherscan.io/address/0x68cfb0df884e488e362690408231c316ed7348af#code), which checks each validator's vote with ECDSA; 17 of its 24 validators make a quorum.
- A [proven message](https://etherscan.io/address/0x2ac13c6558ce656c0860add1394db47ad46537de#code) can call the [Tanssi middleware](https://etherscan.io/address/0x1bbd37e4325d931aef5fedef1f87e8343835ace4)'s slash, or mint the [TANSSI token](https://etherscan.io/address/0x553f4cb7256d8fc038e91d36cb63fa7c13b624ab) to any address.
- The gateway is upgraded only by a [command](https://etherscan.io/address/0x2ac13c6558ce656c0860add1394db47ad46537de#code) in a proven message, so a forged vote can also replace its code.

## Reviewer notes

### Mechanism

submitV1 checks the channel nonce, then _verifyCommitment: the message root must be in a BridgeHub (Tanssi) header whose MMR leaf proves into a root the BEEFY client at 0x68cfb0df stored (Gateway.sol 664). The client stores a root only after a commitment claims two thirds of the current or next validator set (line 482) and a sample of the claimed signatures passes ECDSA.recover against validator addresses proven into the set's Merkle root (line 282). The next set comes from a signed commitment (line 381), with no admin. The dispatcher (onlySelf handlers) runs Upgrade (460), MintForeignToken (513, the TANSSI token's only minter), TransferNativeToken and TransferNativeFromAgent, ReportSlashes (541: middleware.slash per listed operator, each up to 100% of its stake, with no length limit in the contract) and ReportRewards (mints TANSSI into the middleware, which sets a reward root in the operator rewards contract). The BEEFY client is immutable per implementation, so changing what the gateway trusts takes an Upgrade command proven by the same votes.

### Checks

- eth_getCode at block 26,626,000: 350 bytes
- EIP-1967 implementation slot at block 26,626,000: 0x2ac13c6558ce656c0860add1394db47ad46537de
- EIP-1967 admin slot empty; upgrades come only through the Upgrade command (check upgrade); admin left empty
- Sourcify/Blockscout/Routescan for 0x3ffb3254134c0a7a5125fee061c5243c9e1c2a95: verified, name GatewayProxy
- Sourcify/Blockscout/Routescan for 0x2ac13c6558ce656c0860add1394db47ad46537de: verified, name GatewayTanssi202509
- value at block 26,626,000: 0.00 ETH + 0 priced tokens = $0. The BridgeHub agent (0xedf7eeec) holds no ETH, WETH, wstETH, USDC or USDT. TANSSI is not a priced token: its supply on Ethereum is about 1.02 billion (12 decimals), and the operator rewards contract (0xc4bd651b) holds about 19.96 million.
- What one forged ReportSlashes message reaches: the middleware's reader values the stake of Tanssi's operators at epoch 564 at about 94,862 USD (getTotalStake, Chainlink-priced power), across 20 vaults; 19 use veto slashers and the Tanssi Vault an instant one (filed on the middleware).
- The BEEFY client 0x68cfb0df is a row of the EIP-8151 review (rotate-signer) and is left to its lane.
- Rated MEDIUM, as the Snowbridge gateway: the fix is a gateway upgrade sent by Tanssi governance and proven by the same validator votes, and the validators must move to post-quantum keys (several parties). The middleware's admin can point the middleware at another gateway, which limits the slash path but not the mint.

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26626000.
- 2026-12-14: judgment written for #2505.
- 2026-12-14: #2532: confirmed by a second reader (not the finder): facts and checks re-read at the block; PQ-5 and MEDIUM stand (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).

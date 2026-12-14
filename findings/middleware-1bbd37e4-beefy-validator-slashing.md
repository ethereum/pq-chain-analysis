---
id: middleware-1bbd37e4-beefy-validator-slashing
format: 2
title: Tanssi middleware slashes restaked vaults on forgeable validator votes
status: confirmed
severity: MEDIUM
justification: Forged Tanssi votes slash up to all stake behind its operators; the fix is an upgrade and new validator keys.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-14
block: 26626000
contract:
  address: "0x1bbd37e4325d931aef5fedef1f87e8343835ace4"
  name: "Middleware"
  project: tanssi
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1bbd37e4325d931aef5fedef1f87e8343835ace4#code
  proxy_of: "0x2e20b4e23684647c9330c3ad20bd178da122bf1d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: '0xae5d4e70cb5910bea21e06d33b10f2bd6c95daae'
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point the middleware only at a gateway that checks post-quantum validator votes, once Tanssi validators have such keys.
evidence_level: source
checks:
- id: slash-fn
  source: '0x2e20b4e23684647c9330c3ad20bd178da122bf1d'
  file: Middleware.sol
  line: 385
  has: function slash(uint48 epoch, bytes32 operatorKey, uint256 percentage) external checkAccess {
  says: slash is gated by the role set for its selector
  for:
  - what
  - evidence-1
- id: slash-role
  call: '0x1bbd37e4325d931aef5fedef1f87e8343835ace4'
  fn: getRole(bytes4)(bytes32)
  args:
  - '0x3136c5d7'
  is: '0xb90e9995c6170fff8ea03e9ad6919878e483770c237f1a6f330ceaa7112b344a'
  says: the role for slash is GATEWAY_ROLE
  for:
  - what
  - evidence-1
- id: gateway-role
  call: '0x1bbd37e4325d931aef5fedef1f87e8343835ace4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb90e9995c6170fff8ea03e9ad6919878e483770c237f1a6f330ceaa7112b344a'
  - '0x3ffb3254134c0a7a5125fee061c5243c9e1c2a95'
  is: true
  says: the Tanssi gateway holds GATEWAY_ROLE
  for:
  - what
  - evidence-1
- id: gateway
  call: '0x1bbd37e4325d931aef5fedef1f87e8343835ace4'
  fn: getGateway()(address)
  is: '0x3ffb3254134c0a7a5125fee061c5243c9e1c2a95'
  says: the middleware's gateway is 0x3ffb3254, which acts on BEEFY-proven messages
  for:
  - what
  - evidence-1
- id: ecdsa
  source: '0x68cfb0df884e488e362690408231c316ed7348af'
  file: BeefyClient.sol
  line: 282
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: the gateway's light client checks each Tanssi validator's vote with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: cap
  source: '0x2e20b4e23684647c9330c3ad20bd178da122bf1d'
  file: Middleware.sol
  line: 403
  has: if (percentage > PARTS_PER_BILLION) {
  says: one slash may take up to 100% of an operator's stake
  for:
  - what
  - justification
- id: all-vaults
  source: '0x2e20b4e23684647c9330c3ad20bd178da122bf1d'
  file: Middleware.sol
  line: 411
  has: address[] memory vaults = _activeVaultsAt(epochStartTs, operator);
  says: the slash runs on every vault the operator was active in at the epoch
  for:
  - what
  - evidence-2
- id: instant
  source: '0x2e20b4e23684647c9330c3ad20bd178da122bf1d'
  file: Middleware.sol
  line: 494
  has: response = ISlasher(slasher).slash(subnetwork, operator, amount, timestamp, new bytes(0));
  says: a vault with an instant slasher is slashed at once
  for:
  - evidence-2
- id: veto
  source: '0x2e20b4e23684647c9330c3ad20bd178da122bf1d'
  file: Middleware.sol
  line: 497
  has: response = IVetoSlasher(slasher).requestSlash(subnetwork, operator, amount, timestamp, new bytes(0));
  says: a vault with a veto slasher gets a slash request
  for:
  - evidence-2
- id: execute
  source: '0x2e20b4e23684647c9330c3ad20bd178da122bf1d'
  file: Middleware.sol
  line: 429
  has: function executeSlash(
  says: anyone can execute a pending veto slash through the middleware
  for:
  - notes
- id: tanssi-vault-slasher
  call: '0xca7bc6a710b815dfcbabb9503e6a387e94914545'
  fn: slasher()(address)
  is: '0x69ae071249129bf52e72dbfc7ccc10786be33e58'
  says: the Tanssi Vault's slasher is 0x69ae0712
  for:
  - evidence-2
- id: tanssi-vault-instant
  call: '0x69ae071249129bf52e72dbfc7ccc10786be33e58'
  fn: TYPE()(uint64)
  is: '0'
  says: the Tanssi Vault's slasher is an instant slasher
  for:
  - evidence-2
- id: reth-vault-veto
  call: '0xd5091fdcaf80b347356f9be1b11bfbe8f754792a'
  fn: TYPE()(uint64)
  is: '1'
  says: the Gauntlet restaked rETH vault's slasher is a veto slasher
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
  - evidence-2
  - justification
- id: admin
  call: '0x1bbd37e4325d931aef5fedef1f87e8343835ace4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xae5d4e70cb5910bea21e06d33b10f2bd6c95daae'
  is: true
  says: the Safe at 0xae5d4e70 holds the middleware's admin role
  for:
  - admin
  - action
- id: admin-threshold
  call: '0xae5d4e70cb5910bea21e06d33b10f2bd6c95daae'
  fn: getThreshold()(uint256)
  is: '3'
  says: the admin Safe needs 3 owner signatures
  for:
  - notes
- id: set-gateway
  source: '0x2e20b4e23684647c9330c3ad20bd178da122bf1d'
  file: Middleware.sol
  line: 172
  has: function setGateway(
  says: the admin can replace the gateway the middleware trusts
  for:
  - action
  - evidence-3
  - justification
- id: upgrade-auth
  source: '0x2e20b4e23684647c9330c3ad20bd178da122bf1d'
  file: Middleware.sol
  line: 572
  has: ') internal override checkAccess {}'
  says: upgrades are authorised by the admin role
  for:
  - action
  - evidence-3
- id: active-vaults
  call: '0x1bbd37e4325d931aef5fedef1f87e8343835ace4'
  fn: activeVaults()(address[])
  is:
  - '0x3d93b33f5e5fe74d54676720e70ea35210cdd46e'
  - '0x82c304aa105fbbe2aa368a83d7f8945d41f6ca54'
  - '0xc10a7f0ac6e3944f4860ee97a937c51572e3a1da'
  - '0x65b560d887c010c4993c8f8b36e595c171d69d63'
  - '0x81bb35c4152b605574babd320f8eabe2871ce8c6'
  - '0xaf07131c497e06361dc2f75de63dc1d3e113f7cb'
  - '0x108784d6b93a010f62b652b2356697daef3d7341'
  - '0x7b276aad6d2ebfd7e270c5a2697ac79182d9550e'
  - '0x450a90fdea8b87a6448ca1c87c88ff65676ac45b'
  - '0xea0f2ea61998346ad39dddef7513ae90915afb3c'
  - '0x446970400e1787814ca050a4b45ae9d21b3f7ea7'
  - '0x4e0554959a631b3d3938ffc158e0a7b2124af9c5'
  - '0xa88e91cef50b792f9449e2d4c699b6b3cce1d19f'
  - '0xb8fd82169a574eb97251bf43e443310d33ff056c'
  - '0xd006d743fcc622486bd971596e39cc55f8c641ca'
  - '0xba91473072ebd125c3cb8d251fd02bf21fdea8df'
  - '0xca7bc6a710b815dfcbabb9503e6a387e94914545'
  - '0xd6a7933d2ac0baf297944d254eb62a48dea6e19b'
  - '0x24ec7ac12137e778731e1c1c54abf743cbf02881'
  - '0x93b96d7cde40dc340ca55001f46b3b8e41bc89b4'
  says: 20 vaults are active for Tanssi at the block
  for:
  - notes
  - evidence-2
- id: tanssi-vault-burner
  call: '0xca7bc6a710b815dfcbabb9503e6a387e94914545'
  fn: burner()(address)
  is: '0x000000000000000000000000000000000000dead'
  says: TANSSI slashed from the Tanssi Vault goes to the dead address
  for:
  - notes
- id: docs
  ref: https://github.com/moondance-labs/tanssi-symbiotic/blob/f31ae2a8badb293ad922c9404fd0cded0d1b0f1b/contract-addresses/tanssi.json
  says: Tanssi's deployment file lists this address as its middleware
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
  note: "tools/verify_card.py, another model, from --prepare: slash is GATEWAY_ROLE-only, held by the gateway whose client checks ECDSA votes; it slashes up to 100% across active vaults; the 3-of-5 admin Safe can upgrade or set the gateway"
  claims: "1d7a1e2bbc404b3d52bb881aae65dbfefdcb290174d74172298af45e3f0cdf01"
related:
- gatewaytanssi202509-3ffb3254-beefy-validator-signatures
---

## What happens

Tanssi's Symbiotic middleware slashes operators' restaked collateral when its bridge gateway asks, and the gateway asks on messages proven by Tanssi validators' ECDSA votes. Forged votes can slash every Tanssi operator by up to 100% across the vaults that back it.

## Evidence

- [slash](https://etherscan.io/address/0x2e20b4e23684647c9330c3ad20bd178da122bf1d#code) is open only to the [Tanssi gateway](https://etherscan.io/address/0x3ffb3254134c0a7a5125fee061c5243c9e1c2a95), which trusts a [light client](https://etherscan.io/address/0x68cfb0df884e488e362690408231c316ed7348af#code) checking validator votes with ECDSA.
- One slash runs on every vault the operator was active in: the [Tanssi Vault](https://etherscan.io/address/0xca7bc6a710b815dfcbabb9503e6a387e94914545) at once, the others by veto request; the stake behind Tanssi's operators is worth about 94,862 USD.
- The middleware's [admin](https://etherscan.io/address/0xae5d4e70cb5910bea21e06d33b10f2bd6c95daae) can upgrade it or point it at another gateway.

## Reviewer notes

### Mechanism

slash(epoch, operatorKey, percentage) passes checkAccess, which requires the role set for its selector: GATEWAY_ROLE, held by the gateway 0x3ffb3254. The gateway calls it from reportSlashes, an onlySelf handler reached only by a message proven against the BEEFY client, where 17 of 24 Tanssi validators' ECDSA votes make a quorum. slash takes any epoch inside the slashing window, rejects only a percentage above one billion parts (100%), and runs _processVaultSlashing on every vault the operator was active in at the epoch start: an instant slasher slashes at once (line 494), a veto slasher records a request (line 497) that anyone can execute through executeSlash once its veto period passes, unless the vault's resolver vetoes it. distributeRewards is gated by the same role and sets a reward root in the operator rewards contract, which pays only registered operators and their vaults' stakers, so it moves rewards between them but takes nothing out.

### Checks

- eth_getCode at block 26,626,000; EIP-1967 implementation 0x2e20b4e23684647c9330c3ad20bd178da122bf1d, verified on Blockscout as Middleware; UUPS, upgrade authorised by the admin role (check upgrade-auth)
- value at block 26,626,000: 0.00 ETH + 0 priced tokens = $0; it holds no TANSSI between reward messages
- 20 active vaults at the block: 19 with veto slashers (read one by one at the block; the Gauntlet restaked rETH vault's is checked) and the Tanssi Vault (TANSSI collateral) with an instant slasher whose burner is 0x...dEaD. Each vault's slashable amount is only the stake delegated to Tanssi's subnetwork, not the vault's total. Veto durations and resolvers were not read.
- getTotalStake(564) prices stake with Chainlink feeds (OBaseMiddlewareReader.getPowerInUSD, 18 decimals).
- The vaults, slashers and delegators verify no signature: they act on the middleware as the network's registered middleware. They are not filed separately.
- Rated MEDIUM: a 3-of-5 Safe can upgrade the middleware or replace its gateway, but a gateway that checks post-quantum votes needs Tanssi's validators to move to post-quantum keys (several parties).

### History

- 2026-12-14: scaffolded by tools/new_finding.py at block 26626000.
- 2026-12-14: judgment written for #2505.
- 2026-12-14: #2532: confirmed by a second reader (not the finder): facts and checks re-read at the block; PQ-5 and MEDIUM stand (casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99).

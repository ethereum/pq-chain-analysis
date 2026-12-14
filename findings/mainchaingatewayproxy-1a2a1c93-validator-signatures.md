---
id: mainchaingatewayproxy-1a2a1c93-validator-signatures
format: 2
title: Paused Axie bridge gateway releases tokens on 10 validators' ECDSA signatures
status: confirmed
severity: MEDIUM
justification: Ten forged validator keys release what the gateway can pay once reopened; the fix needs its owner and validators to act.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2"
  name: "MainchainGatewayProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2#code
  proxy_of: "0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x23d4817717fc407ee8266dc45f4f8a1ccc5338fa"
value:
  usd: 710971
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the gateway's remaining tokens to a gateway that checks post-quantum signatures, and keep it paused.
evidence_level: source
checks:
- id: impl
  call: '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  fn: implementation()(address)
  is: '0x8407dc57739bCDA7aA53Ca6F12F82F9d51c2F21E'
  says: the gateway delegates to MainchainGatewayManager 0x8407dc57
  for:
  - proxy_of
  - notes
- id: paused
  call: '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  fn: paused()(bool)
  is: true
  says: the gateway is paused at the block
  for:
  - what
  - evidence-2
  - justification
- id: gw-admin
  storage: '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  slot: '0x0'
  is: '0x00000000000000000000000023d4817717fc407ee8266dc45f4f8a1ccc5338fa'
  says: the gateway's admin is PausableAdmin 0x23d48177
  for:
  - upgradeable
  - evidence-2
- id: pa-src
  source: '0x23d4817717fc407ee8266dc45f4f8a1ccc5338fa'
  file: PausableAdmin.sol
  lines:
  - 81
  - 87
  has: gateway.unpause();
  says: PausableAdmin's only gateway calls are pause and unpause
  for:
  - evidence-2
  - upgradeable
- id: pa-no-upgrade
  selector: '0x23d4817717fc407ee8266dc45f4f8a1ccc5338fa'
  fn: updateProxyTo(address)
  absent: true
  says: PausableAdmin has no updateProxyTo function
  for:
  - evidence-2
  - upgradeable
- id: unpause-mig
  source: '0x972e563f4768047baef02cc0bc5d18b2cbdd5c1b'
  file: contracts/v0.8/migration/BridgeMigration.sol
  lines:
  - 55
  - 57
  has: pausableAdmin.unpauseGateway();
  says: BridgeMigration's owner can unpause the gateway through PausableAdmin
  for:
  - evidence-2
  - justification
- id: pa-admin
  call: '0x23d4817717fc407ee8266dc45f4f8a1ccc5338fa'
  fn: admin()(address)
  is: '0x972e563f4768047bAeF02cc0bc5D18B2CBDD5C1b'
  says: PausableAdmin's admin is BridgeMigration 0x972e563f
  for:
  - evidence-2
- id: mig-owner
  call: '0x972e563f4768047baef02cc0bc5d18b2cbdd5c1b'
  fn: owner()(address)
  is: '0xE5EB222996967BE79468C28bA39D665fd96E8b30'
  says: BridgeMigration's owner is 0xe5eb2229
  for:
  - evidence-2
  - notes
- id: sim-unpause
  call: '0x972e563f4768047baef02cc0bc5d18b2cbdd5c1b'
  data: '0x00cb98fe'
  from: '0xe5eb222996967be79468c28ba39d665fd96e8b30'
  is: 0x
  says: 'unpauseGateway from BridgeMigration''s owner succeeds at the block: the gateway can be reopened'
  for:
  - evidence-2
  - justification
- id: mig
  source: '0x972e563f4768047baef02cc0bc5d18b2cbdd5c1b'
  file: contracts/v0.8/migration/BridgeMigration.sol
  lines:
  - 77
  - 81
  has: gateway.withdrawTokenFor(_withdrawalIds[_i], address(this), _tokens[_i], _amounts[_i], _signatures[_i]);
  says: migrateAndTransfer unpauses, withdraws with validator signatures and pauses again
  for:
  - evidence-3
  - action
  - justification
- id: mig-v2
  call: '0x972e563f4768047baef02cc0bc5d18b2cbdd5c1b'
  fn: gatewayV2()(address)
  is: '0x64192819Ac13Ef72bF6b5AE239AC672B43a9AF08'
  says: migrated funds go to MainchainGatewayV3 0x64192819, which holds users' bridged funds
  for:
  - evidence-3
  - action
- id: rec
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 1139
  has: address _signer = _hash.recover(_signatures, i.mul(66));
  says: each signature is recovered
  for:
  - what
  - evidence-1
  - justification
- id: ecr
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 46
  has: return ecrecover(_hash, _v, _r, _s);
  says: recovery is the ecrecover precompile, with no ERC-1271 path
  for:
  - what
  - evidence-1
- id: isval
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  lines:
  - 1140
  - 1142
  has: if (_validator.isValidator(_signer)) {
  says: a recovered address counts only if it is a registered validator
  for:
  - what
  - evidence-1
- id: thr
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 1148
  has: return _validator.checkThreshold(_validatorCount);
  says: the count must meet the validator contract's threshold
  for:
  - what
  - evidence-1
- id: verify-use
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 1045
  has: require(verifySignatures(_hash, _signatures));
  says: an ERC-20 withdrawal requires the validators' signatures
  for:
  - what
  - evidence-1
- id: vals
  call: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  fn: validatorCount()(uint256)
  is: '11'
  says: there are 11 validators
  for:
  - what
  - evidence-1
- id: thr-10
  call: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  fn: checkThreshold(uint256)(bool)
  args:
  - '10'
  is: true
  says: 10 validator signatures meet the threshold
  for:
  - what
  - evidence-1
- id: thr-9
  call: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  fn: checkThreshold(uint256)(bool)
  args:
  - '9'
  is: false
  says: 9 do not
  for:
  - notes
- id: add
  source: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  file: MainchainValidator.sol
  lines:
  - 240
  - 244
  has: function addValidators(address[] calldata _validators) external onlyAdmin {
  says: the admin adds validators
  for:
  - notes
- id: vadmin
  call: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  fn: admin()(address)
  is: '0xE5EB222996967BE79468C28bA39D665fd96E8b30'
  says: the validator contract's admin is 0xe5eb2229
  for:
  - notes
- id: dep-pull
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 917
  has: IERC20(_token).transferFrom(msg.sender, address(this), _amount),
  says: deposits take users' tokens into the gateway
  for:
  - whose
- id: dep-entry
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 920
  has: return _createDepositEntry(_user, _token, 20, _amount);
  says: each deposit is recorded for the user
  for:
  - whose
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  is: '100000000000'
  says: the gateway holds only 1e11 wei of WETH
  for:
  - notes
- id: eth-path
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  lines:
  - 1211
  - 1213
  has: WETH(_weth).withdraw(_amount);
  says: ETH is paid only after unwrapping the same amount of WETH
  for:
  - notes
- id: axs-mapped
  call: '0x33e71e649abdc09f650ad44139674828a2075ad2'
  fn: isTokenMapped(address,uint32,bool)(bool)
  args:
  - '0xBB0E17EF65F82Ab018d8EDd776e8DD940327B28b'
  - '20'
  - 'true'
  is: true
  says: AXS is mapped
  for:
  - notes
- id: axs-bal
  call: '0xbb0e17ef65f82ab018d8edd776e8dd940327b28b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  is: '16106656000000000000'
  says: the gateway holds 16.1 AXS, which a signed withdrawal can release
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures recovers each signature with ecrecover and 10 of 11 validators pass (rec, ecr, thr-10); gateway paused but owner can reopen (sim-unpause); 16.1 AXS payable (axs-bal)"
  claims: "d6a9a3a53c95c4a88a98ab1979d714ecb3379e725abedd54a3809dad4d10c4c2"
related: []
---

## What happens

This old Axie bridge gateway releases bridged tokens when 10 of its 11 validators sign the withdrawal with ECDSA. It is paused, and an owner key can reopen it. A quantum attacker with ten validator keys could then withdraw what it can pay, about 16 AXS today.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e#code) recovers each signature with ecrecover; 10 of the 11 registered validators meet the threshold.
- The [gateway](https://etherscan.io/address/0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2#readContract) is paused, and the owner of the migration contract can unpause it.
- [migrateAndTransfer](https://etherscan.io/address/0x972e563f4768047baef02cc0bc5d18b2cbdd5c1b#code) moves funds out with validator signatures to the newer Ronin gateway.

## Reviewer notes

### Mechanism

The proxy delegates to MainchainGatewayManager 0x8407dc57 (slot 1). withdrawERC20For and withdrawERC721For (lines 1024-1119, whenNotPaused) require verifySignatures (1124-1149): each 66-byte signature is recovered with ecrecover, counted when the registry's validator contract 0x42b19dca says isValidator, signers strictly ascending; checkThreshold passes at 10 of 11. The gateway is paused. Its admin, PausableAdmin 0x23d48177, can only pause and unpause and has no upgrade call, so the verification cannot change; PausableAdmin's admin BridgeMigration 0x972e563f lets its owner 0xe5eb2229 unpause, and migrateAndTransfer unpauses, withdraws with validator signatures, re-pauses and forwards to MainchainGatewayV3 0x64192819. Of the balance, the 469.39 ETH cannot be paid (ETH leaves only by unwrapping WETH, and the gateway holds 1e11 wei of WETH); AXS is mapped and 16.1 AXS can be released. The path is dormant: a forged quorum needs the gateway unpaused first. Rated MEDIUM (exposure rubric, step 3): no upgrade path; the fix is the owner and validators moving the remaining tokens out.

### Checks

- eth_getCode at block 26,600,000: 1,760 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- admin() at block 26,600,000: 0x23d4817717fc407ee8266dc45f4f8a1ccc5338fa
- Sourcify/Blockscout for 0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2: verified, name MainchainGatewayProxy
- value at block 26,600,000: 469.39 ETH + 6 priced tokens = $710,971
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings; added the access manager's address and code.

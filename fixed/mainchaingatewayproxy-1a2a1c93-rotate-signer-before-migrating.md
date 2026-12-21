---
id: mainchaingatewayproxy-1a2a1c93-rotate-signer-before-migrating
format: 2
title: Axie bridge gateway validators must be replaced before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once validators take real code; the validator admin or registry admin, both live, can
  replace them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  name: MainchainGatewayProxy
  label: 'Axie Infinity: Ronin Bridge'
  code: verified
  code_url: https://etherscan.io/address/0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e#code
  proxy_of: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  copies: 4
  family: bdf1434446e7ec86ccb6be3099ecaafc
  upgradeable: 'no'
  admin: '0x23d4817717fc407ee8266dc45f4f8a1ccc5338fa'
value:
  usd: 861787
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: From 0xe5eb222996967be79468c28ba39d665fd96e8b30, swap a validator with removeValidator and addValidators
  before it takes real code.
evidence_level: source
checks:
- id: impl
  call: '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  fn: implementation()(address)
  is: '0x8407dc57739bCDA7aA53Ca6F12F82F9d51c2F21E'
  says: the gateway delegates to MainchainGatewayManager 0x8407dc57
  for:
  - proxy_of
- id: impl-slot
  storage: '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  slot: '0x1'
  is: '0x0000000000000000000000018407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  says: slot 1 holds the implementation 0x8407dc57 and the paused flag (1)
  for:
  - proxy_of
- id: paused
  call: '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  fn: paused()(bool)
  is: true
  says: the gateway is paused at the block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  is: '469393679628086212925'
  says: the gateway holds 469.39 ETH
  for:
  - notes
- id: gw-admin
  storage: '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  slot: '0x0'
  is: '0x00000000000000000000000023d4817717fc407ee8266dc45f4f8a1ccc5338fa'
  says: the gateway's admin is PausableAdmin 0x23d48177
  for:
  - upgradeable
- id: pa-src
  source: '0x23d4817717fc407ee8266dc45f4f8a1ccc5338fa'
  file: PausableAdmin.sol
  lines:
  - 81
  - 87
  has: gateway.unpause();
  says: PausableAdmin's only gateway calls are pause and unpause
  for:
  - upgradeable
- id: pa-no-upgrade
  selector: '0x23d4817717fc407ee8266dc45f4f8a1ccc5338fa'
  fn: updateProxyTo(address)
  absent: true
  says: PausableAdmin has no updateProxyTo function
  for:
  - upgradeable
- id: pa-no-call-any
  bytecode: '0x23d4817717fc407ee8266dc45f4f8a1ccc5338fa'
  has: fd840de2
  absent: true
  says: PausableAdmin's code never carries the updateProxyTo selector, so it cannot upgrade the gateway
  for:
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
  - evidence-3
  - what
- id: pa-admin
  call: '0x23d4817717fc407ee8266dc45f4f8a1ccc5338fa'
  fn: admin()(address)
  is: '0x972e563f4768047bAeF02cc0bc5D18B2CBDD5C1b'
  says: PausableAdmin's admin is BridgeMigration 0x972e563f
  for:
  - evidence-3
  - what
- id: mig-owner
  call: '0x972e563f4768047baef02cc0bc5d18b2cbdd5c1b'
  fn: owner()(address)
  is: '0xE5EB222996967BE79468C28bA39D665fd96E8b30'
  says: BridgeMigration's owner is 0xe5eb2229
  for:
  - evidence-3
  - what
- id: sim-unpause
  call: '0x972e563f4768047baef02cc0bc5d18b2cbdd5c1b'
  data: '0x00cb98fe'
  from: '0xe5eb222996967be79468c28ba39d665fd96e8b30'
  is: 0x
  says: 'unpauseGateway from BridgeMigration''s owner succeeds at the block: the gateway can be reopened'
  for:
  - what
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
- id: mig-v2
  call: '0x972e563f4768047baef02cc0bc5d18b2cbdd5c1b'
  fn: gatewayV2()(address)
  is: '0x64192819Ac13Ef72bF6b5AE239AC672B43a9AF08'
  says: migrated funds go to MainchainGatewayV3 0x64192819, which holds users' bridged funds
  for:
  - evidence-3
- id: rec
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 1139
  has: address _signer = _hash.recover(_signatures, i.mul(66));
  says: each signature is recovered
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 46
  has: return ecrecover(_hash, _v, _r, _s);
  says: recovery is the ecrecover precompile, with no ERC-1271 path
  for:
  - what
- id: isval
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  lines:
  - 1140
  - 1142
  has: if (_validator.isValidator(_signer)) {
  says: a recovered address counts only if it is a registered validator
  for:
  - evidence-1
  - justification
- id: order
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 1144
  has: require(_signer > _lastSigner);
  says: signers must be strictly ascending, so a zero recovery reverts the check
  for:
  - justification
  - what
- id: thr
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 1148
  has: return _validator.checkThreshold(_validatorCount);
  says: the count must meet the validator contract's threshold
  for:
  - evidence-1
  - what
- id: verify-use
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 1045
  has: require(verifySignatures(_hash, _signatures));
  says: an ERC-20 withdrawal requires the validators' signatures
  for:
  - evidence-1
- id: reg-val
  call: '0x33e71e649abdc09f650ad44139674828a2075ad2'
  fn: getContract(string)(address)
  args:
  - VALIDATOR
  is: '0x42B19dca30fd612B1757682C074497847F2B57e0'
  says: the registry's validator contract is 0x42b19dca
  for:
  - evidence-1
- id: reg
  call: '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  fn: registry()(address)
  is: '0x33E71e649Abdc09f650AD44139674828a2075AD2'
  says: the gateway's registry is 0x33e71e64
  for:
  - evidence-1
- id: vals
  call: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  fn: validatorCount()(uint256)
  is: '11'
  says: there are 11 validators
  for:
  - what
- id: thr-10
  call: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  fn: checkThreshold(uint256)(bool)
  args:
  - '10'
  is: true
  says: 10 validator signatures meet the threshold
  for:
  - what
- id: thr-9
  call: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  fn: checkThreshold(uint256)(bool)
  args:
  - '9'
  is: false
  says: 9 do not
  for:
  - what
- id: rm
  source: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  file: MainchainValidator.sol
  lines:
  - 246
  - 248
  has: function removeValidator(address _validator) external onlyAdmin {
  says: the admin removes a validator
  for:
  - action
  - evidence-2
  - justification
- id: add
  source: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  file: MainchainValidator.sol
  lines:
  - 240
  - 244
  has: function addValidators(address[] calldata _validators) external onlyAdmin {
  says: the admin adds validators
  for:
  - action
  - evidence-2
  - justification
- id: vadmin
  call: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  fn: admin()(address)
  is: '0xE5EB222996967BE79468C28bA39D665fd96E8b30'
  says: the validator contract's admin is 0xe5eb2229
  for:
  - action
  - evidence-2
  - justification
- id: vadmin-code
  code: '0xe5eb222996967be79468c28ba39d665fd96e8b30'
  is: empty
  says: the admin has no code
  for:
  - justification
- id: vadmin-nonce
  nonce: '0xe5eb222996967be79468c28ba39d665fd96e8b30'
  is: 55
  says: 'the admin has nonce 55: it is live'
  for:
  - evidence-2
  - justification
- id: sim-rm
  call: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  from: '0xe5eb222996967be79468c28ba39d665fd96e8b30'
  is: 0x
  says: removing a validator from the admin succeeds at the block
  data: '0x40a141ff0000000000000000000000006e46924371d0e910769aabe0d867590deac20684'
  for:
  - action
  - evidence-2
  - justification
- id: sim-add
  call: '0x42b19dca30fd612b1757682c074497847f2b57e0'
  data: '0x70223952000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0xe5eb222996967be79468c28ba39d665fd96e8b30'
  is: 0x
  says: adding a new validator from the admin succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: dep-pull
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 917
  has: IERC20(_token).transferFrom(msg.sender, address(this), _amount),
  says: deposits take users' tokens into the gateway
  for:
  - notes
- id: dep-entry
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 920
  has: return _createDepositEntry(_user, _token, 20, _amount);
  says: each deposit is recorded for the user
  for:
  - notes
- id: v1
  code: '0xd11d9842babd5209b9b1155e46f5878c989125b7'
  is: empty
  says: validator 0xd11d9842 has no code
  for:
  - justification
- id: v2
  code: '0xd3b5a9a14effcda494fbb87d91c2f9b88987a12a'
  is: empty
  says: validator 0xd3b5a9a1 has no code
  for:
  - justification
- id: v3
  code: '0xd67ed84e06a970ce228073659b255c664cb0b12c'
  is: empty
  says: validator 0xd67ed84e has no code
  for:
  - justification
- id: v4
  code: '0xb9e59d56fd1632fc250935182bdd5c59188b2302'
  is: empty
  says: validator 0xb9e59d56 has no code
  for:
  - justification
- id: v5
  code: '0xee11d2016e9f2fae606b2f12986811f4abbe6215'
  is: empty
  says: validator 0xee11d201 has no code
  for:
  - justification
- id: v6
  code: '0xe70cbf18114822c0e32c6b35d2478f02a8ac78a9'
  is: empty
  says: validator 0xe70cbf18 has no code
  for:
  - justification
- id: v7
  code: '0x25333cd2741e48a692ea0dcc0655513e989691c9'
  is: empty
  says: validator 0x25333cd2 has no code
  for:
  - justification
- id: v8
  code: '0x9d5d175c7d7dfdc7038420eb2725d4601a41b751'
  is: empty
  says: validator 0x9d5d175c has no code
  for:
  - justification
- id: v9
  code: '0x87ef0bc2ab6951792c01f615d9ce99a166c8489c'
  is: empty
  says: validator 0x87ef0bc2 has no code
  for:
  - justification
- id: v10
  code: '0x210744c64eea863cf0f972e5aebc683b98fb1984'
  is: empty
  says: validator 0x210744c6 has no code
  for:
  - justification
- id: v11
  code: '0x6e46924371d0e910769aabe0d867590deac20684'
  is: empty
  says: validator 0x6e469243 has no code
  for:
  - justification
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  is: '100000000000'
  says: the gateway holds only 1e11 wei of WETH
  for:
  - notes
- id: weth-wd
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000019722558aadd96f93d'
  from: '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  reverts: true
  says: the gateway cannot unwrap 469.39 WETH, the step that pays ETH out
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
- id: dep-eth
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  line: 907
  has: WETH(_weth).deposit.value(msg.value)();
  says: ETH deposits are wrapped, so raw ETH is not a deposit balance
  for:
  - notes
- id: fallback
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  lines:
  - 869
  - 873
  has: Should be able to withdraw from WETH
  says: a bare payable fallback accepts ETH without recording it
  for:
  - notes
- id: usdt-unmapped
  call: '0x33e71e649abdc09f650ad44139674828a2075ad2'
  fn: isTokenMapped(address,uint32,bool)(bool)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '20'
  - 'true'
  is: false
  says: USDT is not mapped, so it cannot be withdrawn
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
  - what
- id: axs-bal
  call: '0xbb0e17ef65f82ab018d8edd776e8dd940327b28b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a2a1c938ce3ec39b6d47113c7955baa9dd454f2'
  is: '16106656000000000000'
  says: the gateway holds 16.1 AXS, which a signed withdrawal can release
  for:
  - what
- id: reg-admin
  call: '0x33e71e649abdc09f650ad44139674828a2075ad2'
  fn: admin()(address)
  is: '0x01bf1d7C5e192313C26414e134584275F46271cF'
  says: the registry's admin
  for:
  - justification
- id: reg-admin-nonce
  nonce: '0x01bf1d7c5e192313c26414e134584275f46271cf'
  min: 2857
  says: the registry admin is live
  for:
  - justification
- id: reg-upd
  source: '0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e'
  file: MainchainGatewayManager.sol
  lines:
  - 684
  - 686
  has: function updateContract(string calldata _name, address _newAddress)
  says: the registry admin can repoint VALIDATOR or WETH_TOKEN
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a2a1c93, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the 469 ETH is not something a signed withdrawal can release. ETH leaves only by unwrapping
    WETH that the gateway does not hold (1e11 wei; WETH.withdraw from the gateway reverts), and the USDT is unmapped.
    The card should say the ETH has no withdrawal exit today (only if the registry admin repoints WETH_TOKEN) and
    that signed withdrawals reach only small token balances.; whose (open): users'' funds is shown only for ERC-20
    deposits. The raw ETH came in uncredited through the payable fallb (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Old Axie/Ronin MainchainGatewayProxy (implementation 0x8407...f21e; not upgradeable: its admin
    PausableAdmin cannot call updateProxyTo). Withdrawals recover each signature with bare ecrecover, require strictly
    ascending registered validators and 10 of 11 (quorum 8/9); no ERC-1271; a validator with real code must be left
    out, so two such stop withdrawals. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness: the validator
    admin 0xe5eb...8b30 (live) can removeValidator/addValidators, and the registry admin 0x01bf... (live) can repoint
    the validator contract. Paused, but BridgeMigration''s owner (also 0xe5eb...) can unpause; migrateAndTransfer
    moves funds to MainchainGatewayV3. Refuter disagreed on what is at stake; the reader corrected: what-1 no longer
    ties the 469 ETH to signed withdrawals (ETH payouts unwrap WETH, of which it holds 1e11 wei; this ETH came through
    the bare fallback, uncredited; USDT is unmapped), it now says withdrawals release ~16 AXS; whose set to not
    established; the justification names the registry admin too; the refuter''s checks added. Resubmitted ACCEPTED
    (confirmed). This overturns the old registry''s removal of this row.'
related: []
---

## What happens

This paused gateway's withdrawals, which only its migration owner reopens, need ECDSA signatures of 10 of 11 validators; they now release ~16 AXS. A validator with real code cannot sign; withdrawals stop once two have it. An EIP-7702 delegation keeps working.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x8407dc57739bcda7aa53ca6f12f82f9d51c2f21e#code) recovers each signature with ecrecover, counts registered validators and checks the stored threshold.
- [removeValidator and addValidators](https://etherscan.io/address/0x42b19dca30fd612b1757682c074497847f2b57e0#code) let the validator contract's admin, an account with nonce 55, replace a validator.
- [migrateAndTransfer](https://etherscan.io/address/0x972e563f4768047baef02cc0bc5d18b2cbdd5c1b#code) unpauses the gateway, withdraws with validator signatures, pauses it again and sends the funds to the newer gateway.

## Reviewer notes

### Mechanism

The gateway (MainchainGatewayProxy) delegates to MainchainGatewayManager 0x8407dc57, stored in slot 1 next to the paused flag. withdrawERC20For and withdrawERC721For (lines 1024-1119, whenNotPaused) require verifySignatures (lines 1124-1149): the validator contract comes from the registry 0x33e71e64 (line 1134); each 66-byte signature is recovered with ecrecover (ECVerify line 46, through line 1139), counted when isValidator is true (1140), and signers must be strictly ascending (1144); checkThreshold needs count*9 >= 8*11, so 10 of the 11 validators. Under EIP-8151 a validator with real code recovers to zero; zero fails the ascending check, so its signature cannot be included, and with two such validators no withdrawal passes. The gateway is paused; its admin is PausableAdmin 0x23d48177, whose only gateway calls are pause and unpause; its admin is BridgeMigration 0x972e563f, whose owner 0xe5eb2229 (an account with no code, nonce 55) can unpause, and whose migrateAndTransfer unpauses, withdraws to itself with validator signatures, re-pauses and forwards to MainchainGatewayV3 0x64192819. 0xe5eb2229 is also the validator contract's admin: addValidators, removeValidator and updateQuorum. The registry admin 0x01bf1d7c can also point VALIDATOR at another contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: the earlier removal ('the pause cannot be lifted'): PausableAdmin has unpauseGateway (lines 85-87), its admin BridgeMigration exposes it to its owner, and the call from that owner succeeds at the block.
- Ruled out: an ERC-1271 path for validators with code: verifySignatures only recovers with ecrecover and asks isValidator (lines 1138-1146).
- Ruled out: a direct withdrawal without validator signatures: every withdraw path requires verifySignatures; the gateway cannot be upgraded because its admin PausableAdmin has no updateProxyTo call.
- Ruled out: a break with nobody migrating: recovery goes through Solidity's ecrecover with all gas forwarded; no fixed gas amount.
- Ruled out: validators already with code: all 11 have no code and nonce 0 at the block.
- Ruled out: the latest call in the window (0x453dcd49...fc37, transferOwnership) hit the implementation's empty fallback and changed nothing.
- Ruled out: consistency: MainchainGatewayV3 0x64192819 has its own INFORMATIONAL rotate card with other operators and admin; this older gateway's validators and admin differ. The family has 4 addresses; only this one holds value in the study's data.
- Ruled out: the 469 ETH (refuter): no withdrawal can pay it: ETH payouts first unwrap the same WETH (1e11 wei held), ETH deposits are wrapped, so this ETH came through the bare fallback, uncredited; USDT is unmapped. Whose it is is not established (reader).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

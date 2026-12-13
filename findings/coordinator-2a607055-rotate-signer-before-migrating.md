---
id: coordinator-2a607055-rotate-signer-before-migrating
format: 2
title: Coordinator refuses executor and publisher keys whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A key whose account takes real code is refused; the owner contract's whitelist allows no new key
  at the block.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  name: Coordinator
  code: verified
  code_url: https://etherscan.io/address/0x2a6070558151d47410ce9e72f8a3483946e5cf35#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d1e1634e1fcc463d682123868a0567a27f2b7b6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the credit line's admin whitelist addExecutor and addPublisher on the owner Spigot, then add new keys
  before a key takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1567
  has: address recoveredAddress = digest.recover(_signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1568
  - 1572
  has: if (!isExecutor && !isPublisher) { revert InvalidSignature(); }
  says: the recovered address must be a stored executor or publisher, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 5
  has: import {ECDSA} from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
  says: the coordinator's signature library is OpenZeppelin's ECDSA
  for:
  - what
- id: ozver
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: last updated v4.9.0
  says: the recovery library is OpenZeppelin ECDSA 4.9.0
  for:
  - what
- id: ecrecover
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with plain ecrecover and never asks the signer's code
  for:
  - what
- id: no1271
  bytecode: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: no1271-shifted
  bytecode: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of that selector
  for:
  - what
- id: allgas
  bytecode: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  has: 60015afa
  says: the runtime code calls precompile 1 with all remaining gas (PUSH1 1, GAS, STATICCALL)
  for:
  - notes
- id: withdraw-open
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 978
  - 989
  has: ) external activeSignature(_expiresAt) {
  says: withdrawAsset is open to any caller, with an expiry the caller passes
  for:
  - notes
- id: withdraw
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1000
  has: _verifySignature(_collateralProxy, messageHash, _executorPublisherSalt, _executorPublisherSignature);
  says: withdrawAsset checks the executor or publisher signature
  for:
  - evidence-2
  - what
  - whose
- id: wd-admins
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1003
  - 1011
  has: collateral.verifyWithdrawAdminSignatures(
  says: withdrawAsset also has the collateral contract verify its admins' signatures
  for:
  - notes
- id: withdraw-transfer
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1015
  has: _transferCollateralCommon(_collateralProxy, _asset, _recipient, _amountNative, 0, _directTransfer);
  says: withdrawAsset then moves the asset from the user's collateral contract to the recipient
  for:
  - what
  - whose
- id: pay-open
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1036
  - 1044
  has: bytes calldata _signature, string calldata _teamId ) external {
  says: makePaymentFromCollateral is open to any caller
  for:
  - notes
- id: supported
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1187
  - 1189
  has: onlySupportedAsset(_asset) activeSignature(_expiresAt)
  says: a signed payment needs a supported asset and an unexpired signature
  for:
  - notes
- id: pay
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1199
  has: _verifySignature(_collateralProxy, messageHash, _salt, _signature);
  says: a payment out of a collateral contract checks the executor or publisher signature
  for:
  - evidence-2
  - what
- id: pay-transfer
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1202
  - 1209
  has: _transferCollateralNative( _collateralProxy, _asset, _amountNative, treasury,
  says: a signed payment then moves the asset from the collateral contract to the treasury
  for:
  - what
- id: expiry
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 372
  - 377
  has: if (block.timestamp > _expiresAt) { revert InvalidSignature(); }
  says: the time guard is the expiry the caller passes with the signature
  for:
  - what
- id: pull
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 1517
  has: ICollateral(_collateralProxy).withdrawERC20Asset(_asset, _recipient, _amountNativeFinal + _feeNative);
  says: the coordinator has the collateral contract send the token, so that contract must accept its call
  for:
  - notes
- id: ctor-exec
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 407
  has: executors.push(_executor);
  says: the constructor stores a first executor
  for:
  - notes
- id: addpub
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 421
  has: function addPublisher(address _publisher) external onlyOwner {
  says: only the owner adds a publisher
  for:
  - action
  - evidence-3
  - justification
- id: rmpub
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 442
  - 446
  has: if (publishers.length == 1) { revert LastPublisher(_publisher); }
  says: the owner-only removal of a publisher refuses the last one
  for:
  - notes
- id: addexec
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 467
  has: function addExecutor(address _executor) external onlyOwner {
  says: only the owner adds an executor
  for:
  - action
  - evidence-3
  - justification
- id: rmexec
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 489
  - 493
  has: if (executors.length == 1) { revert LastExecutor(_executor); }
  says: the owner-only removal of an executor refuses the last one
  for:
  - notes
- id: incnonce
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 727
  has: function increaseNonce(address _collateralProxy) external onlyExecutor {
  says: an executor can void pending signatures of a collateral by raising its nonce
  for:
  - notes
- id: liquidate
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  line: 878
  has: function liquidateAsset(string[] calldata _statementIds, address[][] calldata _assets) public onlyExecutor
    {
  says: the executor's direct call is liquidateAsset, which pays the treasury against a statement
  for:
  - notes
- id: norenounce
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: lib/blockchainManager/evm/v1/contracts/v2/Coordinator.sol
  lines:
  - 1581
  - 1583
  has: function renounceOwnership() public virtual override onlyOwner { revert DisabledOwnershipRenouncement();
    }
  says: ownership cannot be renounced
  for:
  - notes
- id: onlyowner
  source: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner accepts the stored owner as caller and nobody else
  for:
  - action
  - evidence-3
  - justification
- id: nopause
  selector: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  fn: pause()
  absent: true
  says: the code has no pause()
  for:
  - what
- id: nopaused
  selector: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  fn: paused()
  absent: true
  says: nor a paused() flag
  for:
  - what
- id: exec-count
  storage: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the executors array holds one key
  for:
  - what
- id: pub-count
  storage: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the publishers array holds one key
  for:
  - what
- id: executor0
  call: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  fn: executors(uint256)(address)
  args:
  - 0
  is: '0xb92949bdf09f4193599ae7700211751ab5f74acd'
  says: an executor key is stored at the block
  for:
  - what
- id: pub0
  call: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  fn: publishers(uint256)(address)
  args:
  - 0
  is: '0xcbd8eae56e5d51c82e9b901ff535906077c5ab32'
  says: the stored publisher key
  for:
  - what
- id: exec-code
  code: '0xb92949bdf09f4193599ae7700211751ab5f74acd'
  is: empty
  says: the executor account has no code at the block, so its signatures recover
  for:
  - what
- id: asset-ok
  call: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  fn: getAssetAmountCents(address,uint256)(uint256,uint8)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 12000000000
  is:
  - 1200000
  - 6
  says: USDT, the asset of the cited payment, is supported and priced at the block
  for:
  - notes
- id: factory
  call: '0x922c7f45447883a27f0b5b59f87dc0aca70f68bc'
  fn: factory()(address)
  is: '0x31ebf70312f488d0bdac374b340f0d01dbf153b5'
  says: the factory of the collateral contract the cited payment drew on
  for:
  - what
- id: coord
  call: '0x31ebf70312f488d0bdac374b340f0d01dbf153b5'
  fn: coordinator()(address)
  is: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  says: that factory names this coordinator, so its collateral contracts accept its calls
  for:
  - what
- id: tx-pay
  tx: '0xb1ab0c075f8673f72c3ae70930a36e8e33475adc7dbf5c5dc275b40788483b99'
  to: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  ok: true
  says: a real makePaymentFromCollateral sent straight to this coordinator succeeded
  for:
  - evidence-2
  - what
- id: tx-wd
  tx: '0x32eb97eac7a5d660f691f08a33c03df1ec3f0fb12a0516cda593b954bd011dca'
  to: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  ok: true
  says: a real withdrawAsset sent straight to this coordinator succeeded
  for:
  - evidence-2
  - what
- id: owner
  call: '0x2a6070558151d47410ce9e72f8a3483946e5cf35'
  fn: owner()(address)
  is: '0x6d1e1634e1fcc463d682123868a0567a27f2b7b6'
  says: the owner at the block, the caller the key setters accept
  for:
  - action
  - evidence-3
  - justification
- id: owner-clone
  bytecode: '0x6d1e1634e1fcc463d682123868a0567a27f2b7b6'
  has: 363d3d373d3d3d363d733a4b01afa7021a4cc50ef6e7a8e6f5531265c5575af43d82803e903d91602b57fd5bf3
  says: the owner is a minimal proxy that runs the code of 0x3a4b01af, a verified Spigot
  for:
  - action
  - evidence-3
  - justification
- id: sp-operate-op
  source: '0x3a4b01afa7021a4cc50ef6e7a8e6f5531265c557'
  file: lib/Line-Of-Credit-v2/contracts/modules/spigot/Spigot.sol
  lines:
  - 796
  - 799
  has: if (msg.sender != _operator()) { revert CallerAccessDenied(); }
  says: the Spigot's operate accepts only its operator as caller
  for:
  - action
  - evidence-3
  - justification
- id: sp-operate-wl
  source: '0x3a4b01afa7021a4cc50ef6e7a8e6f5531265c557'
  file: lib/Line-Of-Credit-v2/contracts/modules/spigot/Spigot.sol
  lines:
  - 802
  - 806
  has: if (!state.whitelistedFunctions[func]) { revert OperatorFnNotWhitelisted(); }
  says: operate refuses a function that is not on the Spigot's whitelist
  for:
  - action
  - evidence-3
  - justification
- id: sp-operate-call
  source: '0x3a4b01afa7021a4cc50ef6e7a8e6f5531265c557'
  file: lib/Line-Of-Credit-v2/contracts/modules/spigot/Spigot.sol
  line: 817
  has: (bool success,) = borrowerContract.call(data);
  says: operate then calls the named contract with the operator's calldata, as the Spigot
  for:
  - action
  - evidence-3
  - justification
- id: sp-wl-admin
  source: '0x3a4b01afa7021a4cc50ef6e7a8e6f5531265c557'
  file: lib/Line-Of-Credit-v2/contracts/modules/spigot/Spigot.sol
  lines:
  - 991
  - 993
  has: _onlyAdmin(); state.whitelistedFunctions[func] = allowed;
  says: the credit line's admin sets the Spigot's whitelist
  for:
  - action
  - evidence-3
- id: sp-operator
  call: '0x6d1e1634e1fcc463d682123868a0567a27f2b7b6'
  fn: operator()(address)
  is: '0x6454cf0127a153295435160768c85225cd19bf15'
  says: the Spigot's operator at the block
  for:
  - action
  - evidence-3
  - justification
- id: sp-iswl
  source: '0x3a4b01afa7021a4cc50ef6e7a8e6f5531265c557'
  file: lib/Line-Of-Credit-v2/contracts/modules/spigot/Spigot.sol
  lines:
  - 1055
  - 1057
  has: return state.whitelistedFunctions[func];
  says: isWhitelisted reads the same whitelist that operate checks
  for:
  - action
  - evidence-3
  - justification
- id: wl-addexec
  call: '0x6d1e1634e1fcc463d682123868a0567a27f2b7b6'
  fn: isWhitelisted(bytes4)(bool)
  args:
  - '0x1f5a0bbe'
  is: false
  says: addExecutor (0x1f5a0bbe) is not on the owner Spigot's whitelist at the block
  for:
  - action
  - evidence-3
  - justification
- id: wl-addpub
  call: '0x6d1e1634e1fcc463d682123868a0567a27f2b7b6'
  fn: isWhitelisted(bytes4)(bool)
  args:
  - '0x763f323d'
  is: false
  says: addPublisher (0x763f323d) is not on the owner Spigot's whitelist at the block
  for:
  - action
  - evidence-3
  - justification
- id: sp-onlyadmin
  source: '0x3a4b01afa7021a4cc50ef6e7a8e6f5531265c557'
  file: lib/Line-Of-Credit-v2/contracts/modules/spigot/Spigot.sol
  lines:
  - 106
  - 108
  has: if (msg.sender != _admin()) revert CallerAccessDenied();
  says: the Spigot's admin gate accepts the credit line's admin and nobody else
  for:
  - action
  - evidence-3
- id: sp-admin
  source: '0x3a4b01afa7021a4cc50ef6e7a8e6f5531265c557'
  file: lib/Line-Of-Credit-v2/contracts/modules/spigot/Spigot.sol
  lines:
  - 203
  - 205
  has: return ILineOfCredit(_owner()).admin();
  says: the Spigot's admin is the admin of the credit line that owns it
  for:
  - action
  - evidence-3
- id: sp-owner-fn
  source: '0x3a4b01afa7021a4cc50ef6e7a8e6f5531265c557'
  file: lib/Line-Of-Credit-v2/contracts/modules/spigot/Spigot.sol
  lines:
  - 177
  - 179
  has: return _owner();
  says: the Spigot's owner() gives the credit line its admin gate asks
  for:
  - action
  - evidence-3
- id: sp-owner
  call: '0x6d1e1634e1fcc463d682123868a0567a27f2b7b6'
  fn: owner()(address)
  is: '0x93ed61107799aa745c3f5ec1fc4b0221a9336bdb'
  says: the credit line that owns the Spigot at the block
  for:
  - action
  - evidence-3
- id: line-admin
  call: '0x93ed61107799aa745c3f5ec1fc4b0221a9336bdb'
  fn: admin()(address)
  is: '0xeb0566b1ef38b95da2ed631ebb8114f3ac7b9a8a'
  says: that credit line's admin at the block, who sets the Spigot's whitelist
  for:
  - action
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a607055, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Coordinator copy in use: signed payments and withdrawals recover a stored executor or publisher
    key with OpenZeppelin ECDSA 4.9.0 only (no ERC-1271 path); no pause, and the signed path is live at the block.
    The owner is a Spigot contract that acts only through whitelisted functions, and at the block its whitelist
    holds neither addExecutor nor addPublisher; the credit line''s admin sets that whitelist. PQ-17 INFORMATIONAL,
    a candidate with one open question: that a key can be added once the function is whitelisted is not shown end
    to end. Fix: whitelist the setters and add new keys before a key''s account takes real code. The tight gas limits
    of real calls are this address''s separate sender-gas-limits card. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature recovers with ECDSA and requires a stored executor or publisher; no ERC-1271; stated live; the owner Spigot's whitelist holds no key setter at the block; candidate with one question"
  claims: "c0896f365e97b555d18df6ccc40b1d744d041cc8132cd0300d6e352c2eae6389"
related: [coordinator-2a607055-sender-gas-limits]
---

## What happens

This coordinator moves assets out of users' collateral contracts when its stored executor or publisher key signs the payment or withdrawal with ECDSA. It has no pause and its signed path is live at the block. A key whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x2a6070558151d47410ce9e72f8a3483946e5cf35#code) recovers the signer with ECDSA and reverts unless it is a stored executor or publisher.
- A real [withdrawal](https://etherscan.io/tx/0x32eb97eac7a5d660f691f08a33c03df1ec3f0fb12a0516cda593b954bd011dca) and a real [payment](https://etherscan.io/tx/0xb1ab0c075f8673f72c3ae70930a36e8e33475adc7dbf5c5dc275b40788483b99) sent to this coordinator succeeded.
- The [owner](https://etherscan.io/address/0x6d1e1634e1fcc463d682123868a0567a27f2b7b6) is a Spigot contract; its whitelist holds neither addExecutor nor addPublisher, and the credit line's admin sets that whitelist.

## Reviewer notes

### Mechanism

withdrawAsset (line 978), makePaymentFromCollateral (1036) and makePaymentFromCollateralForStatement (1095) are open to any caller. Each calls _verifySignature (lines 1545-1576): an EIP-712 digest recovered with OpenZeppelin ECDSA 4.9.0 (plain ecrecover), then InvalidSignature unless the address is a stored executor or publisher (1568-1572). A withdrawal also has the collateral contract verify its admins' signatures and sends the asset to the recipient (1015); a payment needs a supported asset (1188) and goes to the treasury. At the block one executor (0xb92949bd, no code) and one publisher (0xcbd8eae5, code not read) are stored; the factory 0x31ebf703 names this coordinator. The key setters are onlyOwner (421-506), removal refuses the last key, renounceOwnership reverts (1581). The owner 0x6d1e1634 is a minimal proxy of the Spigot 0x3a4b01af, whose operate (its lines 796-822) lets its operator (0x6454cf01) call a whitelisted function on another contract. At the block isWhitelisted is false for addExecutor (0x1f5a0bbe) and addPublisher (0x763f323d), so the operator cannot add a key today. updateWhitelistedFunction (991-993) is for the admin (0xeb0566b1) of the credit line 0x93ed6110 that owns the Spigot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: only OpenZeppelin ECDSA 4.9.0 recover is used (lines 5, 1567); the runtime code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a direct call for the same act: liquidateAsset (onlyExecutor, line 878) only pays the treasury against a statement.
- Ruled out: a signature rechecked later: each is checked in the call that uses it, with a nonce and an expiry.
- Ruled out: breaking with nobody migrating: real calls here have tight gas limits, the separate finding coordinator-2a607055-sender-gas-limits; the recovery forwards all gas.
- Ruled out: a closed path: no pause; a stored executor with no code; the factory of a collateral it paid from names it; the expiry is an argument.
- Ruled out: an owner key or Safe that calls the setters itself: the owner is a contract that calls out for its operator, and only what its whitelist holds.
- Ruled out: the collateral contracts' admin signatures (lines 1003-1011): checked in the collateral contract, not here.
- Ruled out: the copy 0xc0ca685456363ed2d7521dfc47e0be165a99eb44: its own state and card. An unused implementation: no proxy, real calls.

### Questions

- Not shown end to end: that operate adds a key once addExecutor or addPublisher is whitelisted. Unread: the Spigot's setting for this coordinator (getSetting, operate's last guard, lines 810-815) and whether removeSpigot (863-889) could hand its ownership to the operator. Please read getSetting of this coordinator on the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

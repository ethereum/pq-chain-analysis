---
id: exchangehelper-a46c1a4f-signer-upgrade-only
format: 2
title: Energi exchange third-party matches stop if the order-book key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Matches fail only if the order-book key's account takes real code; the taker submits the signature,
  so it cannot vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa46c1a4f05609c36f0389d6fc2ceb2e5ae86b487'
  name: ExchangeHelper
  project: energi-core
  code: verified
  code_url: https://etherscan.io/address/0x93e0ac392e4f093c98077c53db1c381bacccdf76#code
  proxy_of: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the helper to replace the stored order-book key or ask it through ERC-1271 before the key's account
  takes real code.
evidence_level: source
checks:
- id: team
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/exchange/helper/ExchangeHelper.sol
  line: 22
  has: '@author Energi Core'
  says: the verified source names Energi Core as the author
  for:
  - project
- id: recover
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/libraries/LibSignature.sol
  line: 94
  has: signer = ecrecover(hash, v, r, s);
  says: the order-book signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/libraries/LibSignature.sol
  line: 97
  has: 'require(signer != address(0), ''LibSignature: invalid ECDSA signature'');'
  says: a recovery that returns no address (zero) makes the helper revert
  for:
  - evidence-1
  - justification
  - what
- id: recover-signer
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/libraries/LibExchange.sol
  lines:
  - 236
  - 250
  has: LibSignature.recover(
  says: recoverMatchAllowanceSigner recovers the EIP-712 allowance hash through LibSignature
  for:
  - evidence-1
  - what
- id: matchallow
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/libraries/LibExchange.sol
  lines:
  - 223
  - 233
  has: '!= _orderBook'
  says: the recovered signer must equal the order-book address, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: salt
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/libraries/LibExchange.sol
  lines:
  - 182
  - 183
  has: if (_orderLeft.salt > 0) {
  says: the allowance is checked only for orders with a non-zero salt (third-party orders)
  for:
  - what
- id: verify-match
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/exchange/helper/ExchangeHelper.sol
  lines:
  - 252
  - 262
  has: LibExchange.verifyMatch(
  says: this helper's verifyMatch runs the order-book check
  for:
  - what
- id: verify-collection
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/exchange/helper/ExchangeHelper.sol
  lines:
  - 119
  - 126
  has: LibExchange.verifyMatchAllowance(
  says: verifyCollectionBid checks the allowance against the helper's stored orderBook
  for:
  - what
- id: init
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/exchange/helper/ExchangeHelper.sol
  line: 70
  has: orderBook = _orderBook;
  says: initialize sets the stored order-book key
  for:
  - action
  - evidence-2
  - what
- id: initializer
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/exchange/helper/ExchangeHelper.sol
  line: 68
  has: ) public initializer {
  says: initialize is an initializer and runs once
  for:
  - action
  - evidence-2
  - what
- id: reinit
  call: '0xa46c1a4f05609c36f0389d6fc2ceb2e5ae86b487'
  fn: initialize(address,address,address,address,uint256)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000dd'
  - 1
  reverts_with: '0xf92ee8a9'
  says: 'initialize reverts with InvalidInitialization at the block: the stored key cannot be reset'
  for:
  - action
  - evidence-2
  - what
- id: authorize
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/exchange/helper/ExchangeHelper.sol
  line: 417
  has: function _authorizeUpgrade(address newImplementation) internal virtual override onlyUpgradeManager {}
  says: only the upgrade manager can authorize an upgrade
  for:
  - action
  - evidence-2
  - what
- id: upgrade-reverts
  call: '0xa46c1a4f05609c36f0389d6fc2ceb2e5ae86b487'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - 0x
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'UpgradeManager: Sender is not upgrade manager'
  says: an upgrade from another caller reverts
  for:
  - action
  - evidence-2
  - what
- id: upgrade-mgr
  call: '0xa46c1a4f05609c36f0389d6fc2ceb2e5ae86b487'
  fn: upgradeManager()(address)
  is: '0x4c1de5d424fc5666837de3281dae6689cd4f5d88'
  says: the upgrade manager is 0x4c1d…5D88, a Safe
  for:
  - action
  - what
- id: owner
  call: '0xa46c1a4f05609c36f0389d6fc2ceb2e5ae86b487'
  fn: owner()(address)
  is: '0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f'
  says: the owner is 0xe844…5F3f
  for:
  - notes
- id: owner-nonce
  nonce: '0xe844a24537f1dc5fe057b8f14f0d2841d4655f3f'
  is: 3
  says: the owner has sent 3 transactions, so the key is live
  for:
  - notes
- id: set-upgrade-mgr
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/access/UpgradeManager.sol
  lines:
  - 44
  - 46
  has: function setUpgradeManager(address _upgradeManager) external onlyOwner {
  says: the owner can replace the upgrade manager
  for:
  - notes
- id: safe-threshold
  call: '0x4c1de5d424fc5666837de3281dae6689cd4f5d88'
  fn: getThreshold()(uint256)
  is: 2
  says: the upgrade manager Safe needs 2 signatures
  for:
  - notes
- id: safe-owners
  call: '0x4c1de5d424fc5666837de3281dae6689cd4f5d88'
  fn: getOwners()(address[])
  is:
  - '0xcf676f84b38dd7610de872b91cfdb7bfdb1eccf8'
  - '0x3c94e4ad6bcae45e69aa821e700bdb1199460e7c'
  - '0x3301e6962d352a4f36c1932affbad736023a4ce5'
  says: the upgrade manager Safe has 3 owners
  for:
  - notes
- id: slot1
  storage: '0xa46c1a4f05609c36f0389d6fc2ceb2e5ae86b487'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000004e992e34df70a3a903408da308bdc1349277b6cd'
  says: slot 1 holds the exchange address this helper serves
  for:
  - notes
- id: slot2
  storage: '0xa46c1a4f05609c36f0389d6fc2ceb2e5ae86b487'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x000000000000000000000000697d5ea4c9ae01ebda46230f81424091485a6f68'
  says: slot 2 holds the stored order-book key 0x697d…6F68
  for:
  - evidence-1
  - what
- id: exchange-storage
  call: '0xffe2e29a70a7f1f1a019be3b5404e3195426ad43'
  fn: getHelperProxy()(address)
  is: '0xa46c1a4f05609c36f0389d6fc2ceb2e5ae86b487'
  says: the exchange's storage points its helper at this address
  for:
  - evidence-3
  - what
- id: exchange-orderbook
  call: '0xffe2e29a70a7f1f1a019be3b5404e3195426ad43'
  fn: getOrderBook()(address)
  is: '0x697d5ea4c9ae01ebda46230f81424091485a6f68'
  says: the exchange's storage holds the same order-book key
  for:
  - evidence-3
- id: exchange-storage-addr
  call: '0x4e992e34df70a3a903408da308bdc1349277b6cd'
  fn: _storage()(address)
  is: '0xffe2e29a70a7f1f1a019be3b5404e3195426ad43'
  says: the exchange at slot 1 keeps its settings in this storage contract
  for:
  - evidence-3
  - what
- id: exchange-match
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/exchange/Exchange.sol
  lines:
  - 324
  - 332
  has: _storage.getOrderBook(),
  says: the exchange passes its stored order-book key to this helper's verifyMatch
  for:
  - what
- id: exchange-caller
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/exchange/Exchange.sol
  lines:
  - 296
  - 305
  has: bytes memory orderBookSignatureLeft,
  says: matchOrders takes the order-book signature from its caller and is public payable
  for:
  - justification
  - what
- id: helper-caller
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/exchange/helper/ExchangeHelper.sol
  lines:
  - 101
  - 106
  has: bytes[] calldata orderBookSignatures
  says: matchCollectionBidOrder takes the order-book signatures from its caller and is external payable
  for:
  - justification
  - what
- id: key-code
  code: '0x697d5ea4c9ae01ebda46230f81424091485a6f68'
  is: empty
  says: the order-book key has no code at the block
  for:
  - evidence-3
  - what
- id: key-nonce
  nonce: '0x697d5ea4c9ae01ebda46230f81424091485a6f68'
  is: 0
  says: the order-book key has sent no transaction
  for:
  - evidence-3
- id: paused
  call: '0x4e992e34df70a3a903408da308bdc1349277b6cd'
  fn: paused()(bool)
  is: false
  says: the exchange is not paused at the block
  for:
  - notes
- id: maker-1271
  source: '0x93e0ac392e4f093c98077c53db1c381bacccdf76'
  file: contracts/libraries/LibExchange.sol
  lines:
  - 150
  - 160
  has: IERC1271(_order.maker).isValidSignature(
  says: the ERC-1271 branch is for the order maker, not the order-book key
  for:
  - notes
- id: storage-owner
  storage: '0xffe2e29a70a7f1f1a019be3b5404e3195426ad43'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000004e992e34df70a3a903408da308bdc1349277b6cd'
  says: ExchangeStorage's owner (slot 0) is the exchange proxy 0x4e99…B6CD
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a46c1a4f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Energi ExchangeHelper (EIP-1967 proxy to verified implementation 0x93e0ac39, 170-byte proxy, upgradeable
    via 2-of-3 Safe upgrade manager 0x4c1d...5d88, owner 0xe844... nonce 3 can replace it): verifyMatch and verifyCollectionBid
    recover the order-book match-allowance signature through LibSignature.recover (ecrecover, line 94) and require
    it to equal the stored orderBook (slot 2, 0x697d...6f68, an EOA with no code and nonce 0); initialize sets it
    once and reverts now; no setter, no ERC-1271 path. If the key''s account takes real code, recovery returns nothing
    and third-party matches revert; the caller submits the match and cannot make the key vouch. PQ-17 INFORMATIONAL,
    impact liveness, unfixed: third-party. Project energi-core from the source''s @author line. Refuter agreed with
    no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyMatch/verifyCollectionBid recover the order-book allowance via LibSignature.recover and require it equal slot 2; initialize is one-shot and only the upgrade manager upgrades; the caller submits, so the key cannot vouch (third-party)."
  claims: "c30a542f93e12a0b7c5b934f9d365ca145563e7d502fe8fad8a01988467afaa2"
related: []
---

## What happens

Energi's exchange uses this helper to check match allowances for third-party orders: ECDSA must recover its stored key or it reverts; only an upgrade replaces it. If the key's account takes real code, recovery returns nothing and matches fail; the caller submits the match, so the key cannot vouch.

## Evidence

- [Verified source](https://etherscan.io/address/0x93e0ac392e4f093c98077c53db1c381bacccdf76#code) recovers the order-book signer with ecrecover and reverts unless it equals the stored key.
- [The helper's source](https://etherscan.io/address/0x93e0ac392e4f093c98077c53db1c381bacccdf76#code) sets the order-book key in initialize, which runs once, and only the upgrade manager can authorize an upgrade.
- The [exchange's storage](https://etherscan.io/address/0xffe2e29a70a7f1f1a019be3b5404e3195426ad43) points its helper at this address; the [order-book key](https://etherscan.io/address/0x697d5ea4c9ae01ebda46230f81424091485a6f68) has no code and has sent no transaction.

## Reviewer notes

### Mechanism

ExchangeHelper (proxy 0xa46c…, implementation 0x93e0…) stores orderBook at slot 2 (0x697d…6f68), set only in initialize (ExchangeHelper.sol:70; initializer :68; calling it again reverts InvalidInitialization). Its verifyMatch (:241-263) calls LibExchange.verifyMatch, which for orders with salt > 0 (LibExchange.sol:182-205) calls verifyMatchAllowance (:208-234): the EIP-712 allowance hash is recovered by LibSignature.recover (:236-250), which calls ecrecover and requires signer != 0 (LibSignature.sol:94,97), and must equal _orderBook or it reverts. verifyCollectionBid (:110-127) does the same with the helper's own orderBook. The exchange (storage 0xffe2…, slot 1 0x4e99…) returns this helper from getHelperProxy() and the same key from getOrderBook(); its matchOrders (Exchange.sol:296-341) takes the order-book signatures from the caller (public payable) and passes its stored orderBook to helper.verifyMatch. Only an upgrade replaces the key: no setter in ExchangeHelper; _authorizeUpgrade (:417) is onlyUpgradeManager; upgradeToAndCall from any other caller reverts; the upgrade manager is a 2-of-3 Safe (0x4c1d…), and the owner (0xe844…, nonce 3) can replace it (UpgradeManager.sol:44-46). Under EIP-8151, once the key's account takes real code, ecrecover returns nothing, LibSignature.recover reverts and the match reverts; the caller sends the transaction, so the key cannot vouch: unfixed third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for the order-book key: none; recoverMatchAllowanceSigner calls LibSignature.recover directly (LibExchange.sol:236-250). The ERC-1271 branch (:150-160) is for the order maker in verifyOrder.
- Ruled out: A setter for the key: none in ExchangeHelper's source (orderBook written only at ExchangeHelper.sol:70; initialize reverts InvalidInitialization now). ExchangeStorage.setOrderBook is restricted to its owner (slot 0 of 0xffe2… = the exchange proxy), and the exchange implementation never calls it.
- Ruled out: The exchange paused: paused() is false at the block.
- Ruled out: Fixed gas: LibSignature.recover gives ecrecover all gas; no replay exists for this address in the dossier.
- Ruled out: The key has no code at the block and nonce 0, so it signs today; the break starts only when its account takes real code.
- Ruled out: The key's account sending the transaction: matchOrders and matchCollectionBidOrder are public/external payable with no caller gate and take the order-book signature from the caller, so the sender is not the key's account and the vouch does not reach it.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.

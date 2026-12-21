---
id: metasaltmarket-8c909882-own-signature-only-exit
format: 2
title: MetaSaltMarket sellers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A seller that moves its own account to real code loses only the signed order path; buyers are unaffected.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c9098822e0ad0a258598bd26c6fe6b8cda1d8be'
  name: MetaSaltMarket
  code: verified
  code_url: https://etherscan.io/address/0x253f73d2c5e837acfae9e88afb470f36922cefb1#code
  proxy_of: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x174dea7e9e321aef1c17b23b94f30447b64dfd79'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade the order check to accept ERC-1271 signatures, or tell sellers to complete sales before their accounts
  take real code.
evidence_level: source
checks:
- id: recover
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/OrderValidator.sol
  line: 37
  has: signer = _hashTypedDataV4(hash).recover(signature);
  says: validate recovers the order's EIP-712 hash with the ECDSA recover helper
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/OrderValidator.sol
  line: 39
  has: if (signer != order.maker) {
  says: the recovered signer must equal the order's maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: skip-maker
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/OrderValidator.sol
  line: 33
  has: if (_msgSender() != order.maker) {
  says: validate asks for a signature only when the caller is not the order's maker
  for:
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/lib/LibSignature.sol
  line: 83
  has: signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - justification
  - what
- id: zero-revert
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/lib/LibSignature.sol
  line: 86
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns no address reverts the call
  for:
  - justification
  - what
- id: no-erc1271
  selector: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the implementation code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-erc1271-legacy
  selector: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the implementation code
  for:
  - evidence-1
- id: caller-buyer
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/MarketCore.sol
  line: 85
  has: require(orderRight.maker == msg.sender, "should be buyer!");
  says: matchOrders requires the caller to be the buyer named in the right order
  for:
  - evidence-2
  - justification
  - what
- id: left-sig
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/MarketCore.sol
  line: 86
  has: validateFull(orderLeft, signatureLeft);
  says: matchOrders validates the sell order's signature before transferring
  for:
  - evidence-2
  - what
- id: seller
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/MarketCore.sol
  line: 25
  has: address seller = orderLeft.maker;
  says: the seller is the maker of the left order
  for:
  - what
- id: transfer
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/MarketCore.sol
  lines:
  - 23
  - 34
  has: transferERC721(orderLeft.makeAsset, seller, buyer);
  says: matchAndTransfer moves the sell order's asset from its maker to the buyer
  for:
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/TransferManager.sol
  line: 56
  has: IERC721Upgradeable(token).transferFrom(from, to, tokenId);
  says: the market pulls the seller's token with transferFrom
  for:
  - evidence-2
  - what
- id: cancel-gate
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/MarketCore.sol
  line: 69
  has: require(_msgSender() == order.maker, "not a maker");
  says: cancel can be called only by the order's maker
  for:
  - what
- id: cancel-mark
  source: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  file: contracts/MarketCore.sol
  line: 71
  has: orderState[orderKeyHash] = 3;
  says: cancel marks the order's state and transfers nothing
  for:
  - what
- id: impl-slot
  storage: '0x8c9098822e0ad0a258598bd26c6fe6b8cda1d8be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x253f73d2c5e837acfae9e88afb470f36922cefb1'
  says: the EIP-1967 implementation slot points to 0x253f73d2c5e837acfae9e88afb470f36922cefb1
  for:
  - evidence-3
- id: admin-slot
  storage: '0x8c9098822e0ad0a258598bd26c6fe6b8cda1d8be'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x174dea7e9e321aef1c17b23b94f30447b64dfd79'
  says: the EIP-1967 admin slot is the ProxyAdmin 0x174dea7e9e321aef1c17b23b94f30447b64dfd79
  for:
  - action
  - evidence-3
- id: admin-owner
  call: '0x174dea7e9e321aef1c17b23b94f30447b64dfd79'
  fn: owner()(address)
  is: '0xfcc6f84bf615b0a2001b2e73315d285745fb3821'
  says: the ProxyAdmin is owned by 0xfcc6f84bf615b0a2001b2e73315d285745fb3821
  for:
  - action
  - evidence-3
- id: admin-upgrade
  source: '0x8c9098822e0ad0a258598bd26c6fe6b8cda1d8be'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  line: 62
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner {
  says: the ProxyAdmin's owner can upgrade the proxy to a new implementation
  for:
  - action
  - evidence-3
- id: admin-live
  nonce: '0xfcc6f84bf615b0a2001b2e73315d285745fb3821'
  min: 1
  says: the ProxyAdmin's owner has sent transactions, so it is a live key
  for:
  - action
  - evidence-3
- id: admin-eoa
  code: '0xfcc6f84bf615b0a2001b2e73315d285745fb3821'
  is: empty
  says: the ProxyAdmin's owner is an externally owned account
  for:
  - action
- id: not-paused
  call: '0x8c9098822e0ad0a258598bd26c6fe6b8cda1d8be'
  fn: paused()(bool)
  is: false
  says: the market is not paused at the block
  for:
  - evidence-3
- id: proxy-owner
  call: '0x8c9098822e0ad0a258598bd26c6fe6b8cda1d8be'
  fn: owner()(address)
  is: '0xfcc6f84bf615b0a2001b2e73315d285745fb3821'
  says: the market's owner is the same account that owns the ProxyAdmin
  for:
  - notes
- id: init-slot
  storage: '0x8c9098822e0ad0a258598bd26c6fe6b8cda1d8be'
  slot: '0x0'
  is: 1
  says: the proxy's initializer slot is set, so the market is initialized
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8c909882, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MetaSaltMarket proxy at 0x8c9098822e0ad0a258598bd26c6fe6b8cda1d8be (EIP-1967 implementation 0x253f73d2c5e837acfae9e88afb470f36922cefb1)
    fills a seller''s signed order in matchOrders, requiring the seller''s ECDSA signature against order.maker with
    no ERC-1271 path; sellers have no direct sell call, so a seller whose account takes real code loses signed orders
    while buyers need no signature. INFORMATIONAL PQ-16 (own-signature-only-exit, impact liveness). The proxy is
    initialized, not paused, and its ProxyAdmin owner is a live EOA that can upgrade the implementation. Refuter
    agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: matchOrders requires the seller's ECDSA signature against order.maker with no ERC-1271 path, sellers have no direct sell call, and the proxy is initialized, not paused and upgradeable; PQ-16 INFORMATIONAL liveness follows."
  claims: "98dcacd1edf34554ef4cd03501573c2c0e38d36f5ac01e6b69c6b19cc44b0337"
related: []
---

## What happens

MetaSaltMarket fills a seller's signed order when a buyer calls matchOrders with the seller's ECDSA signature. A seller whose account takes real code can no longer be recovered, so the order cannot fill. Sellers have no direct call to sell; an EIP-7702 delegation keeps working.

## Evidence

- [OrderValidator](https://etherscan.io/address/0x253f73d2c5e837acfae9e88afb470f36922cefb1#code) recovers the order's EIP-712 hash with ECDSA and requires the signer to equal order.maker; there is no ERC-1271 path.
- [matchOrders](https://etherscan.io/address/0x253f73d2c5e837acfae9e88afb470f36922cefb1#code) requires the caller to be the buyer named in the right order; the sell order's maker must sign when the caller is someone else.
- [The proxy](https://etherscan.io/address/0x8c9098822e0ad0a258598bd26c6fe6b8cda1d8be#code) runs this implementation, is not paused, and its admin is a ProxyAdmin whose owner can upgrade it.

## Reviewer notes

### Mechanism

matchOrders (MarketCore.sol lines 75-93) requires orderRight.maker == msg.sender (line 85), so the caller is the buyer. validateFull (line 86) checks orderState and calls validate (OrderValidator.sol lines 32-43): when _msgSender() != order.maker it hashes the order with EIP-712 (LibOrder.hash), recovers it with LibSignature.recover (line 37) and reverts unless the signer equals order.maker (line 39). LibSignature.recover calls ecrecover (LibSignature.sol line 83) and reverts when it returns address(0) (line 86). For the sell order (orderLeft) the caller is the buyer, so the seller's ECDSA signature is required; the buy order's maker is the caller, so its signature check is skipped (line 33). matchAndTransfer (lines 23-50) sets seller = orderLeft.maker (line 25), pulls the asset from seller to buyer (line 34; TransferManager.sol line 56) and pays the seller. No ERC-1271 call exists (selectors 0x1626ba7e and 0x20c13b0b absent). cancel (lines 68-73) only sets orderState to 3; no other external function transfers a maker's asset. The admin is ProxyAdmin 0x174dea7e9e321aef1c17b23b94f30447b64dfd79, owned by live EOA 0xfcc6f84bf615b0a2001b2e73315d285745fb3821, which can call upgrade (ProxyAdmin.sol line 62).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the interface is imported but never called; selectors 0x1626ba7e and 0x20c13b0b are absent from the implementation code, and validate has only the ECDSA branch (OrderValidator.sol lines 32-43).
- Ruled out: Direct call by the seller: matchOrders requires orderRight.maker == msg.sender (line 85), so a seller calling only matches orders it made itself; cancel (lines 68-73) only marks the order cancelled; no other external function transfers a maker's asset.
- Ruled out: Fixed gas: the implementation's ecrecover call uses GAS (STATICCALL at code offset 0x1fd1), so no gas amount is fixed; the dossier has no replays or recent calls, and nothing fails with nobody migrating.
- Ruled out: State at the block: implementation slot 0x253f73d2c5e837acfae9e88afb470f36922cefb1, admin ProxyAdmin 0x174dea7e9e321aef1c17b23b94f30447b64dfd79 owned by EOA 0xfcc6f84bf615b0a2001b2e73315d285745fb3821 (nonce 65), paused() false, owner() 0xfcc6f84bf615b0a2001b2e73315d285745fb3821, protocolFee 10, Initializable slot 0 = 1; the path is open.
- Ruled out: Activity: the study's tables hold no activity for this address, so no use is claimed; the market is initialized, not paused, and a live owner can keep it running.
- Ruled out: Other copies: the dossier lists copies 1; the implementation 0x253f73d2c5e837acfae9e88afb470f36922cefb1 is not used alone (its row was settled removed), and this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

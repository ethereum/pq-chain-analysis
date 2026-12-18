---
id: exchangev2-8c5b75a6-signed-shortcut-lost
format: 2
title: Exchange makers whose accounts take real code lose ECDSA-signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only a maker whose account takes real code loses its ECDSA-signed orders; a direct call still fills
  or cancels.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c5b75a613946ed0020c10ba282fff1bfbe8f98f'
  name: ExchangeV2
  code: verified
  code_url: https://etherscan.io/address/0x14ea96fdcd1d58f089803e7ab8c5656775426542#code
  proxy_of: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  copies: 1
  upgradeable: 'yes'
  admin: '0x35d36f97cbd6e55be0efd8b865d68bcd91cfeb91'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade the order check to ask ERC-1271 when ECDSA recovery fails, so makers whose accounts take real code
  keep signed orders.
evidence_level: source
checks:
- id: direct
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 30
  has: if (_msgSender() != order.maker) {
  says: the signature is checked only when someone other than the maker sends the call
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: len65
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 33
  has: if (signature.length == 65) {
  says: a 65-byte signature goes to ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 34
  has: signer = _hashTypedDataV4(hash).recover(signature);
  says: the order's EIP-712 hash is recovered with ECDSA
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: erc1271
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  lines:
  - 36
  - 41
  has: IERC1271(order.maker).isValidSignature(_hashTypedDataV4(hash), signature) == MAGICVALUE
  says: ERC-1271 is asked only after recovery returns an address other than the maker
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: is-contract
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 37
  has: if (order.maker.isContract()) {
  says: a maker with code takes the ERC-1271 branch
  for:
  - notes
- id: magic
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 16
  has: bytes4 constant internal MAGICVALUE = 0x1626ba7e;
  says: the ERC-1271 answer must be the final standard's magic value
  for:
  - notes
- id: salt0
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  lines:
  - 23
  - 28
  has: require(_msgSender() == order.maker, "maker is not tx sender");
  says: an order with salt 0 is only valid when its maker sends the call
  for:
  - notes
- id: ecrecover
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/libraries/contracts/LibSignature.sol'
  line: 84
  has: signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile directly
  for:
  - evidence-2
  - what
- id: zero-revert
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/libraries/contracts/LibSignature.sol'
  line: 87
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: recovery that returns no address reverts the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: match
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/exchange-v2/contracts/ExchangeV2Core.sol'
  lines:
  - 35
  - 42
  has: validateFull(orderLeft, signatureLeft);
  says: matchOrders validates both orders before filling them
  for:
  - evidence-3
  - justification
  - what
- id: validate-full
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/exchange-v2/contracts/ExchangeV2Core.sol'
  lines:
  - 125
  - 128
  has: validate(order, signature);
  says: validateFull ends in OrderValidator.validate
  for:
  - evidence-1
  - what
- id: cancel
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@rarible/exchange-v2/contracts/ExchangeV2Core.sol'
  lines:
  - 27
  - 33
  has: require(_msgSender() == order.maker, "not a maker");
  says: cancel takes the maker's direct call and needs no signature
  for:
  - evidence-3
  - justification
  - what
- id: extcodesize
  source: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  file: '@openzeppelin/contracts-upgradeable/utils/AddressUpgradeable.sol'
  lines:
  - 31
  - 34
  has: assembly { size := extcodesize(account) }
  says: isContract is true for any account with code, a delegation included
  for:
  - notes
- id: impl-slot
  storage: '0x8c5b75a613946ed0020c10ba282fff1bfbe8f98f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000014ea96fdcd1d58f089803e7ab8c5656775426542'
  says: the proxy's EIP-1967 implementation slot names 0x14ea96fd at the block
  for:
  - notes
- id: admin-slot
  storage: '0x8c5b75a613946ed0020c10ba282fff1bfbe8f98f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000035d36f97cbd6e55be0efd8b865d68bcd91cfeb91'
  says: the proxy's upgrade admin is the ProxyAdmin 0x35d36f97
  for:
  - action
- id: init-flag
  storage: '0x8c5b75a613946ed0020c10ba282fff1bfbe8f98f'
  slot: '0x0'
  is: '0x1'
  says: the proxy's initializer flag is set, so it is the initialized copy in use
  for:
  - notes
- id: owner
  call: '0x8c5b75a613946ed0020c10ba282fff1bfbe8f98f'
  fn: owner()(address)
  is: '0x199391e983ed22ada0041e6f06d2753975f5e1ec'
  says: the exchange's owner is 0x199391e9 at the block
  for:
  - notes
- id: fee-receiver
  call: '0x8c5b75a613946ed0020c10ba282fff1bfbe8f98f'
  fn: defaultFeeReceiver()(address)
  is: '0x1cf0df2a5a20cd61d68d4489eebbf85b8d39e18a'
  says: the exchange has a default fee receiver configured
  for:
  - notes
- id: royalties
  call: '0x8c5b75a613946ed0020c10ba282fff1bfbe8f98f'
  fn: royaltiesRegistry()(address)
  is: '0x5b68becb7bab1843230bc635c3c5fce195be6653'
  says: the exchange has a royalties registry configured
  for:
  - notes
- id: proxy-upgrade-src
  source: '0x8c5b75a613946ed0020c10ba282fff1bfbe8f98f'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy exposes upgradeTo to its admin
  for:
  - action
- id: admin-upgrade-src
  source: '0x8c5b75a613946ed0020c10ba282fff1bfbe8f98f'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 62
  - 64
  has: function upgrade(TransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner {
  says: the ProxyAdmin owner can upgrade the proxy to a new implementation
  for:
  - action
- id: admin-owner
  call: '0x35d36f97cbd6e55be0efd8b865d68bcd91cfeb91'
  fn: owner()(address)
  is: '0x199391e983ed22ada0041e6f06d2753975f5e1ec'
  says: the ProxyAdmin is owned by the same account as the exchange
  for:
  - action
- id: admin-impl
  call: '0x35d36f97cbd6e55be0efd8b865d68bcd91cfeb91'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x8c5b75a613946ed0020c10ba282fff1bfbe8f98f'
  is: '0x14ea96fdcd1d58f089803e7ab8c5656775426542'
  says: the ProxyAdmin reports the implementation the proxy runs
  for:
  - action
- id: owner-code
  code: '0x199391e983ed22ada0041e6f06d2753975f5e1ec'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
- id: owner-nonce
  nonce: '0x199391e983ed22ada0041e6f06d2753975f5e1ec'
  is: 34
  says: the owner key has sent 34 transactions, so it is live
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8c5b75a613946ed0020c10ba282fff1bfbe8f98f'
  is: 0
  says: the exchange holds no ETH at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; a delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8c5b75a6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 INFORMATIONAL notice: initialized EIP-1967 proxy runs ExchangeV2 implementation
    0x14ea96fd, upgradeable via ProxyAdmin 0x35d36f97 owned by exchange owner 0x199391e9; OrderValidator skips the
    signature when the maker is the caller, recovers 65-byte ECDSA signatures with ecrecover and reverts on zero
    before asking ERC-1271, so a maker whose account takes real code loses signed orders while direct fill (matchOrders
    as maker) and cancel remain; EIP-7702 delegation still works. No correction to the draft.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 26 checks reproduce at block 26438999: the ExchangeV2 proxy is initialized and upgradeable, OrderValidator skips signatures for the maker as caller, recovers 65-byte ECDSA signatures and reverts on zero before asking ERC-1271, so a maker with real code loses signed orders while direct fill/cancel remain; PQ-19 INFORMATIONAL notice is right."
  claims: "4ec5f47ac236d5568dcd14ac68c49391383cfa0542ae4f9367f3f108b190e7ad"
related: []
---

## What happens

This exchange fills an order when its maker calls or signed it; a 65-byte signature is checked by ECDSA first. If the maker's account takes real code, that signature reverts before ERC-1271 is asked. The maker can still fill or cancel its order by a direct call; an EIP-7702 delegation still works.

## Evidence

- [validate](https://etherscan.io/address/0x14ea96fdcd1d58f089803e7ab8c5656775426542#code) skips the signature when the maker sends the call and recovers a 65-byte signature with ECDSA before ERC-1271.
- [recover](https://etherscan.io/address/0x14ea96fdcd1d58f089803e7ab8c5656775426542#code) reverts when ECDSA returns no address, so ERC-1271 is never asked about that signature.
- [matchOrders](https://etherscan.io/address/0x14ea96fdcd1d58f089803e7ab8c5656775426542#code) skips the signature when the maker sends the call, and cancel lets the maker void its own order directly.

## Reviewer notes

### Mechanism

This proxy's EIP-1967 implementation slot names ExchangeV2 at 0x14ea96fd. matchOrders (ExchangeV2Core.sol lines 35-50) calls validateFull on both orders (lines 41-42), which calls LibOrder.validate and OrderValidator.validate (lines 125-128). validate skips the signature when the caller is the maker (line 30). An order with salt 0 needs the maker as caller (lines 23-28). Otherwise a 65-byte signature is recovered with LibSignature.recover over the EIP-712 hash (lines 33-34); recover calls ecrecover (LibSignature.sol line 84) and requires a nonzero result (line 87). Only when the recovered address differs from the maker, or the signature is not 65 bytes, and the maker has code (extcodesize > 0, AddressUpgradeable.sol lines 31-34) is IERC1271.isValidSignature asked (lines 36-41), requiring magic 0x1626ba7e (line 16). Under EIP-8151 ecrecover returns nothing for an account with real code, so a maker with real code's 65-byte ECDSA order reverts at LibSignature line 87 before ERC-1271; a contract maker can still sign through ERC-1271 with a signature that is not 65 bytes. The maker calling matchOrders itself skips the signature (line 30), and cancel (ExchangeV2Core lines 27-33) needs only the maker as sender. The proxy is upgradeable: its EIP-1967 admin is ProxyAdmin 0x35d36f97, owned by 0x199391e9, the exchange owner (no code, nonce 34).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a maker with real code on a 65-byte signature: recover reverts on a zero result (LibSignature.sol line 87) before the ERC-1271 branch (OrderValidator.sol lines 36-41); a contract maker can still sign through ERC-1271 with a signature that is not 65 bytes.
- Ruled out: a rated issue: no fixed gas amount; LibSignature calls Solidity's ecrecover built-in (line 84), which forwards the gas it needs. A signed order is checked in the same matchOrders call that fills it, so no other party relied on it beforehand.
- Ruled out: a stored or fixed signer key: the recovered address is compared with order.maker, the maker named in the order, not a key the contract keeps.
- Ruled out: a closed path: no pause function exists; the owner 0x199391e9 is a live account without code (nonce 34); the ProxyAdmin 0x35d36f97 is owned by the same account and can upgrade the implementation; the exchange holds no ETH at the block.
- Ruled out: an unused implementation: this address is the initialized proxy (initializer flag slot 0 is 1; owner(), defaultFeeReceiver() and royaltiesRegistry() are set), not the implementation 0x14ea96fd; the implementation address was settled removed as not used on its own, and this proxy is the copy in use.
- Ruled out: copies: the row records this address alone running this code (copies 1); other addresses running the same code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

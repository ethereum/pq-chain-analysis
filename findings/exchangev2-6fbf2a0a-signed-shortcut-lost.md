---
id: exchangev2-6fbf2a0a-signed-shortcut-lost
format: 2
title: NFT exchange makers whose accounts take real code lose ECDSA-signed orders
status: confirmed
severity: INFORMATIONAL
justification: Only a maker that moves its own account to real code loses its signed orders; a direct call still
  trades.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6fbf2a0ab0ace47552b1ad39c1d184acb8097b6b'
  name: ExchangeV2
  code: verified
  code_url: https://etherscan.io/address/0xfb33882a7b863b2951431488d68ee8e9b2c14119#code
  proxy_of: '0xfb33882a7b863b2951431488d68ee8e9b2c14119'
  copies: 3
  family: 24f707b6d1624560a9fe4faa4d18eb66
  upgradeable: 'yes'
  admin: '0x6e9b64981289565860e6b0f58c33532f213f8bb9'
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
  source: '0xfb33882a7b863b2951431488d68ee8e9b2c14119'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 30
  has: if (_msgSender() != order.maker) {
  says: the signature is checked only when someone other than the maker sends the call
  for:
  - evidence-1
  - justification
  - what
- id: len65
  source: '0xfb33882a7b863b2951431488d68ee8e9b2c14119'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 33
  has: if (signature.length == 65) {
  says: a 65-byte signature goes to ECDSA recovery
  for:
  - evidence-1
  - what
- id: recover
  source: '0xfb33882a7b863b2951431488d68ee8e9b2c14119'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  line: 34
  has: signer = _hashTypedDataV4(hash).recover(signature);
  says: the order's EIP-712 hash is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xfb33882a7b863b2951431488d68ee8e9b2c14119'
  file: '@rarible/exchange-v2/contracts/OrderValidator.sol'
  lines:
  - 36
  - 41
  has: IERC1271(order.maker).isValidSignature(_hashTypedDataV4(hash), signature) == MAGICVALUE
  says: ERC-1271 is asked only after recovery returns an address other than the maker
  for:
  - action
  - evidence-1
  - what
- id: zero-revert
  source: '0xfb33882a7b863b2951431488d68ee8e9b2c14119'
  file: '@rarible/lib-signature/contracts/LibSignature.sol'
  line: 87
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: recovery that returns no address reverts the call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: match
  source: '0xfb33882a7b863b2951431488d68ee8e9b2c14119'
  file: '@rarible/exchange-v2/contracts/ExchangeV2Core.sol'
  lines:
  - 150
  - 157
  has: validateOrders(orderLeft, signatureLeft, orderRight, signatureRight);
  says: matchOrders validates both orders, then fills them
  for:
  - what
- id: admin-slot
  storage: '0x6fbf2a0ab0ace47552b1ad39c1d184acb8097b6b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x6e9b64981289565860e6b0f58c33532f213f8bb9'
  says: the proxy's upgrade admin is the ProxyAdmin 0x6e9b…8bb9
  for:
  - action
- id: admin-owner
  call: '0x6e9b64981289565860e6b0f58c33532f213f8bb9'
  fn: owner()(address)
  is: '0x415489235d5199c4e16f8cc8cef52685255002ad'
  says: the ProxyAdmin is owned by 0x4154…02ad
  for:
  - action
- id: owner-eoa
  nonce: '0x415489235d5199c4e16f8cc8cef52685255002ad'
  min: 32
  says: the ProxyAdmin's owner has sent transactions, so it is a live key
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6fbf2a0a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Rarible ExchangeV2 proxy, 65-byte ECDSA order signatures revert when nothing is
    recovered (LibSignature 87) before ERC-1271; the maker can still trade or cancel by a direct call; upgradeable
    by a live owner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exchangev2-6fbf2a0a-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "ce23fd986b11af64971e6a7d73ba87083ceced9736d727cef1d861d6d6e911a1"
related: []
---

## What happens

This exchange fills an order when its maker sends the call or signed it; a 65-byte signature is checked with ECDSA first. If the maker's account takes real code, that signature reverts before ERC-1271 is asked. The maker can still trade by a direct call; an EIP-7702 delegation keeps working.

## Evidence

- [validate](https://etherscan.io/address/0xfb33882a7b863b2951431488d68ee8e9b2c14119#code) skips the signature when the maker sends the call and recovers a 65-byte signature with ECDSA before ERC-1271.
- [recover](https://etherscan.io/address/0xfb33882a7b863b2951431488d68ee8e9b2c14119#code) reverts when ECDSA returns no address, so ERC-1271 is never asked about that signature.

## Reviewer notes

### Mechanism

The proxy runs ExchangeV2. matchOrders, directPurchase and directAcceptBid call validateFull, then validate (OrderValidator.sol lines 24-50). An order with salt 0 needs the maker as sender. Otherwise, if the sender is not the maker, a 65-byte signature is recovered with LibSignature.recover over the EIP-712 hash; recover requires a nonzero result (LibSignature.sol line 87) and reverts otherwise. Only when the recovered address differs from a nonzero maker, or the signature is not 65 bytes, and the maker has code, is IERC1271.isValidSignature asked. Under EIP-8151 a maker with real code recovers nothing, so its 65-byte ECDSA orders revert with 'ECDSA: invalid signature'; a contract maker can still sign through ERC-1271 only with a signature that is not 65 bytes. The maker sending matchOrders itself skips the signature (line 30), and cancel needs only the maker as sender. No pause or role guards the path; LibOrder.validate checks only the order's start and end dates. The proxy is upgradeable: its EIP-1967 admin is a ProxyAdmin whose owner is an account with no code and nonce 32, the same account as the exchange's owner().

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for makers with real code on a 65-byte signature: recover reverts on a zero result (LibSignature.sol line 87) before the ERC-1271 branch (OrderValidator.sol lines 36-41).
- Ruled out: A rated issue: no fixed gas amount; recover uses Solidity ecrecover, which forwards the gas it needs. A signed order is checked in the same call that fills it, so no other party has acted on it beforehand.
- Ruled out: Unused implementation: this address is the initialized proxy (initialized slot 1, owner() set), not the implementation.
- Ruled out: Whose money: the proxy holds no ETH; what it moves belongs to the makers, but no check here shows holdings, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

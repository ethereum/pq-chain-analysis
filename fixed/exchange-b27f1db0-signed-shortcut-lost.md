---
id: exchange-b27f1db0-signed-shortcut-lost
format: 2
title: 'Dormant 0x v3 Exchange: makers lose ECDSA orders once accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only a maker moving its account to real code loses ECDSA orders; preSign stays open, and fills are
  dormant.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  name: Exchange
  project: 0x
  code: verified
  code_url: https://etherscan.io/address/0xb27f1db0a7e473304a5a06e54bdf035f671400c0#code
  copies: 1
  admin: '0x7d3455421bbc5ed534a83c88fd80387dc8271392'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers whose accounts move to real code to approve orders with preSign instead of ECDSA signatures.
evidence_level: source
checks:
- id: team
  source: '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  file: /Users/amir/github/0xproject/0x-monorepo/contracts/exchange/contracts/src/MixinSignatureValidator.sol
  line: 3
  has: Copyright 2019 ZeroEx Intl.
  says: the verified source is 0x's (ZeroEx Intl.)
  for:
  - project
  - what
- id: maker
  source: '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  file: /Users/amir/github/0xproject/0x-monorepo/contracts/exchange/contracts/src/MixinSignatureValidator.sol
  line: 187
  has: address signerAddress = order.makerAddress;
  says: the order's signature is checked against its maker
  for:
  - evidence-1
  - what
- id: eip712
  source: '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  file: /Users/amir/github/0xproject/0x-monorepo/contracts/exchange/contracts/src/MixinSignatureValidator.sol
  lines:
  - 308
  - 314
  has: isValid = signerAddress == recovered;
  says: the EIP-712 type recovers with ecrecover and must return the maker
  for:
  - evidence-1
  - justification
  - what
- id: ethsign
  source: '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  file: /Users/amir/github/0xproject/0x-monorepo/contracts/exchange/contracts/src/MixinSignatureValidator.sol
  lines:
  - 329
  - 338
  has: \x19Ethereum Signed Message:\n32
  says: the eth_sign type recovers the prefixed hash with ecrecover and compares with the maker
  for:
  - evidence-1
  - justification
  - what
- id: presign
  source: '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  file: /Users/amir/github/0xproject/0x-monorepo/contracts/exchange/contracts/src/MixinSignatureValidator.sol
  lines:
  - 59
  - 66
  has: preSigned[hash][signerAddress] = true;
  says: preSign records an approval for the caller by a direct call
  for:
  - action
  - justification
  - what
- id: presigned-type
  source: '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  file: /Users/amir/github/0xproject/0x-monorepo/contracts/exchange/contracts/src/MixinSignatureValidator.sol
  line: 352
  has: isValid = preSigned[hash][signerAddress];
  says: the PreSigned type accepts an order the maker approved on chain
  for:
  - action
  - justification
  - what
- id: wallet-types
  source: '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  file: /Users/amir/github/0xproject/0x-monorepo/contracts/exchange/contracts/src/MixinSignatureValidator.sol
  lines:
  - 201
  - 207
  has: _validateBytesWithWallet(
  says: the EIP1271Wallet type asks the maker's own code
  for:
  - what
- id: erc20-proxy
  call: '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  fn: getAssetProxy(bytes4)(address)
  args:
  - '0xf47261b0'
  is: '0x95e6f48254609a6ee006f7d493c8e5fb97094cef'
  says: the exchange has the ERC20 asset proxy registered
  for:
  - what
- id: erc20-auth
  call: '0x95e6f48254609a6ee006f7d493c8e5fb97094cef'
  fn: authorized(address)(bool)
  args:
  - '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  is: false
  says: the ERC20 proxy does not authorize this exchange
  for:
  - evidence-2
  - justification
  - what
- id: erc721-auth
  call: '0xefc70a1b18c432bdc64b596838b4d138f6bc6cad'
  fn: authorized(address)(bool)
  args:
  - '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  is: false
  says: the ERC721 proxy registered here does not authorize this exchange
  for:
  - what
- id: erc1155-auth
  call: '0x7eefbd48fd63d441ec7435d024ec7c5131019add'
  fn: authorized(address)(bool)
  args:
  - '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  is: false
  says: the ERC1155 proxy registered here does not authorize this exchange
  for:
  - what
- id: multi-auth
  call: '0xef701d5389ae74503d633396c4d654eabedc9d78'
  fn: authorized(address)(bool)
  args:
  - '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  is: false
  says: the MultiAsset proxy registered here does not authorize this exchange
  for:
  - what
- id: bridge-auth
  call: '0x8ed95d1746bf1e4dab58d8ed4724f1ef95b20db0'
  fn: authorized(address)(bool)
  args:
  - '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  is: false
  says: the ERC20Bridge proxy registered here does not authorize this exchange
  for:
  - what
- id: erc20-attempt
  call: '0x95e6f48254609a6ee006f7d493c8e5fb97094cef'
  from: '0xb27f1db0a7e473304a5a06e54bdf035f671400c0'
  data: '0xa85e59e400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024f47261b0000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000000000000000000000000000000000000'
  reverts_with: SENDER_NOT_AUTHORIZED
  says: a token transfer the exchange asks of the ERC20 proxy reverts as not authorized
  for:
  - evidence-2
  - justification
  - what
- id: proxy-owner
  call: '0x95e6f48254609a6ee006f7d493c8e5fb97094cef'
  fn: owner()(address)
  is: '0x7d3455421bbc5ed534a83c88fd80387dc8271392'
  says: the ERC20 proxy's owner is the multisig that also owns this exchange
  for:
  - what
- id: add-auth
  selector: '0x95e6f48254609a6ee006f7d493c8e5fb97094cef'
  fn: addAuthorizedAddress(address)
  says: the ERC20 proxy has a function its owner uses to authorize an exchange
  for:
  - what
- id: ms-required
  call: '0x7d3455421bbc5ed534a83c88fd80387dc8271392'
  fn: required()(uint256)
  is: 2
  says: the owner multisig needs 2 confirmations
  for:
  - what
- id: ms-owners
  call: '0x7d3455421bbc5ed534a83c88fd80387dc8271392'
  fn: getOwners()(address[])
  is:
  - '0x257619b7155d247e43c8b6d90c8c17278ae481f0'
  - '0x5ee2a00f8f01d099451844af7f894f26a57fcbf2'
  - '0xa2d6e86ef51ddf5f73c53c5fbc1bfe5ed0fc8ee6'
  - '0x269984c978bfa5693d5915201e4dd1b7686aa6f7'
  says: the owner multisig has four owners
  for:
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
- who: r-b27f1db0, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "df9c44fda2c804c2f34072815f3559b6be04f9df5ba1c137a9781b7582fe0a3c"
related: []
---

## What happens

This 0x v3 Exchange fills orders its maker signed with ECDSA, approved by preSign, or confirmed by its wallet. A maker whose account takes real code loses ECDSA; an EIP-7702 delegation keeps working. It is dormant: no token proxy authorizes it, though their owner can add it.

## Evidence

- [The order check](https://etherscan.io/address/0xb27f1db0a7e473304a5a06e54bdf035f671400c0#code) accepts an EIP-712 or eth_sign signature only if ecrecover returns the order's maker.
- [The ERC20 token proxy](https://etherscan.io/address/0x95e6f48254609a6ee006f7d493c8e5fb97094cef#readContract) does not authorize this exchange, so it cannot move tokens for it.

## Reviewer notes

### Mechanism

fillOrder -> _assertFillableOrder (MixinExchangeCore.sol 369-382) checks the signature on every fill with order.makerAddress as signer (MixinSignatureValidator.sol 187). The last byte picks the type: EIP712 (305-314) and EthSign (326-338) compare ecrecover with the maker; Wallet calls the maker's legacy isValidWalletSignature (472-497); Validator and EIP1271Wallet call isValidSignature(bytes,bytes) (193-207, 514-609); PreSigned reads preSigned[hash][maker] (352), which preSign sets for the caller (59-66). executeTransaction skips the signature when the signer is msg.sender (MixinTransactions.sol 174-175). Guards before the recovery: order status, senderAddress and takerAddress (340-367); no pause. The exchange has 0x's asset proxies registered (getAssetProxy), but none of the ERC20, ERC721, ERC1155, MultiAsset or ERC20Bridge proxies lists it as authorized at the block, and a transferFrom from this address to the ERC20 proxy reverts SENDER_NOT_AUTHORIZED; so fills move no tokens today. The proxies' owner, the 2-of-4 multisig 0x7d34...1392 (also this exchange's owner), can call addAuthorizedAddress and reopen the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path-closed: the token proxies refuse this exchange at the block, but their owner (a 2-of-4 multisig) has addAuthorizedAddress, so the path is dormant, not closed for good.
- Ruled out: erc1271: a maker with real code keeps the Wallet, EIP1271Wallet and Validator types (0x's older isValidSignature forms, not standard ERC-1271 bytes32), and preSign needs no code; this is why it is a notice.
- Ruled out: direct-path: preSign (59-66) and executeTransaction by the signer itself (MixinTransactions.sol 174-175) need no signature.
- Ruled out: breaks-by-itself: plain Solidity ecrecover with all gas forwarded; the dossier lists no replay.
- Ruled out: rechecked-later: the signature is checked in the same call that fills; the maker can cancel by cancelOrder without migrating.
- Ruled out: the 0x v3 Exchange at 0x61935cbd runs related code under its own card; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

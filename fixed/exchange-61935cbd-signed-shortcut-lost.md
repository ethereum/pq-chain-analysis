---
id: exchange-61935cbd-signed-shortcut-lost
format: 2
title: 0x Exchange v3 makers lose ECDSA orders once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a maker that moves its account to real code loses ECDSA orders; on-chain preSign still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61935cbdd02287b511119ddb11aeb42f1593b7ef'
  name: Exchange
  project: 0x
  label: '0x: Exchange v3'
  code: verified
  code_url: https://etherscan.io/address/0x61935cbdd02287b511119ddb11aeb42f1593b7ef#code
  copies: 1
  admin: '0x7d3455421bbc5ed534a83c88fd80387dc8271392'
value:
  usd: 357
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell makers moving to real code to approve orders with preSign, or use a wallet answering this exchange's
  older 0x checks.
evidence_level: source
checks:
- id: maker
  source: '0x61935cbdd02287b511119ddb11aeb42f1593b7ef'
  file: MixinSignatureValidator.sol
  line: 187
  has: address signerAddress = order.makerAddress;
  says: the order's signature is checked against its maker
  for:
  - evidence-1
  - what
- id: eip712
  source: '0x61935cbdd02287b511119ddb11aeb42f1593b7ef'
  file: MixinSignatureValidator.sol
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
  source: '0x61935cbdd02287b511119ddb11aeb42f1593b7ef'
  file: MixinSignatureValidator.sol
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
  source: '0x61935cbdd02287b511119ddb11aeb42f1593b7ef'
  file: MixinSignatureValidator.sol
  lines:
  - 59
  - 66
  has: preSigned[hash][signerAddress] = true;
  says: preSign records an approval for the caller by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: presigned-type
  source: '0x61935cbdd02287b511119ddb11aeb42f1593b7ef'
  file: MixinSignatureValidator.sol
  line: 352
  has: isValid = preSigned[hash][signerAddress];
  says: the PreSigned type accepts an order the maker approved on chain
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wallet-types
  source: '0x61935cbdd02287b511119ddb11aeb42f1593b7ef'
  file: MixinSignatureValidator.sol
  lines:
  - 201
  - 207
  has: _validateBytesWithWallet(
  says: the EIP1271Wallet type asks the maker's own code through isValidSignature
  for:
  - action
  - what
- id: erc20-proxy
  call: '0x61935cbdd02287b511119ddb11aeb42f1593b7ef'
  fn: getAssetProxy(bytes4)(address)
  args:
  - '0xf47261b0'
  is: '0x95e6f48254609a6ee006f7d493c8e5fb97094cef'
  says: the exchange has the ERC20 asset proxy registered
  for:
  - what
- id: authorized
  call: '0x95e6f48254609a6ee006f7d493c8e5fb97094cef'
  fn: authorized(address)(bool)
  args:
  - '0x61935cbdd02287b511119ddb11aeb42f1593b7ef'
  is: true
  says: the ERC20 asset proxy still authorizes this exchange to move tokens
  for:
  - what
- id: team
  source: '0x61935cbdd02287b511119ddb11aeb42f1593b7ef'
  file: MixinSignatureValidator.sol
  line: 3
  has: Copyright 2019 ZeroEx Intl.
  says: the verified source is 0x's (ZeroEx Intl.)
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-61935cbd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: a standard ERC-1271 isValidSignature(bytes32,bytes) returning 0x1626ba7e is rejected
    by this exchange; the card should say to use preSign, or a wallet implementing 0x v3''s legacy isValidSignature
    forms (magic 0xb0671381 or isValidSignature(bytes,bytes) returning 0x20c13b0b) (the card was edited after this
    answer)'
- who: reader-36, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x Exchange v3: a maker whose account takes real code loses ECDSA orders; preSign and the wallet
    types remain, and the ERC20 proxy still authorizes it: INFORMATIONAL under PQ-19 (was LOW). Correction after
    the refuter: the action no longer points makers at standard ERC-1271, which this exchange does not accept; it
    names preSign or a wallet answering its older 0x checks.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EIP712/EthSign compare ecrecover to order.makerAddress (MixinSignatureValidator.sol 187, 308-314, 329-338); preSign (59-66) and PreSigned type (352) stay open; ERC20 proxy authorizes exchange"
  claims: "e7501cc4b941d2f3a2792755a94e3d021f355433491cd12dc73b5b223fb36379"
related: []
---

## What happens

The 0x Exchange v3 fills an order its maker signed with ECDSA, approved with preSign, or confirmed through its wallet. A maker whose account takes real code loses the ECDSA signature; an EIP-7702 delegation keeps working, and preSign stays open. The token proxy still lets this exchange move tokens.

## Evidence

- [The order check](https://etherscan.io/address/0x61935cbdd02287b511119ddb11aeb42f1593b7ef#code) accepts an EIP-712 or eth_sign signature only if ecrecover returns the order's maker.
- [preSign](https://etherscan.io/address/0x61935cbdd02287b511119ddb11aeb42f1593b7ef#code) lets the maker approve an order hash by a direct call, with no signature.

## Reviewer notes

### Mechanism

fillOrder -> _assertFillableOrder (MixinExchangeCore.sol 369-381) calls _isValidOrderWithHashSignature with order.makerAddress as signer (MixinSignatureValidator.sol 187). The last signature byte picks the type: EIP712 (305-314) and EthSign (326-338) recover with ecrecover and compare with the maker; Wallet (341-346) calls the maker's legacy isValidSignature(bytes32,bytes); Validator and EIP1271Wallet (193-207) call ERC-1271 isValidSignature(bytes,bytes); PreSigned (349-352) reads preSigned[hash][maker], which preSign (59-66) sets for the caller. 0x transactions (executeTransaction) use the same validator for transaction.signerAddress, and skip it when the signer is msg.sender (MixinTransactions.sol 174-175), so a signer can always call the exchange directly. Under EIP-8151 only the two ECDSA types stop working for a maker or signer whose account has real code; the other types and the direct call remain. Nothing is locked: orders move tokens through the asset proxies, not balances held here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: a maker with real code can use the Wallet or EIP1271Wallet types if its code answers isValidSignature, and preSign needs no code at all; this is why it is a notice, not a lock (lines 59-66, 193-207, 341-352).
- Ruled out: path-closed: the ERC20 asset proxy registered for id 0xf47261b0 still has this exchange authorized at the block, so fills are live.
- Ruled out: breaks-by-itself: no fixed gas amount is given to ecrecover (plain Solidity ecrecover), and the dossier lists no replay that fails.
- Ruled out: rechecked-later: the signature is checked in the same call that fills the order; the maker can cancel by cancelOrder or cancelOrdersUpTo without migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

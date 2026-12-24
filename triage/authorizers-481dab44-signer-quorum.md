---
id: authorizers-481dab44-signer-quorum
format: 2
title: "0Chain bridge authorizers approve mints with ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Four forged keys release the bridge's ZCN; the owner can replace authorizers, not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x481dab4407b9880de0a68dc62e6af611c4949e42"
  name: "Authorizers"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x481dab4407b9880de0a68dc62e6af611c4949e42#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xed8f3170db6d1a71c8fa6d8d73cc2c51db95d5a4"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the bridge to an authorizers contract that checks post-quantum signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x481dab4407b9880de0a68dc62e6af611c4949e42"
  file: "contracts/Authorizers.sol"
  lines: [52, 54]
  has: "address signer = message_.toEthSignedMessageHash().recover(signatures_[i]);"
  says: "each signature is recovered with ECDSA and the signer must be a registered authorizer"
  for:
  - evidence-1
  - what
- id: "threshold-src"
  source: "0x481dab4407b9880de0a68dc62e6af611c4949e42"
  file: "contracts/Authorizers.sol"
  lines: [33, 48]
  has: "return (2 * authorizerCount - 1) / 3 + 1;"
  says: "authorize needs at least two thirds of the authorizers to sign"
  for:
  - evidence-1
- id: "add"
  source: "0x481dab4407b9880de0a68dc62e6af611c4949e42"
  file: "contracts/Authorizers.sol"
  lines: [97, 114]
  has: "function addAuthorizers(address authorizer_) external onlyOwner {"
  says: "the owner adds an authorizer"
  for:
  - evidence-2
- id: "remove"
  source: "0x481dab4407b9880de0a68dc62e6af611c4949e42"
  file: "contracts/Authorizers.sol"
  lines: [121, 131]
  has: "function removeAuthorizers(address authorizer_) external onlyOwner {"
  says: "the owner removes an authorizer"
  for:
  - evidence-2
- id: "bridge-slot"
  storage: "0x7700d773022b19622095118fadf46f7b9448be9b"
  slot: "0x1"
  is: "0x000000000000000000000000481dab4407b9880de0a68dc62e6af611c4949e42"
  says: "the bridge stores this address as its authorizers contract"
  for:
  - evidence-3
  - what
- id: "bridge-calls"
  bytecode: "0x7700d773022b19622095118fadf46f7b9448be9b"
  has: "e304688f"
  says: "the bridge code holds the selector of authorize(bytes32,bytes[])"
  for:
  - evidence-3
- id: "bridge-zcn"
  call: "0xb9ef770b6a5e12e45983c5d80545258aa38f3b78"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7700d773022b19622095118fadf46f7b9448be9b"]
  is: "0"
  says: "0x7700d773 holds 0 ZerochainToken at the block"
  for:
  - evidence-3
  - what
- id: "token-name"
  call: "0xb9ef770b6a5e12e45983c5d80545258aa38f3b78"
  fn: "name()(string)"
  is: "0chain"
  says: "the bridge's token names itself 0chain"
  for:
  - evidence-3
- id: "threshold"
  call: "0x481dab4407b9880de0a68dc62e6af611c4949e42"
  fn: "minThreshold()(uint256)"
  is: 4
  says: "four signatures are required at the block"
  for:
  - what
- id: "owner"
  call: "0x481dab4407b9880de0a68dc62e6af611c4949e42"
  fn: "owner()(address)"
  is: "0xED8f3170dB6D1a71C8FA6d8D73Cc2C51DB95D5a4"
  says: "the owner is set at the block"
  for:
  - justification
  - action
- id: "count"
  call: "0x481dab4407b9880de0a68dc62e6af611c4949e42"
  fn: "authorizerCount()(uint256)"
  is: 6
  says: "six authorizers are registered at the block"
  for:
  - justification
  - action
- id: "team"
  source: "0x481dab4407b9880de0a68dc62e6af611c4949e42"
  file: "contracts/libraries/Structs.sol"
  line: 22
  has: "The txid of the burn transaction on the 0chain"
  says: "the verified source names 0chain burns as what the authorizers sign for"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- authorizers-481dab44-rotate-signer-before-migrating
---

## What happens

The 0Chain bridge asks this contract whether enough authorizers have signed a transfer with ECDSA; four of six are needed. A quantum attacker who derives four keys can release the ZCN tokens that the bridge holds.

## Evidence

- [authorize](https://etherscan.io/address/0x481dab4407b9880de0a68dc62e6af611c4949e42#code) recovers each signature with ECDSA and requires a registered authorizer, at least two thirds of them.
- [addAuthorizers and removeAuthorizers](https://etherscan.io/address/0x481dab4407b9880de0a68dc62e6af611c4949e42#code) let the owner change the authorizer set.
- The [bridge](https://etherscan.io/address/0x7700d773022b19622095118fadf46f7b9448be9b) that stores this address as its authorizers contract holds about 16.39 million ZCN tokens.

## Reviewer notes

### Mechanism

authorize (Authorizers.sol, lines 41-62) is a view: it requires at least minThreshold() signatures, (2n-1)/3+1 of n authorizers (line 35), recovers each with OpenZeppelin ECDSA over the eth-signed hash (line 52), requires the recovered address to be a registered authorizer (line 54) and refuses duplicates. Rated MEDIUM (exposure rubric, step 3): a new authorizers contract or a new bridge.

### Checks

- eth_getCode at block 26,700,000: 4,085 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xed8f3170db6d1a71c8fa6d8d73cc2c51db95d5a4
- Sourcify for 0x481dab4407b9880de0a68dc62e6af611c4949e42: verified, name Authorizers
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

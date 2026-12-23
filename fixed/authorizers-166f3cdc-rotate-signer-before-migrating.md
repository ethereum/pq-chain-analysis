---
id: authorizers-166f3cdc-rotate-signer-before-migrating
format: 2
title: 0Chain bridge authorizers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until two of three authorizers move to real code; the owner can replace their keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x166f3cdc82b09a6ce590339f83b7b6fb166f8729'
  name: Authorizers
  project: 0chain
  code: verified
  code_url: https://etherscan.io/address/0x166f3cdc82b09a6ce590339f83b7b6fb166f8729#code
  copies: 2
  family: 535c2781da0456d69ec8610b98f209c9
  upgradeable: 'no'
  admin: '0x8e25cfd9bd6c0ca67a5522cd920b3c66d39d6e97'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an authorizer with removeAuthorizers and addAuthorizers before that authorizer's account moves to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x166f3cdc82b09a6ce590339f83b7b6fb166f8729'
  file: contracts/Authorizers.sol
  lines:
  - 52
  - 54
  has: address signer = message_.toEthSignedMessageHash().recover(signatures_[i]);
  says: each signature is recovered with ECDSA and the signer must be a registered authorizer
  for:
  - evidence-1
  - justification
  - what
- id: threshold-src
  source: '0x166f3cdc82b09a6ce590339f83b7b6fb166f8729'
  file: contracts/Authorizers.sol
  lines:
  - 33
  - 48
  has: return (2 * authorizerCount - 1) / 3 + 1;
  says: authorize needs at least two thirds of the authorizers to sign
  for:
  - evidence-1
- id: count
  call: '0x166f3cdc82b09a6ce590339f83b7b6fb166f8729'
  fn: authorizerCount()(uint256)
  is: '3'
  says: three authorizers are registered at the block
  for:
  - justification
  - what
- id: threshold
  call: '0x166f3cdc82b09a6ce590339f83b7b6fb166f8729'
  fn: minThreshold()(uint256)
  is: '2'
  says: two signatures are required at the block
  for:
  - justification
  - what
- id: add
  source: '0x166f3cdc82b09a6ce590339f83b7b6fb166f8729'
  file: contracts/Authorizers.sol
  line: 97
  has: function addAuthorizers(address authorizer_) external onlyOwner {
  says: the owner adds an authorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x166f3cdc82b09a6ce590339f83b7b6fb166f8729'
  file: contracts/Authorizers.sol
  line: 121
  has: function removeAuthorizers(address authorizer_) external onlyOwner {
  says: the owner removes an authorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x166f3cdc82b09a6ce590339f83b7b6fb166f8729'
  fn: owner()(address)
  is: '0x8E25cfd9bd6c0ca67a5522cd920b3c66D39d6E97'
  says: the owner is set at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0x8e25cfd9bd6c0ca67a5522cd920b3c66d39d6e97'
  is: 32
  says: the owner account has sent 32 transactions, a live key
  for:
  - justification
- id: bridge-slot
  storage: '0x535647c874f23b53602299d7b9847380dceeebea'
  slot: '0x1'
  is: '0x000000000000000000000000166f3cdc82b09a6ce590339f83b7b6fb166f8729'
  says: the bridge stores this address as its authorizers contract
  for:
  - what
- id: bridge-calls
  bytecode: '0x535647c874f23b53602299d7b9847380dceeebea'
  has: e304688f
  says: the bridge code holds the selector of authorize(bytes32,bytes[])
  for:
  - what
- id: team
  source: '0x166f3cdc82b09a6ce590339f83b7b6fb166f8729'
  file: contracts/libraries/Structs.sol
  line: 22
  has: The txid of the burn transaction on the 0chain
  says: the verified source names 0chain burns as what the authorizers sign for
  for:
  - project
  - what
- id: token-name
  call: '0x3768001330d9969956329590166515f2d3b5e21c'
  fn: name()(string)
  is: 0Chain Token
  says: the bridge's token names itself 0Chain Token
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0Chain Authorizers: bridge messages need 2 of 3 ECDSA authorizer signatures, no ERC-1271; the live
    owner (32 transactions) can remove and add authorizers. Migration notice, PQ-17, INFORMATIONAL. The refuter
    was unsure only because the authorizers sit in an unlisted mapping; the reader judged that this does not change
    the card, which names no authorizer and holds for any of them, and its action goes to the owner. The copy 0x481dab44,
    used by the later bridge, gets its own row.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorize recovers each signer by ECDSA with no ERC-1271 path (Authorizers.sol:52-54); 3 authorizers, threshold 2 and the owner-only remove/add (97,121) settle the live, rotatable key"
  claims: "bedabdebe019ed07db8d03567045e21dc8b80370a20ce4780bbc33843a2709ca"
related: []
---

## What happens

This contract approves messages for a 0Chain token bridge when enough of its three authorizers sign with ECDSA; two signatures are needed today. An authorizer whose account moves to real code no longer counts; an EIP-7702 delegation keeps working. The owner can remove and add authorizers.

## Evidence

- [authorize](https://etherscan.io/address/0x166f3cdc82b09a6ce590339f83b7b6fb166f8729#code) recovers each signature with ECDSA and requires a registered authorizer, at least two thirds of them.
- [addAuthorizers and removeAuthorizers](https://etherscan.io/address/0x166f3cdc82b09a6ce590339f83b7b6fb166f8729#code) let the owner change the authorizer set.

## Reviewer notes

### Mechanism

authorize (Authorizers.sol, lines 41-62) is a view: it requires at least minThreshold() signatures, (2n-1)/3+1 of n authorizers (line 35), recovers each with OpenZeppelin ECDSA over the eth-signed hash (line 52), requires the recovered address to be a registered authorizer (line 54) and refuses duplicates. At block 26,438,999 authorizerCount is 3 and minThreshold is 2, so one authorizer that moves to real code still leaves a quorum and two break it. addAuthorizers and removeAuthorizers (lines 97-131) are onlyOwner; the owner 0x8e25cfd9bd6c0ca67a5522cd920b3c66d39d6e97 is an EOA with 32 transactions. The bridge 0x535647c874f23b53602299d7b9847380dceeebea, deployed by the same owner, stores this address in slot 1 and the token 0x3768001330d9969956329590166515f2d3b5e21c (0Chain Token, ZCN, 10 decimals) in slot 3; its runtime code holds the selectors of authorize and messageHash. That bridge holds 1 of that token (10,000,000,000 base units).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for authorizers with code: authorize has none (lines 41-62), it only matches recovered addresses.
- Ruled out: an unused implementation: the address is not a proxy target in the copies data, and the bridge 0x535647c8... points at it in storage slot 1.
- Ruled out: the same code also runs at 0x481dab4407b9880de0a68dc62e6af611c4949e42, which the later bridge 0x7700d773022b19622095118fadf46f7b9448be9b uses with the ZCN token 0xb9ef770b...; that copy is its own row.
- Ruled out: a break with nobody migrating: authorize forwards all gas to the recovery through OpenZeppelin ECDSA, with no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

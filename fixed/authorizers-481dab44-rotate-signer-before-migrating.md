---
id: authorizers-481dab44-rotate-signer-before-migrating
format: 2
title: Later 0Chain bridge authorizers must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Approvals stop only once fewer than seven authorizers without real code remain; the owner can replace
  keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x481dab4407b9880de0a68dc62e6af611c4949e42'
  name: Authorizers
  project: 0chain
  code: verified
  code_url: https://etherscan.io/address/0x481dab4407b9880de0a68dc62e6af611c4949e42#code
  copies: 1
  upgradeable: 'no'
  admin: '0xed8f3170db6d1a71c8fa6d8d73cc2c51db95d5a4'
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
  source: '0x481dab4407b9880de0a68dc62e6af611c4949e42'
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
  source: '0x481dab4407b9880de0a68dc62e6af611c4949e42'
  file: contracts/Authorizers.sol
  lines:
  - 33
  - 48
  has: return (2 * authorizerCount - 1) / 3 + 1;
  says: authorize needs at least two thirds of the authorizers to sign
  for:
  - evidence-1
  - justification
- id: count
  call: '0x481dab4407b9880de0a68dc62e6af611c4949e42'
  fn: authorizerCount()(uint256)
  is: '10'
  says: ten authorizers are registered at the block
  for:
  - justification
  - what
- id: threshold
  call: '0x481dab4407b9880de0a68dc62e6af611c4949e42'
  fn: minThreshold()(uint256)
  is: '7'
  says: seven signatures are required at the block
  for:
  - justification
  - what
- id: add
  source: '0x481dab4407b9880de0a68dc62e6af611c4949e42'
  file: contracts/Authorizers.sol
  lines:
  - 97
  - 114
  has: function addAuthorizers(address authorizer_) external onlyOwner {
  says: the owner adds an authorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x481dab4407b9880de0a68dc62e6af611c4949e42'
  file: contracts/Authorizers.sol
  lines:
  - 121
  - 131
  has: function removeAuthorizers(address authorizer_) external onlyOwner {
  says: the owner removes an authorizer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x481dab4407b9880de0a68dc62e6af611c4949e42'
  fn: owner()(address)
  is: '0xED8f3170dB6D1a71C8FA6d8D73Cc2C51DB95D5a4'
  says: the owner is set at the block
  for:
  - action
  - justification
  - what
- id: owner-eoa
  nonce: '0xed8f3170db6d1a71c8fa6d8d73cc2c51db95d5a4'
  is: 79
  says: the owner account has sent 79 transactions, a live key
  for:
  - justification
- id: bridge-slot
  storage: '0x7700d773022b19622095118fadf46f7b9448be9b'
  slot: '0x1'
  is: '0x000000000000000000000000481dab4407b9880de0a68dc62e6af611c4949e42'
  says: the bridge stores this address as its authorizers contract
  for:
  - evidence-3
  - what
- id: bridge-calls
  bytecode: '0x7700d773022b19622095118fadf46f7b9448be9b'
  has: e304688f
  says: the bridge code holds the selector of authorize(bytes32,bytes[])
  for:
  - evidence-3
  - what
- id: bridge-zcn
  call: '0xb9ef770b6a5e12e45983c5d80545258aa38f3b78'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7700d773022b19622095118fadf46f7b9448be9b'
  is: '163862181442402424'
  says: the bridge holds about 16.39 million ZCN (10 decimals) at the block
  for:
  - evidence-3
- id: team
  source: '0x481dab4407b9880de0a68dc62e6af611c4949e42'
  file: contracts/libraries/Structs.sol
  line: 22
  has: The txid of the burn transaction on the 0chain
  says: the verified source names 0chain burns as what the authorizers sign for
  for:
  - project
  - what
- id: token-name
  call: '0xb9ef770b6a5e12e45983c5d80545258aa38f3b78'
  fn: name()(string)
  is: 0chain
  says: the bridge's token names itself 0chain
  for:
  - evidence-3
  - project
- id: owner-nocode
  code: '0xed8f3170db6d1a71c8fa6d8d73cc2c51db95d5a4'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x481dab4407b9880de0a68dc62e6af611c4949e42'
  is: 0
  says: this address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: 0Chain Authorizers copy used by the later bridge 0x7700d773 (added from 0x166f3cdc): approvals need
    7 ECDSA signatures of its 10 authorizers, no ERC-1271; the live owner can remove and add authorizers. Migration
    notice, PQ-17, INFORMATIONAL. Corrections by the reader: after the refuter''s ''unsure'' on the unlisted authorizers,
    narrowed the justification to hold whoever they are; after verify_card rejected unbacked notes, added checks
    that the owner has no code and the address holds no ETH, and dropped the unchecked slot and decimals details.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorize (Authorizers.sol:41-62) recovers ECDSA signers against a stored set; node reads 10 authorizers, threshold 7, live owner EOA; add/removeAuthorizers onlyOwner rotate keys"
  claims: "b56f4977dd387e219f435c9263879df239c427bedfa66e45b17983097f57184a"
related: []
---

## What happens

This contract approves messages for a 0Chain token bridge when enough of its ten authorizers sign with ECDSA; seven signatures are needed today. An authorizer whose account moves to real code no longer counts; an EIP-7702 delegation keeps working. The owner can remove and add authorizers.

## Evidence

- [authorize](https://etherscan.io/address/0x481dab4407b9880de0a68dc62e6af611c4949e42#code) recovers each signature with ECDSA and requires a registered authorizer, at least two thirds of them.
- [addAuthorizers and removeAuthorizers](https://etherscan.io/address/0x481dab4407b9880de0a68dc62e6af611c4949e42#code) let the owner change the authorizer set.
- The [bridge](https://etherscan.io/address/0x7700d773022b19622095118fadf46f7b9448be9b) that stores this address as its authorizers contract holds about 16.39 million ZCN tokens.

## Reviewer notes

### Mechanism

authorize (Authorizers.sol, lines 41-62) is a view: it requires at least minThreshold() signatures, (2n-1)/3+1 of n authorizers (line 35), recovers each with OpenZeppelin ECDSA over the eth-signed hash (line 52), requires the recovered address to be a registered authorizer (line 54) and refuses duplicates. At block 26,438,999 authorizerCount is 10 and minThreshold is 7, so three authorizers that move to real code still leave a quorum and four break it. addAuthorizers and removeAuthorizers (lines 97-131) are onlyOwner; the owner 0xed8f3170db6d1a71c8fa6d8d73cc2c51db95d5a4 has no code and has sent 79 transactions. The bridge 0x7700d773022b19622095118fadf46f7b9448be9b stores this address in slot 1, and its runtime code holds the selector of authorize. The bridge holds 163,862,181,442,402,424 base units of ZCN (0xb9ef770b); this address holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for authorizers with code: authorize has none (lines 41-62), it only matches recovered addresses.
- Ruled out: an unused implementation: the address is not a proxy (no implementation slot, no delegatecall) and the bridge 0x7700d773... points at it in storage slot 1.
- Ruled out: a break with nobody migrating: authorize forwards all gas to the recovery through OpenZeppelin ECDSA, with no fixed gas amount.
- Ruled out: the same code also runs at 0x166f3cdc82b09a6ce590339f83b7b6fb166f8729 (3 authorizers, used by the earlier bridge 0x535647c8...), which has its own card.
- Ruled out: value.whose left empty: this address holds no ETH; the bridge's ZCN balance is the bridge's, not this contract's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

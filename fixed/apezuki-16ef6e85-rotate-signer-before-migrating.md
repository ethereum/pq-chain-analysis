---
id: apezuki-16ef6e85-rotate-signer-before-migrating
format: 2
title: ApeZuki reserved mints stop if its owner moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code, and it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  name: ApeZuki
  code: verified
  code_url: https://etherscan.io/address/0x16ef6e8563456283f50654a8fb16056a88eecbb5#code
  copies: 1
  admin: '0x00cec39a9d57168f3d0c435d452626934cb112ec'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Transfer ownership to a key without real code before moving the owner account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  file: contracts/ApeZuki.sol
  line: 112
  has: 'require(ecrecover(digest, v, r, s) == address(owner()), "ApeZuki: invalid signer");'
  says: the reserved-mint signature is recovered with ecrecover and must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: nft
  source: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  file: contracts/ApeZuki.sol
  line: 39
  has: ERC721SlimApe("ApeZuki", "APEZ")
  says: ApeZuki is an ERC-721 collection named ApeZuki
  for:
  - what
- id: entry
  source: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  file: contracts/ApeZuki.sol
  lines:
  - 116
  - 130
  has: uint256 amount = verifyAndExtractAmount(amountV, r, s);
  says: adoptReservedApes mints the signed amount to the caller after the signature check
  for:
  - evidence-1
  - what
- id: guard
  source: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  file: contracts/ApeZuki.sol
  line: 123
  has: 'require(totalMinted <= config.maxSupply, "ApeZuki: exceed max supply");'
  says: the reserved mint runs only while no more than maxSupply tokens are minted
  for:
  - what
- id: rotate
  source: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  lines:
  - 62
  - 65
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and with it the signing key, to another address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  fn: owner()(address)
  is: '0x00cec39a9d57168f3d0c435d452626934cb112ec'
  says: the owner, whose key signs reserved mints and who can transfer ownership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x00cec39a9d57168f3d0c435d452626934cb112ec'
  is: empty
  says: the owner is an account without code, so its signature works today
  for:
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x00cec39a9d57168f3d0c435d452626934cb112ec'
  min: 1
  says: the owner key has sent transactions
  for:
  - evidence-2
- id: config
  call: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  fn: _config()(uint16,uint16,uint16,uint16,bool)
  is:
  - 10000
  - 400
  - 310
  - 600
  - true
  says: maxSupply is 10,000, the cap the reserved mint checks
  for:
  - what
- id: minted
  storage: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000002656'
  says: '_tokenOwners length: 9,814 tokens minted, below maxSupply'
  for:
  - what
- id: no1271
  bytecode: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  has: 1626ba7e
  absent: true
  says: the runtime code never asks ERC-1271
  for:
  - evidence-1
- id: sale
  source: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  file: contracts/ApeZuki.sol
  lines:
  - 51
  - 65
  has: 'require(config.saleStarted, "ApeZuki: sale is not started");'
  says: the public mint needs saleStarted and payment, unlike the signed reserved mint
  for:
  - notes
- id: whose
  source: '0x16ef6e8563456283f50654a8fb16056a88eecbb5'
  file: ApeZuki.sol
  lines:
  - 61
  - 65
  has: require(msg.value >= PRICE * amount
  says: the minter pays the price and the token is minted to msg.sender
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-16ef6e85, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''of at most 10,000 tokens'' is wrong; the cap is checked before the signed amount is
    minted, so a reserved mint can push the total past 10,000. Say instead: ''Reserved mints stay open while no
    more than 10,000 tokens are minted; 9,814 are.'' (the card was edited after this answer)'
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ApeZuki NFT: the reserved mint accepts only a raw ECDSA signature from owner(), a key with no code
    and 45 transactions, who can hand ownership on with transferOwnership: PQ-17 INFORMATIONAL. Live at block 26438999
    with 9,814 minted. Correction from the refuter: the cap check runs before the mint, so the card now says reserved
    mints stay open while no more than 10,000 are minted, not ''of at most 10,000''. Card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adoptReservedApes requires ecrecover == owner() (ApeZuki.sol:112), no 1271; owner is a codeless key that can transferOwnership (Ownable.sol:62-65); 9,814 minted <= 10,000 cap"
  claims: "54fec367e6bf994da7d7b1bd2a0fbdf01a8e2c9f0d97b1bfc6dbc989c85bb928"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the minter pays the price and the token is minted to msg.sender, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "1011ad2767377e89d6be23f496a898fb98c5e82ce21d417b98ac808bb53efe5a"
related: []
---

## What happens

ApeZuki is an NFT collection; its reserved mint needs a signature from the owner key. Reserved mints stay open while no more than 10,000 tokens are minted; 9,814 are. If the owner account takes real code, reserved mints fail until it hands ownership to a new key; an EIP-7702 delegation still works.

## Evidence

- [adoptReservedApes](https://etherscan.io/address/0x16ef6e8563456283f50654a8fb16056a88eecbb5#code) mints only if ecrecover returns the owner's address.
- The [owner](https://etherscan.io/address/0x00cec39a9d57168f3d0c435d452626934cb112ec) can hand ownership to another key with transferOwnership.

## Reviewer notes

### Mechanism

adoptReservedApes (ApeZuki.sol 116-130) checks that no more than maxSupply tokens are minted (line 123) and that the caller has not used its reserved mint (124), then verifyAndExtractAmount (95-114) builds an EIP-712 digest of the caller and amount, wraps it as an eth-signed message and requires ecrecover to return owner() (112). The owner is Ownable's _owner, which the owner can hand to another address with transferOwnership (Ownable.sol 62-65).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the check is a raw ecrecover (line 112) and the runtime code lacks the selector 1626ba7e.
- Ruled out: a direct twin: adoptApes, the public mint, is paid and needs saleStarted (lines 51, 65), a different act from the signed reserved mint.
- Ruled out: a closed path: the minted count is within maxSupply at the block and the owner key is an account without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the mint's own payment and mint-to-caller lines (task #2225).

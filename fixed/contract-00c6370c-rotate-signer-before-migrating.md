---
id: contract-00c6370c-rotate-signer-before-migrating
format: 2
title: NFT pool's price signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Sales stop if the one approved key's account takes real code; the owner can approve another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  code: bytecode
  code_url: https://etherscan.io/address/0x00c6370c6b149cc3741929cacb91f06acdae4bc8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x638b9af914bc754a721153a3421c39b5579aded0'
value:
  usd: 30
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new price key with setSigner and remove the old one before the current key's account takes real
  code.
evidence_level: bytecode
checks:
- id: erc721-sel
  selector: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  fn: onERC721Received(address,address,uint256,bytes)
  says: the pool receives NFTs through onERC721Received
  for:
  - what
- id: nft-only
  bytecode: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  has: 336001600160a01b037f0000000000000000000000005af0d9827e0c53e4799bb226655a1de152a425a5161461033857
  says: the paying branch runs only when the caller is the Milady contract 0x5af0d9827e0c53e4799bb226655a1de152a425a5
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: lookup
  bytecode: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  has: 8285610c0f565b6001600160a01b031660009081526003602052604090205460ff16
  says: the recovered address is looked up in the approved-signer mapping at slot 3
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  has: 70496e76616c6964207369676e6174757265
  says: an unapproved signer makes the sale revert with 'Invalid signature'
  for:
  - what
- id: usdt
  bytecode: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  has: 7f000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec716
  says: the payment token is USDT, a constant in the code
  for:
  - what
- id: erc1271
  selector: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: erc1271-legacy
  bytecode: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: setsigner-sel
  selector: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  fn: setSigner(address,bool)
  says: the code has setSigner(address,bool)
  for:
  - action
- id: setsigner
  bytecode: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  has: 5b610591610a8b565b6001600160a01b0382166000818152600360209081526040918290205482
  says: setSigner first runs the owner check, then reads the signer flag at slot 3
  for:
  - action
  - evidence-2
  - justification
- id: setsigner-store
  bytecode: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  has: 6000908152600360205260409020805460ff191691151591909117905556
  says: setSigner writes the new flag into the slot-3 mapping
  for:
  - action
- id: onlyowner
  bytecode: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  has: 5b6000546001600160a01b031633146107185760
  says: the owner check compares the caller with the owner in slot 0
  for:
  - action
  - evidence-2
- id: owner
  call: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  fn: owner()(address)
  is: '0x638B9aF914BC754a721153A3421c39b5579ADeD0'
  says: the owner is 0x638b9af914bc754a721153a3421c39b5579aded0
  for:
  - action
  - justification
- id: owner-code
  code: '0x638b9af914bc754a721153a3421c39b5579aded0'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0x638b9af914bc754a721153a3421c39b5579aded0'
  is: 4
  says: the owner has sent four transactions
  for:
  - what
- id: owner-nonce-early
  nonce: '0x638b9af914bc754a721153a3421c39b5579aded0'
  is: 4
  at: 18512400
  says: all four were sent by block 18,512,400, right after deployment
  for:
  - what
- id: signer-log
  logs: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  topic: '0x27123a064ceebb585dd73aee871389ea97102c61cddd716699198884ba8076c9'
  from: 18512296
  to: 18514296
  count: 1
  says: one signer update was emitted in the owner's transactions after deployment
  for:
  - evidence-2
  - what
- id: signer-log-who
  logs: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  topic: '0x27123a064ceebb585dd73aee871389ea97102c61cddd716699198884ba8076c9'
  from: 18512296
  to: 18514296
  has: 81e1616c14676b722aa5d3c19d44c39a6461b5c8
  says: that update concerns 0x81e1616c14676b722aa5d3c19d44c39a6461b5c8
  for:
  - what
- id: signer-slot
  storage: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  slot: '0xdf25e6ad1864d7259234e49fe4f8f5ba2580f84fff8ec794a981d3137f70c557'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x81e1616c14676b722aa5d3c19d44c39a6461b5c8 is approved at the block (slot-3 mapping entry)
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x81e1616c14676b722aa5d3c19d44c39a6461b5c8'
  is: empty
  says: the approved key's account has no code
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x81e1616c14676b722aa5d3c19d44c39a6461b5c8'
  is: 0
  says: the approved key has never sent a transaction
  for:
  - evidence-2
- id: bought
  call: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  fn: totalBought()(uint256)
  is: '0'
  says: the pool has bought no NFT
  for:
  - what
- id: paid
  call: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  fn: totalPaid()(uint256)
  is: '0'
  says: the pool has paid nothing
  for:
  - what
- id: withdraw-sel
  selector: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  fn: withdrawToken(address)
  says: the code has withdrawToken(address)
  for:
  - whose
- id: withdraw
  bytecode: '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  has: 5b6107ab610a8b565b6108396107c06000546001600160a01b031690565b6040516370a08231
  says: withdrawToken runs the owner check and sends the pool's token balance to the owner
  for:
  - whose
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00c6370c6b149cc3741929cacb91f06acdae4bc8'
  is: '30000000'
  says: the pool holds 30 USDT, its float for purchases
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00c6370c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Tea NFT Pool: sales (caller Milady) pay USDT only when the price signature recovers
    a key flagged in slot 3, checked with plain OpenZeppelin 4.x ECDSA, all gas, no ERC-1271 path; the owner (plain,
    live) can approve another key with setSigner. LOW -> INFORMATIONAL PQ-17, a candidate on bytecode evidence.
    One signer ever approved (0x81e1, no code); no sale has happened; the 30 USDT is the operator''s. The refuter
    agrees; no correction to the author''s draft.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode signer lookup in slot 3, the one approved key and its lack of code, the owner-only setSigner and the owner a plain account. PQ-17 INFORMATIONAL fits; the card stays a candidate on bytecode evidence."
  claims: "5c9995190b82cbca51390b194700a61141792f712357fa9570b8e08f4733569f"
related: []
---

## What happens

This pool pays USDT for Milady NFTs sent to it with a price signed by an approved key (ECDSA). Its one approved key has no code. If that account takes real code, sales fail until the owner approves another key; an EIP-7702 delegation keeps working. No sale has happened yet.

## Evidence

- [onERC721Received](https://etherscan.io/address/0x00c6370c6b149cc3741929cacb91f06acdae4bc8#code) recovers the signer with ECDSA and pays only if that address is approved; it has no ERC-1271 path.
- [setSigner](https://etherscan.io/address/0x00c6370c6b149cc3741929cacb91f06acdae4bc8#code) is owner-only; the one approved key, 0x81e1616c14676b722aa5d3c19d44c39a6461b5c8, has no code and has sent no transaction.

## Reviewer notes

### Mechanism

Read from the disassembly (unverified code). onERC721Received (0x150b7a02) returns nothing unless the caller is the Milady contract 0x5af0...a5. It decodes price, timestamp and signature from the data, hashes an EIP-712 struct (NFT, tokenId, price, timestamp) under the domain 'Tea NFT Pool' 1.0, and recovers the signer with OpenZeppelin ECDSA.recover (reverts on a bad signature; precompile 1 called with all gas). The recovered address is looked up in mapping slot 3; false reverts 'Invalid signature'. Then timestamp + priceMaxAge (slot 5) must exceed now ('Price too old'), price must be below maxPrice (slot 4, 'Unacceptable price'), and USDT is sent by safeTransfer; totalBought and totalPaid grow. setSigner(address,bool) (0x31cb6105) is onlyOwner (slot 0 vs CALLER) and writes slot 3. withdrawToken(address) is onlyOwner and sends the full token balance to the owner. The only SignerUpdated event (deploy block 18512296 to +2000) approves 0x81e1...c8; the owner EOA's nonce is 4 both at block 18512400 and at the pinned block, so no later setSigner or ownership change happened. maxPrice is 10,000 USDT, priceMaxAge 9,999,999,999 s, the pool holds 30 USDT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code; the library is OpenZeppelin ECDSA (4.x revert strings), not SignatureChecker.
- Ruled out: a fixed gas amount to the precompile: the staticcall to address 1 forwards GAS.
- Ruled out: a closed path: the owner EOA has no code, maxPrice and priceMaxAge are set and the signer is approved, so sales can run; none has run yet (totalBought 0).
- Ruled out: a direct path without a signature: no other function pays for an NFT; the owner can only withdraw tokens and NFTs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

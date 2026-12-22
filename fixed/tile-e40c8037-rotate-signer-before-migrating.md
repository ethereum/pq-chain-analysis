---
id: tile-e40c8037-rotate-signer-before-migrating
format: 2
title: Tile sale signers must add a new key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Sales work until a signing owner moves to real code; an owner can then add a new signing key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe40c8037e239192a4116433746469f1614b3b027'
  name: Tile
  code: verified
  code_url: https://etherscan.io/address/0xe40c8037e239192a4116433746469f1614b3b027#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signing key with addOwner before moving a signing owner's account to real code.
evidence_level: source
checks:
- id: rec1
  source: '0xe40c8037e239192a4116433746469f1614b3b027'
  file: contracts/Tile.sol
  line: 157
  has: 'require(owners[ecrecover(message, v, r, s)], "Tile: signature error");'
  says: buyTile recovers the signer with ECDSA and requires it to be on the owner list
  for:
  - evidence-1
  - justification
  - what
- id: rec2
  source: '0xe40c8037e239192a4116433746469f1614b3b027'
  file: contracts/Tile.sol
  line: 179
  has: 'require(owners[ecrecover(message, v, r, s)], "Tile: signature error");'
  says: buyTiles makes the same check
  for:
  - notes
- id: pay
  source: '0xe40c8037e239192a4116433746469f1614b3b027'
  file: contracts/Tile.sol
  lines:
  - 159
  - 162
  has: mil.transferFrom(address(tx.origin), moneybox, totalPrice - (totalPrice / 2));
  says: after the check the buyer pays half to the moneybox and half is burned
  for:
  - evidence-1
  - what
- id: mint
  source: '0xe40c8037e239192a4116433746469f1614b3b027'
  file: contracts/Tile.sol
  line: 164
  has: _mint(msg.sender, tileId);
  says: the tile is minted to the buyer
  for:
  - evidence-1
  - what
- id: add
  source: '0xe40c8037e239192a4116433746469f1614b3b027'
  file: contracts/Tile.sol
  lines:
  - 53
  - 56
  has: owners[newOwner] = true;
  says: addOwner puts a new address on the owner list
  for:
  - action
  - evidence-2
  - justification
- id: addreq
  source: '0xe40c8037e239192a4116433746469f1614b3b027'
  file: contracts/Tile.sol
  line: 54
  has: 'require(owners[msg.sender], "Tile: Only owner can add owners");'
  says: only a current owner, by direct call, can add one
  for:
  - action
  - evidence-2
  - justification
- id: no1271
  selector: '0xe40c8037e239192a4116433746469f1614b3b027'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: zero
  storage: '0xe40c8037e239192a4116433746469f1614b3b027'
  slot: '0x6e0956cda88cad152e89927e53611735b61a5c762d1428573c6931b0a5efcb01'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the zero address is not an owner
  for:
  - notes
- id: supply
  call: '0xe40c8037e239192a4116433746469f1614b3b027'
  fn: totalSupply()(uint256)
  is: '1310'
  says: 1,310 tiles exist at the block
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
- who: r-e40c8037, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (owner list not established): Tile buyTile needs a signature from a
    listed owner; any owner can addOwner; the deployer is still an owner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "b96a817158375bafcf700b7824ff1260b5279f51d66d51a625866ef06322bbc5"
related: []
---

## What happens

This NFT contract sells tiles: it takes the buyer's token payment and mints only when an address on its owner list signed the sale. An owner that moves its account to real code stops counting as a signer; an EIP-7702 delegation keeps working.

## Evidence

- [buyTile](https://etherscan.io/address/0xe40c8037e239192a4116433746469f1614b3b027#code) requires the ECDSA-recovered signer to be on the owner list before it takes payment and mints.
- [addOwner](https://etherscan.io/address/0xe40c8037e239192a4116433746469f1614b3b027#code) lets any current owner add another owner, which is how a new signing key is set.

## Reviewer notes

### Mechanism

buyTile (Tile.sol, lines 149-165) and buyTiles (lines 167-189) mark the nonce used, hash the buyer, tile ids, price, nonce and contract with the eth_sign prefix, and require owners[ecrecover(...)] (lines 157 and 179). They then take the price from tx.origin in the set ERC-20 (half to the moneybox, half burned) and mint to msg.sender. The owners mapping (slot 16) is written by the constructor (deployer), addOwner and removeOwner (lines 53-62), each callable only by a current owner through msg.sender, so an owner whose account has real code can still call them directly. 1,310 tiles exist at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the runtime code has no isValidSignature selector (0x1626ba7e) and the signed functions call only ecrecover.
- Ruled out: a recovered zero address passing the check: owners[address(0)] is false at the block (slot keccak(0, 16) is zero).
- Ruled out: a direct path for the same act: mint (lines 48-51) is owner-only and takes no payment, so buyers have no other way to buy.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas.

### Questions

- Which addresses are on the owner list at block 26,438,999? The mapping is private and addOwner emits no event; the creation transaction names the first owner (the deployer). Until that is read, it is not established that a live owner can add a new key.
- Is the sale still in use? No call reached the contract in the 90 days to the block; when was buyTile last called?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

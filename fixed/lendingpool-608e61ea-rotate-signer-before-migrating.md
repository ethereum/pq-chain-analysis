---
id: lendingpool-608e61ea-rotate-signer-before-migrating
format: 2
title: NFT loan pool refuses its price oracle if that key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle key's account takes real code, and the owner can set a new oracle
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  name: LendingPool
  code: verified
  code_url: https://etherscan.io/address/0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4#code
  copies: 2
  family: e751443b419bd04484386dd363c2e22c
  upgradeable: 'no'
  admin: '0x48a434cd1fc3f363e66f7a2c28c59c6ccecbf949'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new oracle key with setOracle before the current oracle account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  file: contracts/LendingPool.sol
  lines:
  - 121
  - 136
  has: ) == oracle,
  says: checkOracle requires the address recovered by ecrecover to equal the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: nft
  source: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  file: contracts/LendingPool.sol
  lines:
  - 53
  - 60
  has: nftContract.transferFrom(msg.sender, address(this), nftId);
  says: a borrow moves the caller's NFT into the pool
  for:
  - what
- id: oracle
  call: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  fn: oracle()(address)
  is: '0x4096b3f0e89c06e98d1095da7aefdd4b38eeb1e0'
  says: the stored oracle is one address, not zero
  for:
  - what
- id: rotate
  source: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  file: contracts/LendingPool.sol
  lines:
  - 103
  - 105
  has: oracle = newValue;
  says: setOracle, owner only, writes a new oracle address
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  fn: owner()(address)
  is: '0x48a434cd1fc3f363e66f7a2c28c59c6ccecbf949'
  says: the owner
  for:
  - action
  - justification
  - what
- id: rotate-runs
  call: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  data: '0x7adbf9730000000000000000000000004096b3f0e89c06e98d1095da7aefdd4b38eeb1e0'
  from: '0x48a434cd1fc3f363e66f7a2c28c59c6ccecbf949'
  is: 0x
  says: a setOracle call from the owner does not revert
  for:
  - action
  - justification
- id: paused
  call: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  fn: newBorrowsAllowed()(bool)
  is: false
  says: new borrows are not allowed
  for:
  - what
- id: pause-setter
  source: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  file: contracts/LendingPool.sol
  lines:
  - 99
  - 101
  has: newBorrowsAllowed = newValue;
  says: the owner can set newBorrowsAllowed
  for:
  - what
- id: borrowed
  call: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  fn: totalBorrowed()(uint256)
  is: 0
  says: the total amount lent and not repaid is zero
  for:
  - what
- id: nft-held
  call: '0xca7ca7bcc765f77339be2d648ba53ce9c8a262bd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  is: 0
  says: the pool holds no NFT of the collateral contract
  for:
  - what
- id: last-update
  call: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  fn: lastUpdate()(uint256)
  is: 1666645295
  says: interest was last updated at timestamp 1666645295, 2022-10-24
  for:
  - what
- id: nft-name
  call: '0xca7ca7bcc765f77339be2d648ba53ce9c8a262bd'
  fn: name()(string)
  is: Tubby Cats
  says: the collateral NFT contract's name is Tubby Cats
  for:
  - what
- id: pay
  source: '0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4'
  file: contracts/LendingPool.sol
  lines:
  - 62
  - 77
  has: payable(msg.sender).sendValue(price * length);
  says: borrow sends the signed price in ETH for each NFT to the caller
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-608e61ea, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): LendingPool borrows need one stored oracle key; the owner can replace
    it with setOracle today; dormant. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "d132658ec2d6a1f4caa49877e97662a94b8b0374bda46eaeb1b3d24b6fe74d5c"
related: []
---

## What happens

This pool lends ETH against Tubby Cats NFTs; each borrow needs a price signed by one stored oracle key. If that key's account takes real code, borrows fail; an EIP-7702 delegation keeps working. Borrows are paused, no loan is open and interest last moved in October 2022; the owner can resume them.

## Evidence

- [checkOracle](https://etherscan.io/address/0x608e61ea277bcfd2f19dc8f6586a5f89fbb5b4a4#code) compares the recovered address with the stored oracle; the owner can replace it with setOracle.

## Reviewer notes

### Mechanism

borrow (lines 62-77) requires newBorrowsAllowed and calls checkOracle (lines 113-138), which requires ecrecover of the signed (price, deadline, NFT contract) message to equal the stored oracle, then sends price times the number of NFTs to the caller. The oracle at the block is 0x4096b3f0e89c06e98d1095da7aefdd4b38eeb1e0, one key, so the fewest keys on the signed path is one. setOracle (lines 103-105) is onlyOwner; the owner is 0x48a434cd1fc3f363e66f7a2c28c59c6ccecbf949, an account without code that has sent 49 transactions, and a call of setOracle from it succeeds at the block. newBorrowsAllowed is false at the block, totalBorrowed is 0 and the pool holds no Tubby Cats NFT; interest was last updated on 2022-10-24. The 90-day read shows no transaction to the address. repay, claw, deposit and withdraw do not check a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an oracle with code: checkOracle has none (lines 113-138).
- Ruled out: an unset key: oracle() is 0x4096b3f0e89c06e98d1095da7aefdd4b38eeb1e0, not zero.
- Ruled out: a path closed for good: the owner can set newBorrowsAllowed back to true (lines 99-101), so the signed path is dormant, not closed.
- Ruled out: a rated issue: ecrecover is called with all gas, no fixed amount; no replay is listed for this code and no transaction reached it in 90 days.
- Ruled out: a contract relying on an isValidSignature answer from here: the contract has no isValidSignature function and the dossier lists no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

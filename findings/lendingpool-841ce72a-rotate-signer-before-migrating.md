---
id: lendingpool-841ce72a-rotate-signer-before-migrating
format: 2
title: NFT lending pool stops new loans if its price oracle moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the oracle key's account moves to real code; the owner can replace the oracle first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  name: LendingPool
  code: verified
  code_url: https://etherscan.io/address/0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48a434cd1fc3f363e66f7a2c28c59c6ccecbf949'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle with setOracle, from the owner key, before the oracle's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  file: contracts/LendingPool.sol
  lines:
  - 159
  - 174
  has: ) == oracle,
  says: checkOracle requires the ECDSA-recovered address to equal the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: borrow
  source: '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  file: contracts/LendingPool.sol
  line: 82
  has: checkOracle(price, deadline, v, r, s);
  says: borrow checks the oracle signature on the price
  for:
  - evidence-1
  - what
- id: setter
  source: '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  file: contracts/LendingPool.sol
  lines:
  - 137
  - 139
  has: function setOracle(address newValue) external onlyOwner {
  says: the owner can replace the oracle
  for:
  - action
  - evidence-2
  - justification
- id: modifier
  source: '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  file: contracts/LendingPool.sol
  line: 55
  has: lastUpdate = block.timestamp;
  says: the updateInterest modifier, on borrow, repay, claw, deposit and withdraw, records the time of each such
    call
  for:
  - what
- id: oracle
  call: '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  fn: oracle()(address)
  is: '0x4096b3f0e89c06e98d1095da7aefdd4b38eeb1e0'
  says: the stored oracle at the block
  for:
  - what
- id: oracle-eoa
  code: '0x4096b3f0e89c06e98d1095da7aefdd4b38eeb1e0'
  is: empty
  says: the oracle has no code at the block, so its signatures recover today
  for:
  - what
- id: owner
  call: '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  fn: owner()(address)
  is: '0x48a434cd1fc3f363e66f7a2c28c59c6ccecbf949'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x48a434cd1fc3f363e66f7a2c28c59c6ccecbf949'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x48a434cd1fc3f363e66f7a2c28c59c6ccecbf949'
  is: 49
  says: the owner key has sent 49 transactions
  for:
  - action
- id: nft
  call: '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  fn: nftContract()(address)
  is: '0xca7ca7bcc765f77339be2d648ba53ce9c8a262bd'
  says: the NFT the pool lends against
  for:
  - what
- id: nft-name
  call: '0xca7ca7bcc765f77339be2d648ba53ce9c8a262bd'
  fn: name()(string)
  is: Tubby Cats
  says: that NFT is Tubby Cats
  for:
  - what
- id: nft-held
  call: '0xca7ca7bcc765f77339be2d648ba53ce9c8a262bd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  is: 0
  says: the pool holds no Tubby Cats
  for:
  - what
- id: supply
  call: '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  fn: totalSupply()(uint256)
  is: 0
  says: no loan tokens exist, so no loan is open
  for:
  - what
- id: borrowed
  call: '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  fn: totalBorrowed()(uint256)
  is: 0
  says: nothing is borrowed at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  is: 0
  says: the pool holds no ETH
  for:
  - what
- id: last
  call: '0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89'
  fn: lastUpdate()(uint256)
  is: 1664062763
  says: the last borrow, repay, claw, deposit or withdraw ran at 2022-09-24
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-841ce72a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tubby Cats lending pool: borrow accepts a price only when ecrecover returns the stored oracle
    (no code, never sent a transaction); no ERC-1271. Nothing breaks unless that key holder moves to code: migration
    notice, LOW to INFORMATIONAL, PQ-17. Action: the owner (live, nonce 49) replaces the oracle with setOracle.
    The pool is idle since 2022-09-24 and holds nothing, but the owner can restart lending, so it is a dormant notice.
    Refuter agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "34fdfa98a11772b1778b7d5e06e0adf9377b7ca0fc722c5ba1fbd6f9a1dcc4ee"
related: []
---

## What happens

This pool lends ETH against Tubby Cats NFTs; borrow accepts a price only when ECDSA recovers the stored oracle key. If the oracle's account moves to real code, new loans stop; an EIP-7702 delegation keeps working. It has no open loans, ETH or Tubby Cats, and has not lent since September 2022.

## Evidence

- [checkOracle](https://etherscan.io/address/0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89#code) requires the recovered address to equal the stored oracle; borrow calls it first.
- [setOracle](https://etherscan.io/address/0x841ce72a1c4a1529323f9f13b616cdfc26c0bb89#code) lets the owner replace the oracle at any time.

## Reviewer notes

### Mechanism

borrow (lines 75-92) calls checkOracle (line 82), which requires ecrecover of an eth_sign hash of price, deadline and the NFT contract to equal the stored oracle (lines 151-176). Solidity's ecrecover forwards all gas, so nothing breaks with nobody migrating; under EIP-8151 a recovered address with real code returns nothing and borrow reverts with 'not oracle'. setOracle (lines 137-139) is onlyOwner. At the block the oracle 0x4096b3f0e89c06e98d1095da7aefdd4b38eeb1e0 has no code and nonce 0 (a signing key that never sent a transaction, presumed live); the owner 0x48a434cd1fc3f363e66f7a2c28c59c6ccecbf949 is an account with no code and nonce 49. The pool has no loan tokens, totalBorrowed 0, no ETH and holds no Tubby Cats; lastUpdate, which borrow, repay, claw, deposit and withdraw all set (lines 45-57), is 1664062763 (2022-09-24). The owner can restart lending by depositing ETH, so the path is not closed for good. repay, claw, deposit and withdraw need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an oracle with code: checkOracle compares the recovered address only (lines 159-174).
- Ruled out: a fixed gas amount: the source uses Solidity's ecrecover, which forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a rated signature-rechecked issue: the oracle signature is checked once, when the borrower uses it; no party holds a signature that is checked later, and repayment needs none.
- Ruled out: funds locked: there are no open loans and no ETH at the block, and the owner's withdraw (lines 147-149) needs no signature.
- Ruled out: path closed for good: the owner is a live key that can deposit ETH and set the oracle, so lending can restart.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

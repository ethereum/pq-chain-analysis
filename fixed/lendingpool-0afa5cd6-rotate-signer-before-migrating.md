---
id: lendingpool-0afa5cd6-rotate-signer-before-migrating
format: 2
title: Loan pool oracle key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Borrowing stops if the oracle key's account takes real code; the owner Safe can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0afa5cd68d624aca5f8e588ea6295d89c2d14c14'
  name: LendingPool
  code: verified
  code_url: https://etherscan.io/address/0xbb9bb8b1e392575feaf650cf6dc562f44973ed60#code
  proxy_of: '0xbb9bb8b1e392575feaf650cf6dc562f44973ed60'
  copies: 130
  family: f8a41c6885804304896e285e58faee42
  upgradeable: 'no'
  admin: '0xda6967678522c04d2d0c362808220d69dbe2ca31'
value:
  usd: 7250
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the pool's owner Safe replace the oracle key with setOracle before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xbb9bb8b1e392575feaf650cf6dc562f44973ed60'
  file: contracts/LendingPool.sol
  line: 236
  has: ecrecover(
  says: checkOracle recovers the signer of the signed price with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbb9bb8b1e392575feaf650cf6dc562f44973ed60'
  file: contracts/LendingPool.sol
  line: 249
  has: ) == oracle,
  says: the recovered address must equal the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: borrow
  source: '0xbb9bb8b1e392575feaf650cf6dc562f44973ed60'
  file: contracts/LendingPool.sol
  line: 118
  has: checkOracle(price, deadline, v, r, s);
  says: borrow starts by checking the oracle's signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbb9bb8b1e392575feaf650cf6dc562f44973ed60'
  file: contracts/LendingPool.sol
  lines:
  - 212
  - 215
  has: function setOracle(address newValue) external onlyOwner {
  says: the owner replaces the stored oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0xbb9bb8b1e392575feaf650cf6dc562f44973ed60'
  file: contracts/LendingPool.sol
  line: 223
  has: function withdraw(uint amount) external onlyOwner {
  says: the owner can withdraw the pool's ETH
  for:
  - whose
- id: oracle
  call: '0x0afa5cd68d624aca5f8e588ea6295d89c2d14c14'
  fn: oracle()(address)
  is: '0x4096b3f0e89c06e98d1095da7aefdd4b38eeb1e0'
  says: the stored oracle is 0x4096b3f0e89c06e98d1095da7aefdd4b38eeb1e0
  for:
  - what
- id: oraclecode
  code: '0x4096b3f0e89c06e98d1095da7aefdd4b38eeb1e0'
  is: empty
  says: 'the oracle''s account has no code: a plain key controls it'
  for:
  - what
- id: owner
  call: '0x0afa5cd68d624aca5f8e588ea6295d89c2d14c14'
  fn: owner()(address)
  is: '0xda6967678522c04d2d0c362808220d69dbe2ca31'
  says: the owner is 0xda6967678522c04d2d0c362808220d69dbe2ca31
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: threshold
  call: '0xda6967678522c04d2d0c362808220d69dbe2ca31'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs 3 signatures
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0afa5cd68d624aca5f8e588ea6295d89c2d14c14'
  is: '4017329421540830832'
  says: the pool holds about 4.02 ETH
  for:
  - what
  - whose
- id: tx
  tx: '0x9e87a15fb56279cdb1b5a63c095035925f7ac74fef2e0ebdb0b6821e8dfc1e4e'
  to: '0x0afa5cd68d624aca5f8e588ea6295d89c2d14c14'
  ok: true
  says: a borrow call to this pool in 2023 succeeded, so it passed the oracle check
  for:
  - evidence-3
- id: total-borrowed
  call: '0x0afa5cd68d624aca5f8e588ea6295d89c2d14c14'
  fn: totalBorrowed()(uint256)
  is: '0'
  says: no loan is outstanding, so nobody but the owner has a claim on the pool
  for:
  - what
- id: idle-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0afa5cd68d624aca5f8e588ea6295d89c2d14c14'
  is: '4017329421540830832'
  at: 20000000
  says: the pool held the same ETH at block 20,000,000 as at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0afa5cd6, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what happens: the pool has been idle since 2023 (balance unchanged since block 20,000,000, totalBorrowed
    0) and the card does not say so; add the dormancy sentence with the idle check, as the rules require for a dormant
    contract a live owner could restart (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT loan pool (verified LendingPool clone): borrow starts with an oracle check that recovers one
    stored oracle key; no ERC-1271; the owner Safe can replace it. The refuter objected that the card did not state
    the idleness: I added a What-happens sentence with its checks (totalBorrowed is 0; the balance is the same at
    block 20,000,000) and removed an owner count no check read. INFORMATIONAL PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: borrow calls checkOracle (LendingPool.sol:118) which uses ecrecover == oracle (236,249); setOracle is onlyOwner of a 3-threshold Safe; all checks ok."
  claims: "9309eae11418e95696262c3cbf4271753cd6db46fcdb03dd28e15ef7db1d669c"
related: []
---

## What happens

This NFT loan pool pays ETH loans against a price quote signed by one stored oracle key. If the oracle's account takes real code, borrowing fails; an EIP-7702 delegation keeps working. The owner Safe can replace the key. No loan is outstanding, and the pool held the same ETH at block 20,000,000.

## Evidence

- [checkOracle](https://etherscan.io/address/0xbb9bb8b1e392575feaf650cf6dc562f44973ed60#code) recovers the signer with ecrecover and requires it to equal the stored oracle; borrow calls it.
- [setOracle](https://etherscan.io/address/0xbb9bb8b1e392575feaf650cf6dc562f44973ed60#code) lets the owner replace the oracle; the owner is a Safe that needs 3 signatures.
- [A 2023 borrow](https://etherscan.io/tx/0x9e87a15fb56279cdb1b5a63c095035925f7ac74fef2e0ebdb0b6821e8dfc1e4e) passed this check.

## Reviewer notes

### Mechanism

The address is a 45-byte clone of the LendingPool implementation. borrow (LendingPool.sol line 118) calls checkOracle, which recovers the signer of a signed price with ecrecover (line 236) and requires it to equal the stored oracle (line 249); there is no ERC-1271 path. The oracle is an account with no code that has never sent a transaction. If that account takes real code, ecrecover returns nothing under EIP-8151 and borrow reverts with 'not oracle'. setOracle (lines 212-215) lets the owner, a Safe 1.3.0 with threshold 3, install a new oracle. repay does not call checkOracle, so repayments and the owner's withdraw are unaffected. The pool holds about 4.0 ETH and its price cap is still set (it was not shut down). State: idle since 2023 (the balance is unchanged since block 20,000,000, totalBorrowed is 0). The Safe's owner count has no check; the threshold of 3 is checked.

### Checks

- Header facts: this address alone, at block 26,438,999; 130 addresses run this code.
- Ruled out: an ERC-1271 path: checkOracle compares ecrecover's result to oracle directly (lines 236-249), so a signer with code is never asked.
- Ruled out: a direct path for the same act: borrow needs a valid oracle signature for every call (line 118); the owner's setOracle replaces the key but is not a borrowing shortcut.
- Ruled out: setter closed: setOracle is onlyOwner and the owner is a Safe with threshold 3 at the block.
- Ruled out: other copies: 130 clones run this code; each has its own oracle and owner, and this card covers only this address.
- Ruled out: a rated issue: no gas amount is fixed in the code; the one recovery here has no fixed gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

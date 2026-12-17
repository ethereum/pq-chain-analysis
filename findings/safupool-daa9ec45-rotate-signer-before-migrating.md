---
id: safupool-daa9ec45-rotate-signer-before-migrating
format: 2
title: Staking pool refuses new stakes if its oracle key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle account moves to real code; the owner can set a new oracle key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae'
  name: SAFUPool
  code: verified
  code_url: https://etherscan.io/address/0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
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
  source: '0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae'
  file: contracts/SAFUPool.sol
  line: 191
  has: require(ECDSA.recover(ethHash, sig) == oracle,  "invalid oracle sig");
  says: stakeETH requires the ECDSA-recovered signer of the approval to equal the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: guard
  source: '0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae'
  file: contracts/SAFUPool.sol
  line: 170
  has: ) external payable nonReentrant whenNotPaused {
  says: stakeETH runs only while the pool is not paused
  for:
  - evidence-2
  - what
- id: setoracle
  source: '0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae'
  file: contracts/SAFUPool.sol
  lines:
  - 576
  - 580
  has: function setOracle(address newOracle) external onlyOwner {
  says: the owner replaces the oracle key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpause
  source: '0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae'
  file: contracts/SAFUPool.sol
  line: 600
  has: function unpause() external onlyOwner { _unpause(); }
  says: the owner can lift the pause
  for:
  - evidence-2
  - what
- id: oracle
  call: '0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae'
  fn: oracle()(address)
  is: '0xB01e61e21D092112dabd9DaCaA1cC8169a63371a'
  says: the oracle key is set at the block
  for:
  - action
  - evidence-1
  - what
- id: oracle-eoa
  code: '0xb01e61e21d092112dabd9dacaa1cc8169a63371a'
  is: empty
  says: the oracle is an account without code today
  for:
  - what
- id: paused
  call: '0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae'
  fn: paused()(bool)
  is: 'true'
  says: the pool is paused at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae'
  fn: owner()(address)
  is: '0x1B91087CcD57Aa0116201419971aF5A01C04eF35'
  says: the owner that can set the oracle and unpause
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  is: empty
  says: the owner is an account without code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  min: 38
  says: 'the owner has sent transactions: a live key'
  for:
  - justification
  - what
- id: ecdsa-pure
  source: '0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 124
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) {
  says: the recovery is pure and asks no ERC-1271 contract
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae'
  is: '0'
  says: the pool holds no ETH at the block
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
- who: r-daa9ec45, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: SAFUPool stakeETH needs the stored oracle''s ECDSA approval; the live owner can
    setOracle and unpause; paused (dormant). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "31952bbb80fa7f51fe6b534417bedab26c4229369729a4e00f86260ad6463a26"
related: []
---

## What happens

This pool accepts an ETH stake only with an approval its oracle key signs, checked with ECDSA. It is paused at this block, so staking is shut until the owner unpauses. If the oracle account moves to real code, new stakes fail until the owner sets a new oracle; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xdaa9ec45a4da6f7313fd13bc6a460bd619d650ae#code) requires the recovered signer of each stake approval to equal the stored oracle.
- The [owner](https://etherscan.io/address/0x1b91087ccd57aa0116201419971af5a01c04ef35) can replace the oracle with setOracle and lift the pause that shuts staking today.

## Reviewer notes

### Mechanism

stakeETH (SAFUPool.sol, lines 164-217) runs under nonReentrant and whenNotPaused, checks the deadline, a revocation list, the tier, one stake per sender, the exact 0.015 ETH amount, the 50-staker limit and the pool cap, then hashes the approval with EIP-191 and requires ECDSA.recover(ethHash, sig) == oracle (line 191). OpenZeppelin 5.6 ECDSA.recover is pure: no ERC-1271 call for a signer with code. setOracle (lines 576-580, onlyOwner) replaces the oracle. At block 26,438,999 the pool is paused (paused() true); the owner, an account without code that has sent 38 transactions, can unpause it (line 600). totalStakers is 1 of 50, totalStaked 0.015 ETH against a cap of 0.75 ETH, so once unpaused the signed path is open. The contract holds 0 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an oracle with code: ECDSA.recover in OpenZeppelin 5.6 is a pure function (ECDSA.sol line 124), so it makes no external call.
- Ruled out: a direct path: no function lets the oracle approve a stake without a signature; submitClaim takes the oracle as msg.sender, but only to register a claim, not to admit a stake.
- Ruled out: the coSigner: approveOverride and the owner compare msg.sender, not a recovered signature, so a coSigner or owner with code is unaffected.
- Ruled out: closed for good: the pause is lifted by unpause (onlyOwner), and the owner is a live account without code (nonce 38).
- Ruled out: the oracle key is set and is an account without code at the block (nonce 1).
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

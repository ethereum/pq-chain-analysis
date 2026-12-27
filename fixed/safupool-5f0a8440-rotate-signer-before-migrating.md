---
id: safupool-5f0a8440-rotate-signer-before-migrating
format: 2
title: Staking pool refuses new stakes if its oracle key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the oracle's account moves to real code; the owner can replace the oracle key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f0a84405d485396eaa1cf53f9c21821147b9fc2'
  name: SAFUPool
  code: verified
  code_url: https://etherscan.io/address/0x5f0a84405d485396eaa1cf53f9c21821147b9fc2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle key with setOracle before the oracle's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5f0a84405d485396eaa1cf53f9c21821147b9fc2'
  file: contracts/SAFUPool.sol
  line: 188
  has: ECDSA.recover(ethHash, sig) == oracle
  says: the stake approval is recovered with ECDSA and must equal the stored oracle
  for:
  - evidence-1
  - justification
  - what
- id: stake
  source: '0x5f0a84405d485396eaa1cf53f9c21821147b9fc2'
  file: contracts/SAFUPool.sol
  lines:
  - 164
  - 175
  has: msg.value == MIN_STAKE
  says: stakeETH takes the staker's own ETH stake
  for:
  - evidence-1
  - what
  - whose
- id: setoracle
  source: '0x5f0a84405d485396eaa1cf53f9c21821147b9fc2'
  file: contracts/SAFUPool.sol
  lines:
  - 555
  - 559
  has: function setOracle(address newOracle) external onlyOwner
  says: the owner replaces the oracle key on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5f0a84405d485396eaa1cf53f9c21821147b9fc2'
  fn: owner()(address)
  is: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  says: the owner that can replace the oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: oracle
  call: '0x5f0a84405d485396eaa1cf53f9c21821147b9fc2'
  fn: oracle()(address)
  is: '0xb01e61e21d092112dabd9dacaa1cc8169a63371a'
  says: the stored oracle key
  for:
  - notes
- id: oraclecode
  code: '0xb01e61e21d092112dabd9dacaa1cc8169a63371a'
  is: empty
  says: the oracle has no code at the block
  for:
  - notes
- id: paused
  call: '0x5f0a84405d485396eaa1cf53f9c21821147b9fc2'
  fn: paused()(bool)
  is: true
  says: the pool is paused at the block
  for:
  - what
- id: unpause
  source: '0x5f0a84405d485396eaa1cf53f9c21821147b9fc2'
  file: contracts/SAFUPool.sol
  line: 578
  has: function unpause() external onlyOwner
  says: the owner can lift the pause
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5f0a84405d485396eaa1cf53f9c21821147b9fc2'
  is: 0
  says: the pool holds no ETH
  for:
  - what
- id: staked
  call: '0x5f0a84405d485396eaa1cf53f9c21821147b9fc2'
  fn: totalStaked()(uint256)
  is: 15000000000000000
  says: the pool records 0.015 ETH staked
  for:
  - notes
- id: cosigner
  source: '0x5f0a84405d485396eaa1cf53f9c21821147b9fc2'
  file: contracts/SAFUPool.sol
  line: 452
  has: msg.sender == owner() || msg.sender == coSigner
  says: the override checks the caller, not a signature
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
- who: r-5f0a8440, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SAFUPool: a stake needs the signature of one stored oracle key; the live owner can replace it. Paused,
    and the owner can unpause. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stakeETH needs the stored oracle's ECDSA approval; the live owner replaces it with setOracle; paused and empty at the block, as the card says."
  claims: "0e71def56382799a7ef6d5753e72900419497557528bc90e6cae134303e0df54"
related: []
---

## What happens

This staking pool accepts a stake only with an ECDSA approval signed by its stored oracle key. If the oracle's account moves to real code, new stakes are refused until the owner sets a new key; an EIP-7702 delegation keeps working. The pool is paused and holds no ETH.

## Evidence

- [stakeETH](https://etherscan.io/address/0x5f0a84405d485396eaa1cf53f9c21821147b9fc2#code) recovers the approval with ECDSA and requires it to match the stored oracle.
- [setOracle](https://etherscan.io/address/0x5f0a84405d485396eaa1cf53f9c21821147b9fc2#code) lets the owner, an account without code, replace the oracle key.

## Reviewer notes

### Mechanism

stakeETH (lines 164-212, whenNotPaused) builds an EIP-191 hash of the staker, tier, deadline and reason hash and requires ECDSA.recover of the approval to equal the stored oracle (line 188). OpenZeppelin's ECDSA has no ERC-1271 branch. setOracle (lines 555-559, onlyOwner) replaces the oracle on a direct call. At the block the oracle is an account without code (nonce 1), the owner is an account without code, the pool is paused (unpause is onlyOwner, line 578), it holds no ETH while totalStaked records 0.015 ETH for one staker. No other function checks a signature: approveOverride compares msg.sender with the owner or coSigner (line 452).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path to stake: stakeETH is the only way to stake and checks ECDSA only (line 188).
- Ruled out: a path closed for good: the pause can be lifted by the live owner (unpause, line 578; owner has no code).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA.recover, which calls ecrecover with all gas; nothing fails with nobody migrating.
- Ruled out: the coSigner: approveOverride checks msg.sender, not a signature (line 452), so it is not affected.
- Ruled out: unfixed: the oracle key is replaced by the owner on a direct call behind onlyOwner, so the amended text covers it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.

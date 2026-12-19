---
id: safupool-81615ea1-rotate-signer-before-migrating
format: 2
title: SAFUPool staking stops if its oracle account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the oracle account takes real code, and the owner can replace the oracle first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  name: SAFUPool
  code: verified
  code_url: https://etherscan.io/address/0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the oracle key with setOracle before the oracle account takes real code.
evidence_level: source
checks:
- id: minstake
  source: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  file: contracts/SAFUPool.sol
  line: 41
  has: uint256 public constant MIN_STAKE       = 0.015 ether;
  says: the stake amount is fixed at 0.015 ETH
  for:
  - what
- id: oraclefield
  source: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  file: contracts/SAFUPool.sol
  line: 54
  has: address public oracle;
  says: the oracle signer is stored in the contract
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  file: contracts/SAFUPool.sol
  line: 190
  has: require(ECDSA.recover(ethHash, sig) == oracle, "invalid oracle sig");
  says: stakeETH recovers the approval with ECDSA and requires the stored oracle to have signed it
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recovery calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: setoracle
  source: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  file: contracts/SAFUPool.sol
  lines:
  - 558
  - 561
  has: function setOracle(address newOracle) external onlyOwner { require(newOracle != address(0), "zero oracle");
    oracle = newOracle;
  says: only the owner can replace the stored oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpause
  source: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  file: contracts/SAFUPool.sol
  line: 582
  has: function unpause() external onlyOwner { _unpause(); }
  says: only the owner can unpause the pool
  for:
  - what
- id: cosignercheck
  source: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  file: contracts/SAFUPool.sol
  line: 454
  has: require(msg.sender == owner() || msg.sender == coSigner, "not authorized");
  says: the coSigner is checked as msg.sender in approveOverride, not as a recovered signature
  for:
  - notes
- id: owner
  call: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  fn: owner()(address)
  is: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  says: the owner that can call setOracle and unpause
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  min: 1
  says: the owner account has sent transactions, so the owner key is live
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oracle
  call: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  fn: oracle()(address)
  is: '0xb01e61e21d092112dabd9dacaa1cc8169a63371a'
  says: the stored oracle key is 0xb01e61e21d092112dabd9dacaa1cc8169a63371a
  for:
  - notes
- id: oraclecode
  code: '0xb01e61e21d092112dabd9dacaa1cc8169a63371a'
  is: empty
  says: the oracle account has no code at the block
  for:
  - action
  - justification
  - what
- id: cosigner
  call: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  fn: coSigner()(address)
  is: '0x5b6bf225e6b1495240e04eff93a1d261c8bbbaf8'
  says: the coSigner is 0x5b6bf225e6b1495240e04eff93a1d261c8bbbaf8
  for:
  - notes
- id: cosignercode
  code: '0x5b6bf225e6b1495240e04eff93a1d261c8bbbaf8'
  is: delegation
  target: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  says: the coSigner account holds an EIP-7702 delegation
  for:
  - notes
- id: paused
  call: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  fn: paused()(bool)
  is: true
  says: the pool is paused at the block
  for:
  - evidence-3
  - what
- id: stakers
  call: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  fn: totalStakers()(uint256)
  is: 1
  says: the pool records one staker
  for:
  - evidence-3
- id: totalstaked
  call: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  fn: totalStaked()(uint256)
  is: '15000000000000000'
  says: the pool records 0.015 ETH staked
  for:
  - evidence-3
- id: everstaked
  call: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  fn: totalEverStaked()(uint256)
  is: 1
  says: stakeETH has succeeded once at this address
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  is: 0
  says: the pool holds no ETH at the block
  for:
  - evidence-3
  - what
- id: no1271
  bytecode: '0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b'
  has: 1626ba7e
  absent: true
  says: the pool's code has no ERC-1271 entry point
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
- who: r-81615ea1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SAFUPool 0x81615ea1: stakes are signed by a stored oracle key checked with ECDSA (no ERC-1271 path);
    setOracle is onlyOwner and the owner 0x1b91087c... is a live EOA (nonce 38). INFORMATIONAL PQ-17 migration notice:
    the oracle 0xb01e61e2... has no code at the block; the pool is paused and holds no ETH (one staker, 0.015 ETH
    staked recorded), and the owner can unpause it. The coSigner is checked only by msg.sender, not ecrecover. Refuter
    agreed with no objection; no corrections.'
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stakeETH recovers ECDSA directly against the stored oracle with no ERC-1271 path; setOracle is onlyOwner on a live EOA owner and the pool is paused at the block."
  claims: "49372fe5dc155644a218bf7961a8c4f24ce0aaa1bf379a5378f1f26d002214f6"
related: []
---

## What happens

SAFUPool accepts 0.015 ETH stakes signed with ECDSA by its stored oracle. It is paused at this snapshot and holds no ETH; the owner can unpause it. If the oracle account takes real code, its signature stops recovering and staking halts until the owner replaces it; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b#code) recovers each stake approval with ECDSA and requires the stored oracle.
- `setOracle`, restricted to the owner, replaces the stored oracle; the [owner](https://etherscan.io/address/0x1B91087CcD57Aa0116201419971aF5A01C04eF35) is a live account.
- The [pool](https://etherscan.io/address/0x81615ea14f7be5ac97f64aedb8ebe01928a82f7b) is paused, records one staker and 0.015 ETH staked, and holds no ETH at the snapshot.

## Reviewer notes

### Mechanism

stakeETH (SAFUPool.sol lines 164-190) builds keccak256("SAFU_STAKE_APPROVAL", address(this), block.chainid, msg.sender, tier, deadline, reasonHash), wraps it with toEthSignedMessageHash, and requires ECDSA.recover(ethHash, sig) == oracle (line 190). oracle is stored state (line 54), set in the constructor (line 148) and replaced only by setOracle (lines 558-561, onlyOwner). The OpenZeppelin ECDSA library calls the ecrecover precompile (ECDSA.sol line 190); no ERC-1271 call exists. Under EIP-8151, once the oracle account holds real code, ecrecover returns empty, tryRecover returns InvalidSignature and recover reverts, so stakeETH reverts for every staker until the owner calls setOracle. At block 26,438,999 the oracle 0xb01e61e21d092112dabd9dacaa1cc8169a63371a is an EOA with no code and nonce 1, the owner 0x1b91087ccd57aa0116201419971af5a01c04ef35 has no code and nonce 38, the pool is paused, holds no ETH, and records one staker and 0.015 ETH staked (totalStakers 1, totalStaked 15000000000000000). coSigner 0x5b6bf225e6b1495240e04eff93a1d261c8bbbaf8 has an EIP-7702 delegation and is checked only as msg.sender in approveOverride (line 454), not recovered from a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: SAFUPool.sol has no isValidSignature call and the code has no 0x1626ba7e selector; ECDSA.recover at line 190 is the only signer check.
- Ruled out: fixed gas: ECDSA.recover calls the ecrecover precompile from Solidity with all gas forwarded; no call gives it a fixed amount, so nothing fails at activation with nobody migrating.
- Ruled out: path closed: the pool is paused (paused() = true), but unpause() is onlyOwner (line 582) and the owner is an EOA with nonce 38, so the owner can reopen it; the card states the dormancy.
- Ruled out: unused implementation: this address is not a proxy and runs its own code; stakeETH succeeded once (totalEverStaked() = 1), so the address was used.
- Ruled out: coSigner: 0x5b6bf225e6b1495240e04eff93a1d261c8bbbaf8 has an EIP-7702 delegation and is compared with msg.sender in approveOverride (line 454), not recovered from a signature, so EIP-8151 does not touch that path.
- Ruled out: signature-rechecked: the oracle's signature is submitted in the same stakeETH call that checks it, not checked later after another party relied on it, so this is a rotation notice.
- Ruled out: direct path: withdraw() needs no oracle signature, so the staker's exit does not depend on the oracle key.
- Ruled out: the one recorded stake (0.015 ETH, lock expired) is not held by the pool at the block: its ETH balance is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

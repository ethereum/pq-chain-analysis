---
id: logofclaimedmevblocks-ca726096-signature-rechecked
format: 2
title: 'MEV block log: a producer taking real code voids its pool''s payment'
status: confirmed
severity: CRITICAL
justification: 'No update path: a pool operator relying on a producer''s signed work order goes unpaid if the producer
  takes real code.'
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca726096f4077d65620c115e27538e040edb61a2'
  name: LogOfClaimedMEVBlocks
  code: verified
  code_url: https://etherscan.io/address/0xca726096f4077d65620c115e27538e040edb61a2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb66bc587ef942d2f609ce26e0a1c076fa42a7642'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-loss
action: Deploy a new contract that asks producers with real code through ERC-1271, and tell mining pools to move
  to it.
evidence_level: source
checks:
- id: deposit
  source: '0xca726096f4077d65620c115e27538e040edb61a2'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 98
  - 105
  has: require(depositDuration >= 24 * 60 * 60 && depositDuration < 365 * 24 * 60 * 60); timestampOfPossibleExit[msg.sender]
    = block.timestamp + depositDuration; if (msg.value > 0) { depositedEther[msg.sender] += msg.value; }
  says: a deposit credits the sender's ETH and sets its exit time at least one day ahead
  for:
  - evidence-3
  - what
- id: withdraw
  source: '0xca726096f4077d65620c115e27538e040edb61a2'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 115
  - 121
  has: require(block.timestamp > timestampOfPossibleExit[msg.sender]); if (depositedEther[msg.sender] < etherAmount)
    etherAmount = depositedEther[msg.sender]; depositedEther[msg.sender] -= etherAmount; msg.sender.transfer(etherAmount);
  says: a depositor withdraws its deposit without a signature once the lock has passed
  for:
  - notes
- id: comment
  source: '0xca726096f4077d65620c115e27538e040edb61a2'
  file: LogOfClaimedMEVBlocks.sol
  line: 68
  has: pool operator that received the signed work order
  says: the contract expects the pool operator to receive the producer's signed work order
  for:
  - what
- id: operator
  source: '0xca726096f4077d65620c115e27538e040edb61a2'
  file: LogOfClaimedMEVBlocks.sol
  line: 147
  has: require(msg.sender == blockSubmissionsOperator[miningPoolAddress]);
  says: only the pool's registered operator can submit a claim for that pool
  for:
  - what
- id: hash
  source: '0xca726096f4077d65620c115e27538e040edb61a2'
  file: LogOfClaimedMEVBlocks.sol
  line: 148
  has: bytes32 hash = keccak256(abi.encodePacked(blockHeader, seedHash, target, blockNumber, blockPayment, miningPoolAddress));
  says: the signed hash names the block header, number, payment and pool
  for:
  - evidence-1
  - what
- id: ecr
  source: '0xca726096f4077d65620c115e27538e040edb61a2'
  file: LogOfClaimedMEVBlocks.sol
  line: 150
  has: if (ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),v,r,s) == mevProducerAddress)
    {
  says: the claim branch runs only when ecrecover returns the named producer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: skip
  source: '0xca726096f4077d65620c115e27538e040edb61a2'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 149
  - 158
  has: if (claimedBlockNonce[hash] == 0 && blockNonce < FLAG_BLOCK_NONCE_LIMIT) {
  says: the claim body sits inside the ecrecover branch, with no else or revert on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: pays
  source: '0xca726096f4077d65620c115e27538e040edb61a2'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 151
  - 155
  has: depositedEther[mevProducerAddress] -= blockPayment; miningPoolAddress.transfer(blockPayment);
  says: a matching claim debits the producer's deposit and pays the mining pool
  for:
  - evidence-1
  - justification
  - what
- id: whitelist
  source: '0xca726096f4077d65620c115e27538e040edb61a2'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 86
  - 89
  has: blockSubmissionsOperator[miningPoolAddress] = miningPoolAddress;
  says: only the owner can whitelist a pool, setting the pool as its own operator
  for:
  - evidence-2
  - evidence-3
  - justification
- id: setop
  source: '0xca726096f4077d65620c115e27538e040edb61a2'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 91
  - 96
  has: blockSubmissionsOperator[msg.sender] = newBlockSubmissionsOperator;
  says: a whitelisted pool can set another address as its operator
  for:
  - notes
- id: no-upgrade
  selector: '0xca726096f4077d65620c115e27538e040edb61a2'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-2
  - justification
- id: eip1967
  storage: '0xca726096f4077d65620c115e27538e040edb61a2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-2
  - justification
- id: no1271
  bytecode: '0xca726096f4077d65620c115e27538e040edb61a2'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xca726096f4077d65620c115e27538e040edb61a2'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-3
- id: owner
  call: '0xca726096f4077d65620c115e27538e040edb61a2'
  fn: owner()(address)
  is: '0xb66bc587ef942d2f609ce26e0a1c076fa42a7642'
  says: the owner at the block is 0xb66BC587EF942D2F609Ce26E0A1C076FA42A7642
  for:
  - evidence-2
  - evidence-3
- id: owner-code
  code: '0xb66bc587ef942d2f609ce26e0a1c076fa42a7642'
  is: empty
  says: the owner has no runtime code, so it is an externally owned account
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xb66bc587ef942d2f609ce26e0a1c076fa42a7642'
  min: 1
  says: the owner has sent transactions, so the key is live
  for:
  - evidence-3
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless its own account vouches; an
    EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ca726096, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-171, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: kept: LogoOfClaimedMevBlocks (verified source, no proxy or upgrade): submitClaim, sent by the pool''s
    registered operator, recovers the producer''s signature over a (block header, payment, pool) hash and compares
    it with mevProducerAddress; a match moves that producer''s deposit to the pool. The pool mines against the producer''s
    signed work order and the producer cannot take its deposit back without migrating (any lock is at least a day
    ahead), so a producer whose account takes real code makes the recovery return nothing, the claim is skipped
    and the pool goes unpaid; the contract holds no ETH at the block but its owner is a live EOA (nonce 67) that
    can whitelist a pool and a new deposit reopens the path. CRITICAL PQ-15, funds-loss. Fix: have the producer
    settle or upgrade before taking real code; the contract cannot be upgraded. Refuter agreed; confirmed (source).
    Removed a vouch sentence from What happens before filing.'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitClaim recovers the producer's off-chain work-order signature later and pays the pool only on a match; a producer with real code voids it, no upgrade or ERC-1271 path exists, and the owner can whitelist a pool so the path is live."
  claims: "1a054d96ef14f76bcb3e39ef03b3b1dc6f8818e4888fbf44a96992d97b091972"
related: []
---

## What happens

A producer deposits ETH and signs a work order; the pool operator claims payment from its deposit with submitClaim. With real code at the producer, ecrecover returns no address; the claim is skipped and the pool is unpaid.

## Evidence

- [submitClaim](https://etherscan.io/address/0xca726096f4077d65620c115e27538e040edb61a2#code) pays the pool from the producer's deposit only when ecrecover returns the producer; a mismatch skips the claim.
- [The contract](https://etherscan.io/address/0xca726096f4077d65620c115e27538e040edb61a2#code) has no upgrade path; its owner's only setting whitelists a mining pool as its own operator.
- [At the block](https://etherscan.io/address/0xca726096f4077d65620c115e27538e040edb61a2) the contract holds no ETH; its owner is a live account that can whitelist a pool, and a new deposit opens the path again.

## Reviewer notes

### Mechanism

depositAndLock (lines 98-107) credits depositedEther[msg.sender] and sets timestampOfPossibleExit at least a day ahead; withdrawEtherInternal (lines 113-123) pays a depositor after that time without a signature. submitClaim (lines 133-159) requires msg.sender == blockSubmissionsOperator[miningPoolAddress] (line 147), hashes blockHeader, seedHash, target, blockNumber, blockPayment and miningPoolAddress (line 148), and compares ecrecover of the eth-signed hash with mevProducerAddress (line 150). On a match it requires depositedEther[mevProducerAddress] >= blockPayment, debits it and pays the pool (lines 151-155); a mismatch skips the branch without error. The pool operator receives the signed work order (line 68) and mines the block before claiming payment later; the producer gains when the check fails. Under EIP-8151 ecrecover returns no address when the producer's account has real code (an EIP-7702 delegation still recovers), so the claim is skipped; the amended text lets only the producer's own account vouch, in the same transaction, which the pool operator sends. No update path: no upgrade selector, EIP-1967 slot empty; whitelistMiningPool (lines 86-89) only sets a pool as its own operator, setBlockSubmissionsOperator (lines 91-96) only lets a whitelisted pool change its operator. At the block the ETH balance is 0; the owner (0xb66BC587EF942D2F609Ce26E0A1C076FA42A7642), an EOA with nonce 67, can whitelist a pool and a deposit reopens the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: no upgradeTo selector and the EIP-1967 slot is 0; whitelistMiningPool (lines 86-89) sets only blockSubmissionsOperator[pool] = pool; setBlockSubmissionsOperator (lines 91-96) changes only a pool's own operator.
- Ruled out: The producer taking its deposit back without migrating: withdrawal needs block.timestamp > timestampOfPossibleExit (line 117), set at least a day ahead by depositAndLock (lines 101-102), so a claim in that day still pays the pool; taking real code voids it at once.
- Ruled out: A same-call signature: the producer signs off chain; the pool operator submits later in submitClaim.
- Ruled out: An ERC-1271 path: no ERC-1271 selector in the runtime code; submitClaim calls ecrecover directly (line 150).
- Ruled out: A fixed gas amount: ecrecover is called directly (line 150) and forwards all gas; only the empty recovery stops the claim.
- Ruled out: An EIP-7702 delegation: EIP-8151 still recovers a delegation indicator; only real code at the producer stops the check.
- Ruled out: checkValidityOfGetWork (lines 161-182) repeats the same recovery as a view, not a separate path.
- Ruled out: Unused implementation or copy: it is the deployed contract itself; its owner is a live EOA and depositAndLock is public, so the path reopens.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.

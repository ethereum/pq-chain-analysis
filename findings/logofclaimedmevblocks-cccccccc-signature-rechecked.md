---
id: logofclaimedmevblocks-cccccccc-signature-rechecked
format: 2
title: 'MEV block log: a producer taking real code leaves the pool unpaid'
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
  address: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  name: LogOfClaimedMEVBlocks
  code: verified
  code_url: https://etherscan.io/address/0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f#code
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
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 103
  - 111
  has: function depositAndLock(uint depositAmount, uint depositDuration) public payable { require(depositAmount
    == msg.value); // Enforcing min and max lockup durations require(depositDuration >= 24 * 60 * 60 && depositDuration
    <= 365 * 24 * 60 * 60); // You can always decrease you lockup time down to 1 day from the time of current block
    timestampOfPossibleExit[msg.sender] = block.timestamp + depositDuration; if (msg.value > 0) { depositedEther[msg.sender]
    += msg.value; }
  says: depositAndLock is public payable, credits the sender's ETH and sets its exit time at least a day ahead
  for:
  - evidence-3
  - what
- id: lock
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  line: 106
  has: require(depositDuration >= 24 * 60 * 60 && depositDuration <= 365 * 24 * 60 * 60);
  says: a deposit lock lasts between one day and 365 days
  for:
  - notes
- id: withdraw
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 122
  - 126
  has: require(block.timestamp > timestampOfPossibleExit[msg.sender]); if (depositedEther[msg.sender] < etherAmount)
    etherAmount = depositedEther[msg.sender]; depositedEther[msg.sender] -= etherAmount; payable(msg.sender).transfer(etherAmount);
  says: a depositor withdraws its deposit without a signature once the lock has passed
  for:
  - notes
- id: comment
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  line: 68
  has: pool operator that received the signed work order
  says: the contract expects the pool operator to receive the producer's signed work order
  for:
  - what
- id: operator
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  line: 151
  has: require(msg.sender == blockSubmissionsOperator[miningPoolAddress]);
  says: only the pool's registered operator can submit a claim for that pool
  for:
  - what
- id: hash
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  line: 152
  has: bytes32 hash = keccak256(abi.encodePacked(blockHeader, seedHash, target, blockNumber, blockPayment, miningPoolAddress));
  says: the signed hash covers the work order fields, not blockNonce or mixDigest
  for:
  - evidence-1
  - what
- id: ecr
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  line: 154
  has: if (ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)),v,r,s) == mevProducerAddress)
    {
  says: the claim branch runs only when ecrecover returns the named producer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: skip
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 153
  - 162
  has: if (claimedBlockNonce[hash] == 0 && blockNonce < FLAG_BLOCK_NONCE_LIMIT) {
  says: the claim body sits inside the ecrecover branch, with no else or revert on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: pays
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 155
  - 159
  has: require(depositedEther[mevProducerAddress] >= blockPayment); claimedBlockNonce[hash] = FLAG_BLOCK_NONCE_LIMIT
    + blockNonce; depositedEther[mevProducerAddress] -= blockPayment; miningPoolAddress.transfer(blockPayment);
    emit BlockClaimed(blockHeader, seedHash, target, blockNumber, blockPayment, miningPoolAddress, mevProducerAddress,
    blockNonce, mixDigest);
  says: a matching claim debits the producer's deposit and pays the mining pool
  for:
  - evidence-1
  - justification
  - what
- id: view
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 175
  - 178
  has: ) public view returns (bool isWorkSignatureCorrect, uint remainingDuration) { bytes32 hash = keccak256(abi.encodePacked(blockHeader,
    seedHash, target, blockNumber, blockPayment, miningPoolAddress)); if (claimedBlockNonce[hash] == 0) { if (ecrecover(keccak256(abi.encodePacked("\x19Ethereum
    Signed Message:\n32", hash)),v,r,s) == mevProducerAddress) {
  says: checkValidityOfGetWork is a view that recovers the producer over the same work-order hash
  for:
  - notes
- id: whitelist
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 86
  - 92
  has: blockSubmissionsOperator[miningPoolAddress] = miningPoolAddress;
  says: only the owner can whitelist a pool, setting the pool as its own operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setop
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 94
  - 101
  has: blockSubmissionsOperator[msg.sender] = newBlockSubmissionsOperator;
  says: a whitelisted pool can set another address as its operator
  for:
  - evidence-2
  - justification
- id: ownable
  source: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 51
  - 64
  has: function renounceOwnership() public virtual onlyOwner {
  says: the other owner functions only transfer or renounce ownership
  for:
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade2
  selector: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - evidence-2
  - justification
- id: eip1967
  storage: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-2
  - justification
- id: no1271
  bytecode: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  fn: owner()(address)
  is: '0xb66bc587ef942d2f609ce26e0a1c076fa42a7642'
  says: the owner at the block is 0xb66BC587EF942D2F609Ce26E0A1C076FA42A7642
  for:
  - evidence-3
- id: owner-code
  code: '0xb66bc587ef942d2f609ce26e0a1c076fa42a7642'
  is: empty
  says: the owner has no runtime code, so it is an externally owned account
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xb66bc587ef942d2f609ce26e0a1c076fa42a7642'
  is: 67
  says: the owner has sent 67 transactions, so the key is live
  for:
  - evidence-3
- id: pool
  call: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  fn: blockSubmissionsOperator(address)(address)
  args:
  - '0xaaaaaaaa8583de65cc752fe3fad5098643244d22'
  is: '0xFbBb162F7819Df210915f6629703c0DD04b22e5B'
  says: the mining pool 0xaaaaaaaa8583de65cc752fe3fad5098643244d22 is registered with operator 0xFbBb162F7819Df210915f6629703c0DD04b22e5B
  for:
  - evidence-3
- id: code
  code: '0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f'
  is: contract
  bytes: 3878
  says: the address runs 3,878 bytes of contract code, not a delegation
  for:
  - notes
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code unless its own account vouches; an
    EIP-7702 delegation still recovers
  for:
  - action
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cccccccc, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-171, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: kept: LogOfClaimedMEVBlocks (verified source, no proxy or upgrade): submitClaim, sent by the pool''s
    registered operator, recovers the producer''s signature over a work order and pays the pool from the producer''s
    locked deposit; a mismatch skips the claim. The producer cannot withdraw during the lock (depositAndLock sets
    it at least a day ahead, and a claim that day still pays), so a producer whose account takes real code makes
    the recovery return nothing and the pool goes unpaid; no upgrade path, no ERC-1271. At the block the contract
    holds no ETH, its owner is a live account, a pool is registered and a new deposit reopens the path. CRITICAL
    PQ-15, funds-loss. Fix: deploy a replacement that asks producers with real code through ERC-1271 and move pools
    to it. Refuter agreed; confirmed (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitClaim recovers the producer's work-order signature only at claim time and pays the pool from the producer's deposit; a mismatch skips the claim, no upgrade or ERC-1271 path exists, and the path is live (public deposit, registered pool, live owner)."
  claims: "b736f4ac64f18053356b5ab4b03e49004b6d74b6aaed91113a9f8bf5316c5c6c"
related: []
---

## What happens

A producer deposits ETH and signs a work order; a mining pool's operator later claims payment. With real code at the producer's account, ecrecover returns nothing; the claim is skipped and the pool is unpaid. At the block the contract holds no ETH.

## Evidence

- [submitClaim](https://etherscan.io/address/0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f#code) pays the pool from the producer's deposit only when ecrecover returns the producer; a mismatch skips the claim.
- [The contract](https://etherscan.io/address/0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f#code) has no upgrade path; its owner can whitelist a mining pool as its own operator but cannot change the check.
- [At the block](https://etherscan.io/address/0xccccccccab8785b30f5d4ceafa0f3cbd1edaa58f) the contract holds no ETH; its owner is a live account, a mining pool is registered with an operator, and a new deposit opens the path again.

## Reviewer notes

### Mechanism

depositAndLock (lines 103-111) credits depositedEther[msg.sender] and sets timestampOfPossibleExit at least a day ahead; withdrawEtherInternal (lines 119-128) pays it after that time without a signature. submitClaim (lines 137-162) requires msg.sender == blockSubmissionsOperator[miningPoolAddress] (line 151), hashes the work order (line 152) and compares ecrecover of the signed hash with mevProducerAddress (line 154). On a match it debits depositedEther[mevProducerAddress] and pays the pool (lines 155-158); a mismatch does nothing. The pool operator receives the signed work order (line 68) and mines before claiming later; the producer gains if it fails. Under EIP-8151 ecrecover returns no address when the producer has real code (an EIP-7702 delegation still recovers), so the claim is skipped; the amended vouch comes only from the producer's own account. No update path: no upgrade selector, EIP-1967 slot empty; whitelistMiningPool (lines 86-92) sets only blockSubmissionsOperator, setBlockSubmissionsOperator (lines 94-101) changes only a pool's operator, Ownable (lines 51-64) changes only the owner. At the block the ETH balance is 0; the owner 0xb66BC587EF942D2F609Ce26E0A1C076FA42A7642 (an EOA, nonce 67) can whitelist a pool, and a new deposit reopens the path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: no upgradeTo or upgradeToAndCall selector, EIP-1967 slot 0; whitelistMiningPool (lines 86-92) sets only the pool mapping, setBlockSubmissionsOperator (lines 94-101) only a pool's operator, Ownable (lines 51-64) only the owner.
- Ruled out: The producer taking its deposit back without migrating: withdrawal needs the lock passed (line 122), and depositAndLock sets it at least a day ahead (lines 106-108), so a claim that day still pays; real code voids it at once.
- Ruled out: A signature checked in the same call that uses it: the producer signs the work order off chain; the pool operator submits the claim later in submitClaim (lines 151-158).
- Ruled out: An ERC-1271 path: no ERC-1271 selector in the runtime code; submitClaim calls ecrecover directly (line 154).
- Ruled out: A fixed gas amount: ecrecover is called directly (line 154) and forwards all gas; only the empty recovery stops the claim.
- Ruled out: An EIP-7702 delegation: EIP-8151 still recovers a delegation indicator; only real code at the producer stops the check.
- Ruled out: checkValidityOfGetWork (lines 164-185) repeats the same recovery as a view, not a separate path.
- Ruled out: The 2,300-gas transfer to the pool (line 158) is the payout, not a signature check; EIP-8151 does not change it.
- Ruled out: Unused implementation or copy: the deployed contract itself (3,878 bytes); its owner is a live EOA, a pool is registered, and depositAndLock is public, so it reopens.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.

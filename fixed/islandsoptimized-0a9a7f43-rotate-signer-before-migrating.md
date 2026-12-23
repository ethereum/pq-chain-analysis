---
id: islandsoptimized-0a9a7f43-rotate-signer-before-migrating
format: 2
title: Battle Island game key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the game key moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  name: IslandsOptimized
  code: verified
  code_url: https://etherscan.io/address/0x0a9a7f436857e1402a2ee1e83b39a674d49ec130#code
  copies: 1
  admin: '0xdb3350cc67c3623c5724e4708bdf91200e83aa42'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the game signer and oracle with setGameSigner and setGameOracle before moving that key's account
  to real code.
evidence_level: source
checks:
- id: fuse
  source: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  file: contracts/IslandsOptimized.sol
  line: 225
  has: if (ECDSA.recover(digest, proof.signature) != gameSigner) revert InvalidSignature();
  says: a fusion needs an ECDSA signature that recovers to the stored game signer
  for:
  - evidence-1
  - justification
  - what
- id: sync
  source: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  file: contracts/IslandsOptimized.sol
  lines:
  - 294
  - 295
  has: if (signer != gameOracle && signer != owner()) revert InvalidSignature();
  says: marking a land dead needs an ECDSA signature from the game oracle or the owner
  for:
  - evidence-1
  - what
- id: batch
  source: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  file: contracts/IslandsOptimized.sol
  lines:
  - 329
  - 330
  has: address signer = ECDSA.recover(digest, signature);
  says: the batch death sync also recovers its signature with ECDSA
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  file: contracts/IslandsOptimized.sol
  lines:
  - 432
  - 436
  has: function setGameSigner(address signer) external onlyOwner {
  says: the owner replaces the game signer
  for:
  - action
  - evidence-2
  - justification
- id: setoracle
  source: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  file: contracts/IslandsOptimized.sol
  lines:
  - 438
  - 442
  has: function setGameOracle(address oracle) external onlyOwner {
  says: the owner replaces the game oracle
  for:
  - action
  - evidence-2
  - justification
- id: pausegate
  source: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  file: contracts/IslandsOptimized.sol
  lines:
  - 196
  - 199
  has: whenNotPaused
  says: the fusion is closed while the contract is paused
  for:
  - what
- id: owner
  call: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  fn: owner()(address)
  is: '0xdb3350cc67c3623c5724e4708bdf91200e83aa42'
  says: the owner that can replace the keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xdb3350cc67c3623c5724e4708bdf91200e83aa42'
  is: 16
  says: the owner account has sent 16 transactions
  for:
  - notes
- id: signer
  call: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  fn: gameSigner()(address)
  is: '0x629a472f9acb8b2615b55eb73e443ffe1293edd9'
  says: the stored game signer
  for:
  - what
- id: oracle
  call: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  fn: gameOracle()(address)
  is: '0x629a472f9acb8b2615b55eb73e443ffe1293edd9'
  says: the stored game oracle is the same key
  for:
  - what
- id: signercode
  code: '0x629a472f9acb8b2615b55eb73e443ffe1293edd9'
  is: empty
  says: the game key has no code at the block
  for:
  - notes
- id: paused
  call: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: unpause
  source: '0x0a9a7f436857e1402a2ee1e83b39a674d49ec130'
  file: contracts/IslandsOptimized.sol
  lines:
  - 461
  - 463
  has: function unpause() external onlyOwner {
  says: the owner lifts the pause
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
- who: r-0a9a7f43, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IslandsOptimized (Battle Island) fuses lands only on an ECDSA signature from its stored game
    key and marks lands dead with that key or the owner; the owner (no code, 16 transactions) replaces the key with
    setGameSigner and setGameOracle. Paused at the block; the owner can unpause, which the card states. Re-rated
    LOW to INFORMATIONAL, PQ-17. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lines 225, 294-295 and 329-330 compare ECDSA.recover with the stored gameSigner/gameOracle, which onlyOwner setters (432-442) replace; the paused state and live owner were read at the block"
  claims: "40ad0934380027be55cc10618289f901d523f932858876f5aaf0181240df3e65"
related: []
---

## What happens

This NFT game fuses lands only on an ECDSA signature from its stored game key, and marks lands dead on one from that key or the owner. If that key's account takes real code, those signatures stop counting; an EIP-7702 delegation keeps working. It is paused at this block; the owner can unpause it.

## Evidence

- The [verified source](https://etherscan.io/address/0x0a9a7f436857e1402a2ee1e83b39a674d49ec130#code) recovers each fusion and death signature with ECDSA and compares it with the stored game signer or oracle.
- The [owner](https://etherscan.io/address/0xdb3350cc67c3623c5724e4708bdf91200e83aa42) can replace both keys with setGameSigner and setGameOracle.

## Reviewer notes

### Mechanism

fuseGen2WithState (lines 196-272, whenNotPaused) builds an EIP-712 digest bound to msg.sender and a per-sender nonce, recovers it with ECDSA.recover and requires gameSigner (line 225), then burns two lands and mints a gen-2 land. syncDeadLands (lines 281-315) and syncDeadLandsBatch (lines 317-351), both whenNotPaused, recover a signature with ECDSA and accept it from gameOracle or owner() (lines 295, 330), then mark tokens dead. setGameSigner and setGameOracle (lines 432-442) are onlyOwner and replace either key. At the block gameSigner and gameOracle are both 0x629a...edd9, an account without code that has sent no transaction; owner is 0xdb33...aa42, an account without code with nonce 16. The contract is paused; the owner can unpause it (lines 461-463). nextTokenId is 4, so three gen-1 lands were minted; nextGen2TokenId is 10001, so no fusion happened yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: lines 225, 294 and 329 call ECDSA.recover and compare addresses, with no SignatureChecker or isValidSignature call.
- Ruled out: a rated issue that breaks by itself: the recovery is through OpenZeppelin ECDSA with all gas forwarded, and no other party holds a signature that the contract re-checks later; each signature is used at once by its caller.
- Ruled out: path closed for good: the pause is lifted by the owner, a live account without code, with unpause (lines 461-463).
- Ruled out: who holds the game key: the chain shows only that it is a separate account set by the owner; the action is addressed to the owner, who can replace it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

---
id: quantummint-dec64d66-rotate-signer-before-migrating
format: 2
title: Mint settlements stop if the backend signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the backend signer moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  name: QuantumMint
  code: verified
  code_url: https://etherscan.io/address/0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf060d29715a24207f862495b5c63814ffe94f648'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the backend signer with setBackendSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  file: src/QuantumMint.sol
  line: 383
  has: return _recover(digest, signature) == backendSigner;
  says: a single settlement is valid only if its signature recovers to backendSigner
  for:
  - evidence-1
  - justification
  - what
- id: recover2
  source: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  file: src/QuantumMint.sol
  line: 395
  has: return _recover(digest, signature) == backendSigner;
  says: a batch settlement is valid only if its signature recovers to backendSigner
  for:
  - evidence-1
- id: ecrec
  source: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  file: src/QuantumMint.sol
  line: 450
  has: return ecrecover(digest, v, r, s);
  says: the recovery is plain ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  source: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  file: src/QuantumMint.sol
  line: 253
  has: if (!_isValidSignature(user, attemptId, success, deadline, signature)) revert BadSignature();
  says: a settlement whose signature does not match reverts
  for:
  - what
- id: mint
  source: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  file: src/QuantumMint.sol
  lines:
  - 313
  - 314
  has: if (mintAmount > 0) token.mint(user, mintAmount);
  says: a settled batch mints the user's successful attempts and burns the failed ones unminted
  for:
  - what
- id: start
  source: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  file: src/QuantumMint.sol
  line: 214
  has: if (paid != mintPrice * quantity) revert WrongPayment();
  says: a user pays the mint price in ETH per attempt
  for:
  - what
- id: setter
  source: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  file: src/QuantumMint.sol
  lines:
  - 155
  - 159
  has: function setBackendSigner(address newBackendSigner) external onlyOwner
  says: the owner replaces the backend signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  fn: owner()(address)
  is: '0xf060d29715a24207f862495b5c63814ffe94f648'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xf060d29715a24207f862495b5c63814ffe94f648'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xf060d29715a24207f862495b5c63814ffe94f648'
  is: 10
  says: the owner has sent 10 transactions
  for:
  - evidence-2
- id: signer
  call: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  fn: backendSigner()(address)
  is: '0x9452fc3aa8ff3d4ffaebf1a7340647e5fd09b5be'
  says: the backend signer at the block
  for:
  - action
  - evidence-2
- id: signercode
  code: '0x9452fc3aa8ff3d4ffaebf1a7340647e5fd09b5be'
  is: empty
  says: the backend signer is an account without code
  for:
  - evidence-2
- id: signernonce
  nonce: '0x9452fc3aa8ff3d4ffaebf1a7340647e5fd09b5be'
  is: 189
  says: the backend signer has sent 189 transactions
  for:
  - evidence-2
- id: open
  call: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  fn: mintOpen()(bool)
  is: true
  says: minting is open at the block
  for:
  - evidence-3
- id: total
  call: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  fn: totalAttempts()(uint256)
  is: 1513
  says: 1,513 attempts were paid
  for:
  - evidence-3
- id: succ
  call: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  fn: successCount()(uint256)
  is: 763
  says: 763 attempts settled as successes
  for:
  - evidence-3
- id: fail
  call: '0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf'
  fn: failCount()(uint256)
  is: 738
  says: 738 attempts settled as failures
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dec64d66, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: QuantumMint settlements need the stored backendSigner''s ECDSA signature; the owner
    can setBackendSigner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "5a5f43bcf295bb2e9fcabca48f101ba14ac3a90aa13f67bc5352a05ae2cb2e29"
related: []
---

## What happens

Users pay ETH per mint attempt; a settlement signed with ECDSA by the stored backend signer then mints their tokens or burns them unminted. If that signer's account moves to real code, settlements fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf#code) requires each settlement signature to recover to backendSigner, which the owner replaces with setBackendSigner.
- The [backend signer](https://etherscan.io/address/0x9452fc3aa8ff3d4ffaebf1a7340647e5fd09b5be) and the [owner](https://etherscan.io/address/0xf060d29715a24207f862495b5c63814ffe94f648) are accounts without code that have sent transactions.
- [Minting](https://etherscan.io/address/0xdec64d6695bc8ec3ed417dbb2fda25f91131b6bf#readContract) is open; 1,501 of the 1,513 paid attempts are settled.

## Reviewer notes

### Mechanism

settleFor, settleBatchFor and settleMany (lines 237-317) require msg.sender to be an allowed settlement executor (line 399), a deadline not passed (lines 252, 296), and an EIP-712 digest whose 65-byte signature, with low s and v of 27 or 28, recovers through ecrecover (line 450) to the stored backendSigner (lines 383, 395); otherwise BadSignature. A matching settlement mints 8,000 tokens per successful attempt to the user and burns the same unminted per failed one. setBackendSigner (lines 155-159, onlyOwner) replaces the signer with any non-zero address. At the block the owner, the backend signer, the settlement executor and the project wallet are EOAs; the latter three are the same address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _recover (lines 435-451) only calls ecrecover and compares with backendSigner.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas; no replay of a settlement exists in the dossier, so a sender gas limit was not tested.
- Ruled out: the executor role: it is checked by msg.sender, not by signature, so an executor that moves to real code keeps calling.
- Ruled out: a path closed for good: minting is open, the success and fail quotas (10,500 each) are not reached, and the owner is a live EOA.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

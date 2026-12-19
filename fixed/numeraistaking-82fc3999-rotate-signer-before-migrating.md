---
id: numeraistaking-82fc3999-rotate-signer-before-migrating
format: 2
title: Numerai staking stops new stakes if its API signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer account moves to real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82fc3999151f2a7b0a643ee0156790b19e10cd91'
  name: NumeraiStaking
  project: numerai
  code: verified
  code_url: https://etherscan.io/address/0x82fc3999151f2a7b0a643ee0156790b19e10cd91#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1105afaf3002a48a305afd631e3cb57277ceb0ea'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 180
impact: liveness
action: Set a new signer with setAuthorizationSigner before moving the signer account, which is also the owner,
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x82fc3999151f2a7b0a643ee0156790b19e10cd91'
  file: src/NumeraiStaking.sol
  lines:
  - 810
  - 811
  has: recovered != authorizationSigner
  says: the signature is recovered with ECDSA and must equal the stored authorizationSigner
  for:
  - evidence-1
  - justification
  - what
- id: stake
  source: '0x82fc3999151f2a7b0a643ee0156790b19e10cd91'
  file: src/NumeraiStaking.sol
  line: 843
  has: _verifyStakeAuthorization(auth, signature);
  says: every stake path verifies the signer's authorization
  for:
  - what
- id: update
  source: '0x82fc3999151f2a7b0a643ee0156790b19e10cd91'
  file: src/NumeraiStaking.sol
  line: 582
  has: _verifyAuthorizationSigner(digest, signature);
  says: a submission update verifies the signer's authorization
  for:
  - what
- id: rotate
  source: '0x82fc3999151f2a7b0a643ee0156790b19e10cd91'
  file: src/NumeraiStaking.sol
  lines:
  - 395
  - 398
  has: function setAuthorizationSigner(address newSigner) external onlyOwner
  says: the owner can replace the authorization signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x82fc3999151f2a7b0a643ee0156790b19e10cd91'
  file: src/NumeraiStaking.sol
  line: 558
  has: _pullNMR(msg.sender, amount);
  says: stakes are the stakers' own NMR
  for:
  - whose
- id: signer
  call: '0x82fc3999151f2a7b0a643ee0156790b19e10cd91'
  fn: authorizationSigner()(address)
  is: '0x1105afaf3002a48a305afd631e3cb57277ceb0ea'
  says: the stored authorization signer
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x82fc3999151f2a7b0a643ee0156790b19e10cd91'
  fn: owner()(address)
  is: '0x1105afaf3002a48a305afd631e3cb57277ceb0ea'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0x1105afaf3002a48a305afd631e3cb57277ceb0ea'
  is: empty
  says: the signer and owner account has no code
  for:
  - evidence-2
- id: live
  nonce: '0x1105afaf3002a48a305afd631e3cb57277ceb0ea'
  is: 153158
  says: the signer and owner account sends transactions
  for:
  - notes
- id: bal
  call: '0x1776e1f26f98b1a5df9cd347953a26dd3cb46671'
  fn: balanceOf(address)(uint256)
  args:
  - '0x82fc3999151f2a7b0a643ee0156790b19e10cd91'
  is: 0
  says: the contract holds no NMR
  for:
  - what
- id: locked
  call: '0x82fc3999151f2a7b0a643ee0156790b19e10cd91'
  fn: totalLockedBalance()(uint256)
  is: 0
  says: no stake or payout is locked
  for:
  - what
- id: team
  source: '0x82fc3999151f2a7b0a643ee0156790b19e10cd91'
  file: src/NumeraiStaking.sol
  line: 15
  has: /// @title NumeraiStaking
  says: the verified source names the contract Numerai's staking
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-82fc3999, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NumeraiStaking (verified): new stakes and submission-hash updates need an ECDSA signature from
    the one stored authorizationSigner (lines 810-811), no ERC-1271; the signer is also the owner (no code, live),
    who can call setAuthorizationSigner; claims use Merkle proofs, so nothing locks. PQ-17, INFORMATIONAL (re-rated
    from LOW), confirmed. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyAuthorizationSigner (src/NumeraiStaking.sol:809-811) requires plain ECDSA from authorizationSigner; setAuthorizationSigner (395-398, onlyOwner) rotates it; owner=signer EOA on node"
  claims: "87d7558f1ddeaeefa8b72a84418d16a4a2ee238e1c81573140d454d856c3325c"
related: []
---

## What happens

Stakes and submission updates need an ECDSA signature from one stored API signer, which is also the owner. If that account moves to real code, they stop until the owner sets a new signer; an EIP-7702 delegation keeps working. At this block it holds no NMR and no stake is locked.

## Evidence

- The [verified source](https://etherscan.io/address/0x82fc3999151f2a7b0a643ee0156790b19e10cd91#code) recovers the signature with ECDSA and reverts unless it is the stored authorizationSigner.
- setAuthorizationSigner lets the owner replace it; the [owner and signer](https://etherscan.io/address/0x1105afaf3002a48a305afd631e3cb57277ceb0ea) are one account without code.

## Reviewer notes

### Mechanism

stakeWithAuthorization and claimAndStakeWithAuthorization build a StakeAuthorization for msg.sender and call _authorizeAndRecordStake, which calls _verifyStakeAuthorization; updateSubmissionHashWithAuthorization calls _verifyAuthorizationSigner directly. _verifyAuthorizationSigner (lines 809-814) uses OpenZeppelin ECDSA.tryRecoverCalldata and reverts with InvalidSignature unless the recovered address equals authorizationSigner. setAuthorizationSigner (lines 395-400, onlyOwner) replaces the signer with any non-zero address. Claims (claim, claimMany) use Merkle proofs only and need no signature, and the owner can finalize claims for stakers, so nothing is locked if the signer stops working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the source has none; the recovery is plain ECDSA.
- Ruled out: a key that is unset or already a contract: authorizationSigner is 0x1105...b0ea, which has no code and nonce 153,158 at the block.
- Ruled out: a dead owner: owner() is the same live account; renounceOwnership is disabled (line 299-301) and no ownership transfer is pending.
- Ruled out: a path closed for good: the contract is not paused at the block, and the owner can create new rounds.
- Ruled out: funds locked: claims need no signature (claim, lines 597-605).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

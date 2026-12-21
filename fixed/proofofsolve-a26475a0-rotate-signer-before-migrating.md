---
id: proofofsolve-a26475a0-rotate-signer-before-migrating
format: 2
title: 'ProofOfSolve: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can rotate the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  name: ProofOfSolve
  code: verified
  code_url: https://etherscan.io/address/0xa26475a0fd188730c68953e970ba926b027c4bcd#code
  copies: 4
  family: 877c4a2350fabd772c4f48038359f33a
  upgradeable: 'no'
  admin: '0x77b35947d508012589a91ca4c9d168824376cc7d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: From the owner account, replace the signer key with setSolutionSigner before the signer's account takes
  real code; a delegation can stay.
evidence_level: source
checks:
- id: recover
  source: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  file: src/ProofOfSolve.sol
  line: 91
  has: if (ECDSA.recover(digest, signature) != solutionSigner) revert SignerMismatch();
  says: solve recovers the signature with ECDSA and accepts only the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: signer
  call: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  fn: solutionSigner()(address)
  is: '0x6119802ec7a57e4eb3d7868e8add0f3f48aedb5b'
  says: the one signer the contract stores at the block
  for:
  - what
- id: signer-code
  code: '0x6119802ec7a57e4eb3d7868e8add0f3f48aedb5b'
  is: delegation
  target: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  says: the signer's account holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - evidence-3
  - what
- id: setter
  source: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  file: src/ProofOfSolve.sol
  line: 111
  has: function setSolutionSigner(address newSolutionSigner) external onlyOwner {
  says: setSolutionSigner writes a new signer; only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  fn: owner()(address)
  is: '0x77b35947d508012589a91ca4c9d168824376cc7d'
  says: the owner that can replace the signer
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x77b35947d508012589a91ca4c9d168824376cc7d'
  is: empty
  says: 'the owner''s account has no code: a key controls it'
  for:
  - what
- id: unlocked
  call: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  fn: signerLocked()(bool)
  is: false
  says: the signer is not locked, so the owner can still replace it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: use
  tx: '0x7ca278c7f86a1b9205bac7e6f2b95101d704cc279e9c9dc74b1a89694a29729c'
  to: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  ok: true
  says: the last solve on record called this contract and succeeded
  for:
  - evidence-3
- id: recorded
  call: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  fn: solverCounts(address)(uint16)
  args:
  - '0x4188b3e4a51c81ce5a5ca748f7d5b7b6cb90e1cc'
  is: 1
  says: 'that solve is recorded: the solver''s count is 1'
  for:
  - notes
- id: puzzle
  call: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  fn: name()(string)
  is: Entering the Rabbit Hole
  says: the deployed instance is named Entering the Rabbit Hole
  for:
  - what
- id: purpose
  source: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  file: src/ProofOfSolve.sol
  line: 10
  has: Records when an address has presented a valid signer-approved proof
  says: the contract records who presented a signer-approved proof of solve
  for:
  - what
- id: limit
  call: '0xa26475a0fd188730c68953e970ba926b027c4bcd'
  fn: solveLimit()(uint16)
  is: 1
  says: each address can record one solve
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a26475a0, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProofOfSolve puzzle contract ''Entering the Rabbit Hole'' (verified source): solve() records
    a solution only with an ECDSA signature from the stored solutionSigner (line 91, plain recover compared with
    the stored key), replaceable by the owner''s setSolutionSigner while signerLocked is false and the owner is
    a live EOA (1,602 transactions). Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — every solve reverts
    once the signer''s account takes real code (recovery returns nothing); the signer''s account already holds a
    23-byte EIP-7702 delegation, which the change still recovers, so solving works today and the card says the break
    needs real code rather than calling the signer a plain EOA. The path is live: the last solve (tx at block 26,080,991)
    succeeded and is recorded (one solver, per-solver limit 1). Three more addresses run this code (listed on the
    lane task for the copies wave); this card speaks for this address alone. 0 ETH and no priced token held; project
    left empty (the source names the authors, not a team). Author and refuter agree; no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims settle: line 91 recovers ECDSA against the stored signer with no 1271 path; setSolutionSigner is owner-only and signerLocked false; the signer holds a 7702 delegation; my node read confirmed postProofHook is zero."
  claims: "8f4bba30654c356c2a3a326921f7cba07aa53fd68891599ad13066c08fc46202"
related: []
---

## What happens

This puzzle contract records a solve only with an ECDSA signature from the one signer key it stores. If that account takes real code, the recovery returns no address and every solve reverts; an EIP-7702 delegation keeps working. The signer is not locked; the owner can replace the key first.

## Evidence

- [solve](https://etherscan.io/address/0xa26475a0fd188730c68953e970ba926b027c4bcd#code) recovers the signature with ECDSA and accepts only the signer it stores; the code never asks that account.
- [setSolutionSigner](https://etherscan.io/address/0xa26475a0fd188730c68953e970ba926b027c4bcd#code) replaces the signer; only the owner can call it, and the signer is not locked.
- The signer's account holds an EIP-7702 delegation, which EIP-8151 recovers; the last solve on record [succeeded](https://etherscan.io/tx/0x7ca278c7f86a1b9205bac7e6f2b95101d704cc279e9c9dc74b1a89694a29729c).

## Reviewer notes

### Mechanism

solve (src/ProofOfSolve.sol, line 86) hashes the caller, this contract, the chain id and the solver's data, wraps the hash for signed messages and recovers the signature with ECDSA.recover; it reverts unless the recovered address equals the stored solutionSigner (line 91). The recovery gets all forwarded gas; no fixed gas amount is set. A solve only increments the solver's count and emits Solved; postProofHook is the zero address at the block, so no other contract takes part, and no other function writes solverCounts. Under EIP-8151 the recovery returns no address when the recovered account has real code, so recover reverts and no solve can be recorded; an account holding an EIP-7702 delegation still recovers. setSolutionSigner (line 111) writes a new signer; it is owner-only, and reverts when signerLocked is set (line 114). At the block signerLocked is false, the owner is 0x77b35947d508012589a91ca4c9d168824376cc7d, an account without code, and the stored signer 0x6119802ec7a57e4eb3d7868e8add0f3f48aedb5b holds an EIP-7702 delegation to 0x612373d7003d694220f7800eeaf8e3924c0951d3, so solving still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: the code holds neither isValidSignature selector, and solve never calls the signer's account.
- Ruled out: a second, signature-free path to record a solve: solve is the only function that writes solverCounts or emits Solved.
- Ruled out: a rated finding instead of a notice: nothing fails under EIP-8151 while nobody migrates. The recovery is called with all forwarded gas (no fixed gas amount), and the signer's account holds an EIP-7702 delegation, which EIP-8151 still recovers.
- Ruled out: a closed path: no pause or window exists in the code, and an address below its limit of one solve can still record one; the owner can still replace the signer.
- Ruled out: three more addresses run this code; their state was not read, and this card speaks for this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

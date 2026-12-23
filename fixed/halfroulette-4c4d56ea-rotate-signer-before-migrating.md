---
id: halfroulette-4c4d56ea-rotate-signer-before-migrating
format: 2
title: HalfRoulette bets stop if its signer key moves to real code before rotation
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner can then replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  name: HalfRoulette
  code: verified
  code_url: https://etherscan.io/address/0x4c4d56ea13c11050bfd660fbe85a8b0fda962823#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1019
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSecretSigner with a new key before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  file: HalfRoulette.sol
  line: 139
  has: return ecrecover(messageHash, v, r, s);
  says: the signer of a commit is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  file: HalfRoulette.sol
  line: 291
  has: require(recoverSigner == signer, "failed different signer");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: place
  source: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  file: HalfRoulette.sol
  line: 338
  has: verifyCommit(secretSigner,
  says: placeBet checks the commit against the stored secretSigner
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  file: HalfRoulette.sol
  lines:
  - 46
  - 48
  has: function setSecretSigner(address newSecretSigner) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  slot: '0x2'
  is: '0x000000000000000000000000a0b939cc1d620d952a43a98cd17e95fd8e37cf2e'
  says: the stored signer is 0xa0b939cc1d620d952a43a98cd17e95fd8e37cf2e
  for:
  - what
- id: owner-slot
  storage: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  slot: '0x0'
  is: '0x000000000000000000000000b99621c6cf480c05f6daf4f48019a052c9dd4ca0'
  says: the owner is 0xb99621c6cf480c05f6daf4f48019a052c9dd4ca0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xb99621c6cf480c05f6daf4f48019a052c9dd4ca0'
  min: 90
  says: the owner account has sent at least 90 transactions, so it is a live key
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function
  for:
  - what
- id: locked
  call: '0x4c4d56ea13c11050bfd660fbe85a8b0fda962823'
  fn: lockedInBets()(uint128)
  is: 0
  says: 'no bet is open: the amount locked for open bets is zero'
  for:
  - what
- id: owner-nonce-early
  nonce: '0xb99621c6cf480c05f6daf4f48019a052c9dd4ca0'
  is: 90
  at: 20000000
  says: the owner had sent 90 transactions at block 20,000,000
  for:
  - what
- id: owner-nonce-late
  nonce: '0xb99621c6cf480c05f6daf4f48019a052c9dd4ca0'
  is: 90
  says: the owner has still sent 90 at the pinned block, so it sent none in between
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4c4d56ea, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-4/activity: the card never states the contract is dormant (0 transactions in 90 days, last
    recovery at block 7,069,787, owner nonce 90 at both blocks 20,000,000 and 26,438,999): add ''It looks idle:
    the owner has sent nothing since at least block 20,000,000'' backed by owner-nonce-early and owner-nonce-late
    (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HalfRoulette bets stop if its signer key moves to real code before rotation. HalfRoulette takes a
    bet only if the stored signer key signed its commit. The owner can replace that key with setSecretSigner. If
    the signer takes real code, bets are refused until the owner does; a 7702 delegation works. No bet is open;
    the owner has sent nothing since block 20M. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact
    liveness, whose None. Refuter: disagree. Idleness sentence added from the refuter''s checks.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBet requires ecrecover result == stored secretSigner (HalfRoulette.sol:291,338), no isValidSignature; owner setSecretSigner (line 46) rotates it; checks ok."
  claims: "9375948cd396745746fc99b30601aa545d9083b8a40a59cbeed4f8267f3660ab"
related: []
---

## What happens

HalfRoulette takes a bet only if the stored signer key signed its commit. The owner can replace that key with setSecretSigner. If the signer takes real code, bets are refused until the owner does; a 7702 delegation works. No bet is open; the owner has sent nothing since block 20M.

## Evidence

- [placeBet](https://etherscan.io/address/0x4c4d56ea13c11050bfd660fbe85a8b0fda962823#code) calls verifyCommit, which requires the ecrecover result to equal the stored signer.
- [setSecretSigner](https://etherscan.io/address/0x4c4d56ea13c11050bfd660fbe85a8b0fda962823#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

placeBet (HalfRoulette.sol line 327) calls verifyCommit(secretSigner, ...) at line 338. verifyCommit (line 289-292) recovers the signer of keccak256(commitLastBlock, commit) with ecrecover (getRecoverSigner, line 137-139) and requires it to equal the stored secretSigner (slot 2, 0xa0b9...2e, a plain account with no code that has never sent a transaction). There is no ERC-1271 path: the code has no isValidSignature, so an account with real code at the signer address stops counting under EIP-8151 and every placeBet reverts with 'failed different signer'. setSecretSigner (line 46-48) lets the owner (slot 0, a plain account that has sent 90 transactions) install a new key at any time. The signer is an operator key that attests commits for the house; it is not a player. A player's refundBet needs no signature, so stakes are not stuck. The contract's other signature-free paths are owner/croupier functions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the code has no isValidSignature selector, and verifyCommit uses only ecrecover (lines 137-139, 289-292).
- Ruled out: a direct-call alternative that makes it PQ-19: the signer is an operator key, not a user, and no function lets it place a bet or release anything without its signature being recovered.
- Ruled out: a fixed-gas call to ecrecover (PQ-14): the deployed bytecode passes the GAS opcode (all remaining gas) to the ecrecover STATICCALL, not a constant 3,000.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the verified source is the contract itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: coinfactory-69fe85d1-rotate-signer-before-migrating
format: 2
title: Coin launch tickets stop verifying if the launch signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69fe85d152dde0dc62a1b8c79b358877e8bf1ec5'
  name: CoinFactory
  code: verified
  code_url: https://etherscan.io/address/0x69fe85d152dde0dc62a1b8c79b358877e8bf1ec5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2c7db0d47be53a22edb718a566bdfb6194705219'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the launch signer with proposeLaunchSigner and executeLaunchSignerRotation (48 hours apart) before
  its account takes real code.
evidence_level: executed
checks:
- id: ecdsa
  source: '0x69fe85d152dde0dc62a1b8c79b358877e8bf1ec5'
  file: src/CoinFactory.sol
  line: 328
  has: ECDSA.tryRecoverCalldata(digest, signature);
  says: the ticket signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x69fe85d152dde0dc62a1b8c79b358877e8bf1ec5'
  file: src/CoinFactory.sol
  line: 329
  has: recovered != launchSigner) revert InvalidTicketSignature();
  says: the recovered address must equal the stored launchSigner, else the launch reverts
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x69fe85d152dde0dc62a1b8c79b358877e8bf1ec5'
  fn: launchSigner()(address)
  is: '0x4eb2866d0eb1b7e1ad53f3ff6ed98010a176af60'
  says: the stored launch signer at the block
  for:
  - what
- id: signercode
  code: '0x4eb2866d0eb1b7e1ad53f3ff6ed98010a176af60'
  is: empty
  says: the launch signer's account has no code
  for:
  - what
- id: propose
  source: '0x69fe85d152dde0dc62a1b8c79b358877e8bf1ec5'
  file: src/CoinFactory.sol
  line: 245
  has: function proposeLaunchSigner(address newSigner) external onlyOwner {
  says: the owner proposes a new launch signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute
  source: '0x69fe85d152dde0dc62a1b8c79b358877e8bf1ec5'
  file: src/CoinFactory.sol
  lines:
  - 265
  - 273
  has: launchSigner = pending;
  says: executeLaunchSignerRotation installs the proposed signer once the delay has passed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delay
  call: '0x69fe85d152dde0dc62a1b8c79b358877e8bf1ec5'
  fn: SIGNER_ROTATION_DELAY()(uint64)
  is: '172800'
  says: a rotation executes 172,800 seconds, 48 hours, after it is proposed
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x69fe85d152dde0dc62a1b8c79b358877e8bf1ec5'
  fn: owner()(address)
  is: '0x2c7db0d47be53a22edb718a566bdfb6194705219'
  says: the owner who can rotate the signer
  for:
  - evidence-2
  - justification
- id: ownercode
  code: '0x2c7db0d47be53a22edb718a566bdfb6194705219'
  is: empty
  says: the owner's account has no code, so it can call the owner-only functions
  for:
  - evidence-2
- id: r8151
  replay: '0xece869e817e767b89e1d652fb253d4590d5b26f07fe62d89bb19f1a11724481e'
  run: eip8151
  ok: true
  says: the real launch still succeeds under EIP-8151
  for:
  - evidence-3
- id: rcode
  replay: '0xece869e817e767b89e1d652fb253d4590d5b26f07fe62d89bb19f1a11724481e'
  run: eip8151_signer_code
  ok: false
  says: the same launch reverts under EIP-8151 when its signer holds real code
  for:
  - evidence-3
  - what
- id: rdeleg
  replay: '0xece869e817e767b89e1d652fb253d4590d5b26f07fe62d89bb19f1a11724481e'
  run: eip8151_signer_delegated
  ok: true
  says: the same launch succeeds when its signer holds an EIP-7702 delegation
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-69fe85d1, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Coin launch tickets stop verifying if the launch signer takes real code. Launching a coin on CoinFactory
    needs a ticket signed with ECDSA by its stored launch signer, an account with no code today. If that account
    takes real code, launches stop until the owner swaps the signer; a swap takes 48 hours. EIP-7702 delegations
    keep working. Replace the launch signer with proposeLaunchSigner and executeLaunchSignerRotation (48 hours apart)
    before INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

Launching a coin on CoinFactory needs a ticket signed with ECDSA by its stored launch signer, an account with no code today. If that account takes real code, launches stop until the owner swaps the signer; a swap takes 48 hours. EIP-7702 delegations keep working.

## Evidence

- [launch](https://etherscan.io/address/0x69fe85d152dde0dc62a1b8c79b358877e8bf1ec5#code) accepts a ticket only if ECDSA recovers the stored launchSigner.
- [proposeLaunchSigner](https://etherscan.io/address/0x69fe85d152dde0dc62a1b8c79b358877e8bf1ec5#code) lets the owner swap the signer, 48 hours later; the owner is an account with no code.
- A [real launch](https://etherscan.io/tx/0xece869e817e767b89e1d652fb253d4590d5b26f07fe62d89bb19f1a11724481e) replays fine under EIP-8151, and reverts when its signer holds real code.

## Reviewer notes

### Mechanism

launch (CoinFactory.sol 205-215) calls _consumeTicket, which recovers the ticket signature with ECDSA.tryRecoverCalldata and requires the result to equal launchSigner (lines 328-329). There is no ERC-1271 branch. launchSigner is replaced by the owner: proposeLaunchSigner (245), then executeLaunchSignerRotation after 48 hours and within 7 days (265-277). revokeLaunchSigner (282) clears it at once, which only disables launches. The owner is the address that sent the one launch of the last 90 days.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for a signer with code: none, the only check is lines 328-329.
- Ruled out: direct launch without a ticket: launch always calls _consumeTicket (line 212).
- Ruled out: breaks by itself: the real launch replays ok under EIP-8151 with the signer unchanged (3,100 more gas).
- Ruled out: state: no rotation pending, signer set, contract paused nowhere (no pause function); it holds no ETH; one call in 90 days (block 26,394,107), sent by the owner.
- Ruled out: project: the source names only 'HOOKMIND' in its EIP-712 domain, so no project slug is set; who holds the signer key is not shown, the signer has never sent a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.

---
id: rfqvaultexecutor-97caca78-rotate-signer-before-migrating
format: 2
title: RFQVaultExecutor's solver signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the solver signer moves its account to real code; the owner can then install another
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  name: RFQVaultExecutor
  code: verified
  code_url: https://etherscan.io/address/0x97caca78ac2a94c67643d07843f85afaa44a3ea5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
value:
  usd: 8037
  basis: held
activity:
  txs_90d: 47786
impact: liveness
action: Install a new signer with setSolverSigner before 0xf76e...4bd5 moves its account to real code, and re-sign
  pending quotes.
evidence_level: executed
checks:
- id: rec
  source: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  file: src/executors/RFQVaultExecutor.sol
  line: 367
  has: staticcall(gas(), 0x01, ptr, 0x80, ptr, 0x20)
  says: _authenticate recovers the signature by a call to ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  file: src/executors/RFQVaultExecutor.sol
  lines:
  - 317
  - 318
  has: if (signer != _authenticate(messageHash, signature)) {
  says: the recovered address must equal the stored SOLVER_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: use-fulfil
  source: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  file: src/executors/RFQVaultExecutor.sol
  line: 96
  has: _verifyAndMarkQuoteId(messageHash, signature, quoteId);
  says: fulfil pays out only after the signer check
  for:
  - what
- id: use-actions
  source: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  file: src/executors/RFQVaultExecutor.sol
  line: 168
  has: _verifyAndMarkNonce(messageHash, signature, nonce);
  says: performActions runs its calls only after the signer check
  for:
  - what
- id: setter
  source: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  file: src/executors/RFQVaultExecutor.sol
  lines:
  - 204
  - 207
  has: function setSolverSigner(address _solverSigner) external onlyOwner {
  says: the owner replaces the signer with setSolverSigner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  fn: owner()(address)
  is: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  says: the owner is 0xf76e...4bd5
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  fn: solverSigner()(address)
  is: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  says: the solver signer is the same address
  for:
  - action
  - justification
  - what
- id: nominee
  call: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  fn: nominee()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership hand-over is pending
  for:
  - notes
- id: signer-code
  code: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  is: empty
  says: the signer and owner has no code at the block
  for:
  - action
- id: signer-nonce
  nonce: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  is: 328
  says: 'it has nonce 328: a live key'
  for:
  - notes
- id: signer-now
  call: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  fn: solverSigner()(address)
  is: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  at: 26538999
  says: the signer is unchanged at block 26,538,999
  for:
  - notes
- id: code-now
  code: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  is: empty
  at: 26538999
  says: and still has no code there
  for:
  - notes
- id: rescue
  source: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  file: src/executors/RFQVaultExecutor.sol
  lines:
  - 228
  - 234
  has: RescueFundsLib.rescueFunds(token_, rescueTo_, amount_);
  says: the owner can move tokens or ETH out without a signature
  for:
  - notes
- id: tx
  tx: '0x5cc6cae948a43642bcc51ebbac8ea1470bc1bd551cf5fcddd360dd85164906c5'
  to: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  ok: true
  says: a real fulfil sent by a relayer succeeded
  for:
  - evidence-2
- id: r-8151
  replay: '0x5cc6cae948a43642bcc51ebbac8ea1470bc1bd551cf5fcddd360dd85164906c5'
  run: eip8151
  ok: true
  says: it passes under EIP-8151 alone
  for:
  - evidence-2
- id: r-code
  replay: '0x5cc6cae948a43642bcc51ebbac8ea1470bc1bd551cf5fcddd360dd85164906c5'
  run: eip8151_signer_code
  ok: false
  says: it reverts when the signer's account has real code
  for:
  - evidence-2
  - justification
  - what
- id: r-del
  replay: '0x5cc6cae948a43642bcc51ebbac8ea1470bc1bd551cf5fcddd360dd85164906c5'
  run: eip8151_signer_delegated
  ok: true
  says: it passes when the signer has an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-97caca78, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card leaves ''whose funds not established''; users'' deposits enter by receiveERC20
    (57 ERC20Deposited events from this address in blocks 26,437,000-26,438,999) and are refundable by signed refund,
    beside the solver''s inventory that pays fulfilments. Fix: set value.whose to mixed, backed by a logs check
    of ERC20Deposited (topic 0x4794ca0c...d456) from 26437000 to 26438999, min 1.'
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RFQVaultExecutor: fulfil, refund, swapAndFulfil, markForRefund and performActions accept only
    an ECDSA recovery equal to SOLVER_SIGNER (no ERC-1271); the signer is also the owner 0xf76e...4bd5 (no code),
    who can setSolverSigner; rescueFunds covers bare payouts but not swaps, arbitrary calls or quote marking, so
    the row is a notice, not operator automation. LOW -> INFORMATIONAL PQ-17, liveness. Refuter agreed on all but
    whose (proposed mixed); the reader left whose unset: users'' deposits are shown by logs, the solver''s own share
    is not.'
related: []
---

## What happens

RFQVaultExecutor pays fulfilments and refunds, swaps and runs arbitrary calls only on a signature recovered by ecrecover to its solver signer, 0xf76e...4bd5, also its owner. If that account takes real code, these calls revert until the owner installs a new signer; an EIP-7702 delegation still works.

## Evidence

- [_authenticate](https://etherscan.io/address/0x97caca78ac2a94c67643d07843f85afaa44a3ea5#code) recovers each signature with ecrecover; a mismatch with SOLVER_SIGNER reverts InvalidSigner.
- [A real fulfil](https://etherscan.io/tx/0x5cc6cae948a43642bcc51ebbac8ea1470bc1bd551cf5fcddd360dd85164906c5) passes replayed under EIP-8151 and reverts when the signer's account has real code.

## Reviewer notes

### Mechanism

fulfil, refund, swapAndFulfil and markForRefund call _verifyAndMarkQuoteId, and performActions calls _verifyAndMarkNonce (lines 96, 126, 168, 198, 224); both compare the stored SOLVER_SIGNER with _authenticate (lines 317-318, 332-333), which requires a 65-byte signature, hashes it as an eth_sign message and recovers it by a STATICCALL to address 1 given gas() (lines 342-370), with no ERC-1271 branch. setSolverSigner (lines 204-207) is onlyOwner; owner() and solverSigner() are both 0xf76e73720ec93df7e823b755e10c38a877c34bd5 at the block and at block 26,538,999, an address with no code and nonce 328 at the block. Transactions are sent by relayers (for example 0xa85ba5e6fa1ada681c1a2096ef7e1412cc4094ce for 0x5cc6cae948a43642bcc51ebbac8ea1470bc1bd551cf5fcddd360dd85164906c5), not by the signer. Under EIP-8151 a signer with real code recovers nothing and every signed call reverts InvalidSigner; quotes signed but not yet submitted then need re-signing by the new signer. The replay of that fulfil passes under EIP-8151 alone and with the signer delegated, and reverts with code at the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first path: _authenticate only calls address 1 (lines 342-370).
- Ruled out: a direct path for the same acts: the owner's rescueFunds (lines 228-234) moves tokens or ETH to any address without a signature, but it marks no quote and has no twin for performActions' arbitrary calls or swapAndFulfil's swap, so the key gates more than an act the owner can do directly.
- Ruled out: funds locked: rescueFunds sends ETH by a call with no fixed gas amount and tokens to any address the owner names.
- Ruled out: a gas fault: the real fulfil replay passes under EIP-8151 alone, and the recovery takes no fixed gas amount.
- Ruled out: the owner is unable to act: it is an address with no code and nonce 328, and the nominee slot is empty, so no hand-over is pending.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.

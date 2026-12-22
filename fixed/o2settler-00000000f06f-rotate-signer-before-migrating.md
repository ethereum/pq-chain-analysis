---
id: o2settler-00000000f06f-rotate-signer-before-migrating
format: 2
title: Settler stops filling quotes if its solver key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a solver's account moves to real code; the admin can add a new solver key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000f06f144f74cfcf1f821b9c02961608c8'
  name: O2Settler
  code: verified
  code_url: https://etherscan.io/address/0x00000000f06f144f74cfcf1f821b9c02961608c8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 6
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new solver key with addSolver before moving a solver's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x00000000f06f144f74cfcf1f821b9c02961608c8'
  file: contracts/O2Settler.sol
  lines:
  - 153
  - 163
  has: ECDSA.recoverCalldata(
  says: the quote's signer is recovered with ECDSA and must hold SOLVER_ROLE, else BadSignature
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0x00000000f06f144f74cfcf1f821b9c02961608c8'
  file: contracts/O2Settler.sol
  lines:
  - 188
  - 192
  has: SafeTransferLib.safeTransfer(
  says: the filled amount is paid from the settler's own balance to the recipient
  for:
  - what
  - whose
- id: withdraw
  source: '0x00000000f06f144f74cfcf1f821b9c02961608c8'
  file: contracts/O2Settler.sol
  lines:
  - 106
  - 116
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin can withdraw any token the settler holds
  for:
  - whose
- id: add
  source: '0x00000000f06f144f74cfcf1f821b9c02961608c8'
  file: contracts/O2Settler.sol
  lines:
  - 79
  - 82
  has: function addSolver(address solver) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin grants the solver role to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x00000000f06f144f74cfcf1f821b9c02961608c8'
  file: contracts/O2Settler.sol
  lines:
  - 84
  - 88
  has: _revokeRole(SOLVER_ROLE, solver);
  says: the admin revokes a solver key
  for:
  - evidence-2
- id: admin
  call: '0x00000000f06f144f74cfcf1f821b9c02961608c8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe7dcfe1b21d4b9899a80dc67847e03830a88585e'
  is: true
  says: 0xe7dc...585e holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0xe7dcfe1b21d4b9899a80dc67847e03830a88585e'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
- id: grant
  logs: '0x00000000f06f144f74cfcf1f821b9c02961608c8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24879911
  to: 24879911
  count: 2
  says: the deployment granted the admin role to 0xe7dc...585e and the solver role to 0x6bd4...a89b
  for:
  - notes
- id: solver
  call: '0x00000000f06f144f74cfcf1f821b9c02961608c8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ca87275d169c8ebebebf4aab9c6c710c7681b39422556e90b16a44c68ee4e46'
  - '0x6bd48d7e564f16225455288e026d7cb4697ca89b'
  is: true
  says: 0x6bd4...a89b holds the solver role at the block
  for:
  - what
- id: solvercode
  code: '0x6bd48d7e564f16225455288e026d7cb4697ca89b'
  is: empty
  says: the solver key's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f06f144f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). This O2Settler fills a quote from its own balance
    only when a key with the solver role signed it with ECDSA, with all gas forwarded and no ERC-1271 path; the
    solver 0x6bd4... (nonce 30) and admin 0xe7dc... (nonce 318) have no code, and the admin can add a solver with
    addSolver or void one with removeSolver, so not PQ-15. Its card id collides with the other O2Settler''s (0x00000000046534fc):
    both addresses start with 00000000; raised for the filing.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fillQuote requires an ECDSA signer holding SOLVER_ROLE (O2Settler.sol:153-163); addSolver is admin-only (79-82); admin and solver roles and empty code confirmed on node"
  claims: "be0c261fe7c206a3f1fac99d29f82f7e8ef21cc9b475c2d5e51ad74d09b2804a"
related: []
---

## What happens

This settler pays out a quote from its own balance only when a key holding the solver role signed it with ECDSA. If that solver's account takes real code, its quotes fail until the admin adds another solver; an EIP-7702 delegation keeps working.

## Evidence

- [fillQuote](https://etherscan.io/address/0x00000000f06f144f74cfcf1f821b9c02961608c8#code) recovers the quote's signer with ECDSA and requires it to hold the solver role.
- The [admin](https://etherscan.io/address/0xe7dcfe1b21d4b9899a80dc67847e03830a88585e), an account without code, can add and remove solvers.

## Reviewer notes

### Mechanism

fillQuote (O2Settler.sol, lines 125-195) requires msg.sender to be the quote's caller, checks chain id, verifying contract, expiry and replay, then recovers the signer of the quote header hash with solady ECDSA.recoverCalldata (which forwards all gas to the precompile and reverts when nothing comes back) and requires hasRole(SOLVER_ROLE, signer), lines 153-163. It then pulls tokenIn from the caller and pays tokenOut from the settler's own balance, lines 182-192. addSolver and removeSolver (lines 79-88) are DEFAULT_ADMIN_ROLE only; withdrawEth and withdrawErc20 (lines 96-116) let the admin take the balance out. The deployment transaction granted the admin role to 0xe7dc...585e and the solver role to 0x6bd4...a89b; both hold their roles and have no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a solver with code: fillQuote has none (lines 153-163).
- Ruled out: a fixed gas amount: recoverCalldata forwards gas() to the precompile (solady ECDSA.sol line 105), so nothing breaks with nobody migrating.
- Ruled out: a direct path: a taker cannot fill without a solver signature; the admin does not sign, it acts by direct calls.
- Ruled out: a signature checked later: the quote is checked in the same call that uses it, so this is not a rechecked signature.
- Ruled out: other solvers: only the roles granted at deployment were read (logs of the deployment block); further grants would need a wider log read and do not change the notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

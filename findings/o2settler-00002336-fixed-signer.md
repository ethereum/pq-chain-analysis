---
id: o2settler-00002336-fixed-signer
format: 2
title: Quote settler stops if its one solver moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the solver's account takes real code; no live admin can replace it, and users cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000233623a7956f54f04c2529a69ed88fff081e'
  name: O2Settler
  code: verified
  code_url: https://etherscan.io/address/0x0000233623a7956f54f04c2529a69ed88fff081e#code
  copies: 2
  family: ced1a4dc525c3e19e3deb0e0653ae4e8
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new settler with a reachable admin before moving the solver's account to real code; this one cannot
  change its solver.
evidence_level: source
checks:
- id: recover
  source: '0x0000233623a7956f54f04c2529a69ed88fff081e'
  file: contracts/O2Settler.sol
  lines:
  - 128
  - 138
  has: ECDSA.recoverCalldata(
  says: fillQuote recovers the signer with ECDSA and reverts with BadSignature unless it holds SOLVER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x0000233623a7956f54f04c2529a69ed88fff081e'
  file: contracts/O2Settler.sol
  lines:
  - 116
  - 118
  has: if (msg.sender != _readAddress(payload, CALLER_OFFSET)) {
  says: the fill is sent by the caller named in the quote, not by the solver
  for:
  - what
- id: addsolver
  source: '0x0000233623a7956f54f04c2529a69ed88fff081e'
  file: contracts/O2Settler.sol
  lines:
  - 60
  - 69
  has: function addSolver(address solver) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: adding or removing a solver needs DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
  - what
- id: withdraw
  source: '0x0000233623a7956f54f04c2529a69ed88fff081e'
  file: contracts/O2Settler.sol
  lines:
  - 71
  - 91
  has: function withdrawErc20(
  says: the contract's ETH and tokens are the admin's to withdraw, so its balance is the operator's
  for:
  - whose
- id: deploy
  tx: '0xfed9e76ebc7aecdd96d1850112c84f8bdb1c44178e01c769e5b2dfd78b61b04d'
  to: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  ok: true
  says: the settler was deployed through the CREATE2 factory, which is msg.sender in its constructor
  for:
  - evidence-2
- id: grants
  logs: '0x0000233623a7956f54f04c2529a69ed88fff081e'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24751501
  to: 24751501
  count: 2
  has: 0000000000000000000000004e59b44847b379578588920ca78fbf26c0b4956c
  says: at deployment RoleGranted gave DEFAULT_ADMIN_ROLE to the factory and SOLVER_ROLE to 0x6bd48d7e...a89b
  for:
  - evidence-2
  - what
- id: admin-held
  call: '0x0000233623a7956f54f04c2529a69ed88fff081e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  is: true
  says: the factory still holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: solver-held
  call: '0x0000233623a7956f54f04c2529a69ed88fff081e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ca87275d169c8ebebebf4aab9c6c710c7681b39422556e90b16a44c68ee4e46'
  - '0x6bd48d7e564f16225455288e026d7cb4697ca89b'
  is: true
  says: 0x6bd48d7e...a89b holds SOLVER_ROLE
  for:
  - evidence-2
  - what
- id: solver-eoa
  code: '0x6bd48d7e564f16225455288e026d7cb4697ca89b'
  is: empty
  says: the solver is an account with no code
  for:
  - what
- id: factory-code
  code: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  is: contract
  bytes: 69
  says: the admin is the 69-byte CREATE2 deployer contract
  for:
  - action
  - what
- id: factory-create2
  bytecode: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  has: 34f5
  says: the factory's code runs CREATE2 (opcode f5) on the calldata it is sent
  for:
  - action
  - justification
  - what
- id: nocall-f1
  bytecode: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  has: f1
  absent: true
  says: the byte f1 (CALL) appears nowhere in the factory's code
  for:
  - action
  - justification
  - what
- id: nocall-f2
  bytecode: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  has: f2
  absent: true
  says: the byte f2 (CALLCODE) appears nowhere in the factory's code
  for:
  - action
  - justification
  - what
- id: nocall-f4
  bytecode: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  has: f4
  absent: true
  says: the byte f4 (DELEGATECALL) appears nowhere in the factory's code
  for:
  - action
  - justification
  - what
- id: nocall-fa
  bytecode: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  has: fa
  absent: true
  says: the byte fa (STATICCALL) appears nowhere in the factory's code
  for:
  - action
  - justification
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
- who: r-00002336, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: O2Settler: fills need a quote signed by the one solver, and no live account can replace it, because
    the only admin is the CREATE2 factory, which makes no calls. So the root issue is a fixed signer, not a key
    to rotate: PQ-17, INFORMATIONAL, unfixed third-party (users send the fills). The refuter agrees. The reader
    closed the question on tokens from the logs: none ever moved in or out.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fills need the one solver's ECDSA signature; the only admin is a CREATE2 factory with no call opcode, so nobody can replace it; users send fills: unfixed third-party holds."
  claims: "243575e9561ca08327f00a86e82e278fd9698d2c20097eb65e62b1d9e4021f29"
related: []
---

## What happens

This settler fills a quote only when a solver, today one plain account, signs it with ECDSA. Only the admin can change solvers, and that role is held by a factory that makes no calls. If the solver's account takes real code, fills stop; users cannot make it vouch. An EIP-7702 delegation still works.

## Evidence

- [fillQuote](https://etherscan.io/address/0x0000233623a7956f54f04c2529a69ed88fff081e#code) recovers the quote's signer with ECDSA and reverts unless it holds the solver role.
- The [deployment](https://etherscan.io/tx/0xfed9e76ebc7aecdd96d1850112c84f8bdb1c44178e01c769e5b2dfd78b61b04d) gave the admin role to the CREATE2 factory and the solver role to one account.

## Reviewer notes

### Mechanism

fillQuote (O2Settler.sol, lines 100-170) requires msg.sender to be the caller named in the signed payload (lines 116-118), hashes the 236-byte header, recovers its signer with Solady's recoverCalldata and reverts with BadSignature unless hasRole(SOLVER_ROLE, signer) (lines 128-138); then it pulls tokenIn from the recipient and pays tokenOut from its own balance. Solvers change only through addSolver and removeSolver (lines 60-69) or grantRole and revokeRole, all gated by DEFAULT_ADMIN_ROLE, which administers itself. The constructor (lines 52-56) granted DEFAULT_ADMIN_ROLE to msg.sender, which in the deployment transaction was the CREATE2 deployer at 0x4e59b448...956c, and SOLVER_ROLE to 0x6bd48d7e...a89b. That factory's 69-byte code only runs CREATE2 and has no CALL, CALLCODE, DELEGATECALL or STATICCALL opcode, so it can never call grantRole or addSolver, and no second admin can ever have been granted. The solver set is therefore fixed at its one account, an EOA with nonce 30 at the block. withdrawEth and withdrawErc20 are admin-only as well, so the contract's balance leaves only through solver-signed fills.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a solver with code: fillQuote has none (lines 128-138).
- Ruled out: an empty answer taken as a match: recoverCalldata reverts with InvalidSignature when the precompile returns nothing (ECDSA.sol, lines 88-110), and hasRole of the zero address is not reached.
- Ruled out: a second admin: grantRole needs DEFAULT_ADMIN_ROLE (AccessControl.sol, line 120), and its only holder from deployment is the factory, which cannot call; the deployment's two RoleGranted logs are the constructor's.
- Ruled out: the row's old root issue (a key a function can replace): the replacing functions exist but nobody can call them, so the solver is fixed.
- Ruled out: the family's other address running this code is not in the dossier and was not read here; this card covers this address only.
- Ruled out: a token held outside the priced list: no ERC-20 Transfer log names this address as sender or receiver up to the block, and its only two logs are the constructor's role grants (XATU, blocks 21,000,000 to 26,440,000), so nothing was ever filled or sent here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.

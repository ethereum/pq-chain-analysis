---
id: contract-00000000-fixed-signer
format: 2
title: Quote filler trusts one solver key that its admin cannot replace
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, takers lose the fill and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000ef64c31453965d72589da97597c70f62'
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000ef64c31453965d72589da97597c70f62#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new contract with a fresh solver key before the solver account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x00000000ef64c31453965d72589da97597c70f62'
  has: 6020600160805f825afa
  says: the code calls precompile 1 (ecrecover) forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notsolver
  bytecode: '0x00000000ef64c31453965d72589da97597c70f62'
  has: 5cd5d233
  says: the code carries the error raised when the recovered signer lacks the solver role
  for:
  - evidence-1
  - justification
  - what
- id: fill
  says: the signed fill function is in the code
  bytecode: '0x00000000ef64c31453965d72589da97597c70f62'
  has: bfdf05d5
  for:
  - what
- id: addsolver
  selector: '0x00000000ef64c31453965d72589da97597c70f62'
  fn: addSolver(address)
  says: addSolver exists and is limited to the admin role
  for:
  - action
  - what
- id: solver
  call: '0x00000000ef64c31453965d72589da97597c70f62'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ca87275d169c8ebebebf4aab9c6c710c7681b39422556e90b16a44c68ee4e46'
  - '0x6bd48d7e564f16225455288e026d7cb4697ca89b'
  is: 'true'
  says: 0x6bd48d7e...a89b holds the solver role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: solvereoa
  code: '0x6bd48d7e564f16225455288e026d7cb4697ca89b'
  is: empty
  says: the solver is a plain account today
  for:
  - what
- id: admin
  call: '0x00000000ef64c31453965d72589da97597c70f62'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  is: 'true'
  says: the CREATE2 deployer holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deployer
  code: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  is: contract
  bytes: 69
  says: the admin is the 69-byte deterministic deployer, which only deploys code
  for:
  - action
  - justification
  - what
- id: roleadmin
  call: '0x00000000ef64c31453965d72589da97597c70f62'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0ca87275d169c8ebebebf4aab9c6c710c7681b39422556e90b16a44c68ee4e46'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the solver role is managed by the admin role
  for:
  - what
- id: grants
  logs: '0x00000000ef64c31453965d72589da97597c70f62'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24736711
  to: 24738710
  count: 2
  says: two roles were granted at deployment
  for:
  - evidence-2
- id: "who-sends"
  call: "0x00000000ef64c31453965d72589da97597c70f62"
  data: "0xbfdf05d5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x442dd415"
  says: "an account with no role gets as far as the quote's own checks (BadPayload): any account can bring a quote"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-97c70f62-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified code, read from bytecode and a decompile. The fill function (selector 0xbfdf05d5) checks
    chain id, this address, a deadline and that the quote hash is unused, then recovers the signer with a STATICCALL
    to precompile 1 forwarding all gas, requires the recovered address to hold SOLVER_ROLE (else error 0x5cd5d233),
    marks the quote filled and moves ETH or tokens. addSolver and removeSolver, grantRole and revokeRole require
    DEFAULT_ADMIN_ROLE. INFORMATIONAL PQ-17 under fixed-signer (was LOW); a candidate on bytecode evidence, as the
    author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that passes at the block, and the RoleGranted logs of the cited tx give the admin role to the CREATE2 deployer and the solver role to the EOA. A migration-notice under PQ-17 at INFORMATIONAL fits, because it breaks only if the solver moves its account to code; the card stays a candidate with its open question."
  claims: "64cf0ab3d02f92aaab07ad7761539a07ce5c4eef6554308c97c60872bc678fc2"
related: []
---

## What happens

This contract fills a quote only when an address holding its solver role signed it with ECDSA. If the solver's account moves to real code, its signatures stop counting. Takers cannot make it vouch. The admin role is held by the public CREATE2 deployer, which cannot call addSolver.

## Evidence

- [Bytecode](https://etherscan.io/address/0x00000000ef64c31453965d72589da97597c70f62#code) recovers the quote's signer with ecrecover and rejects a signer without the solver role.
- [Role grants at deployment](https://etherscan.io/tx/0x08f4bee90cb3fe84cd277bdf6648410275466ac2ec1cdbd9e341eb83353e162d) give the admin role to the CREATE2 deployer and the solver role to one account.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompile. The fill function (selector 0xbfdf05d5) checks chain id, this address, a deadline and that the quote hash is unused, then recovers the signer with a STATICCALL to precompile 1 forwarding all gas, requires the recovered address to hold SOLVER_ROLE (else error 0x5cd5d233), marks the quote filled and moves ETH or tokens. addSolver and removeSolver, grantRole and revokeRole require DEFAULT_ADMIN_ROLE. The constructor granted DEFAULT_ADMIN_ROLE to 0x4e59b448...956c, the deterministic CREATE2 deployer, whose 69-byte code only deploys contracts, and SOLVER_ROLE to the EOA 0x6bd48d7e...a89b. Both roles' admin role is DEFAULT_ADMIN_ROLE, so no new admin or solver can be added; the solver can only renounce its own role. Amended text: takers need the key's signature and lose the fill when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the decompile shows only the ecrecover check before the role check.
- Ruled out: a fixed gas amount: the STATICCALL forwards GAS.
- Ruled out: a direct path for the solver: fill takes the solver's signature from the caller; no function lets the solver fill a quote without it.

### Questions

- Has any quote been filled, and is the contract still in use? No 90-day activity was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

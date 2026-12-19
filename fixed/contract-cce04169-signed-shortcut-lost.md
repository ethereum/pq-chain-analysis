---
id: contract-cce04169-signed-shortcut-lost
format: 2
title: ERC20T token holders lose permit if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The permit path stops for a holder whose account takes real code; approve and transfer stay direct.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xcce0416949282a3c9d0865aabb10cf18ca7f6f18"
  name:
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2df7dcf4d19a7924e00ae96629cc1d1261670eee#code
  proxy_of: "0x2df7dcf4d19a7924e00ae96629cc1d1261670eee"
  copies: 1
  family: "0xd73decc05e33a0c746d08a72b5a8e1eb0ff4599dd557b45a7cc4462053862d38"
  upgradeable: "no"
  admin: "0xd8dd11f5feb511e72984c0c23450a677bda66045"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders the permit path stops when their account takes code; approve and transfer stay direct.
evidence_level: source
checks:
- id: clone
  bytecode: "0xcce0416949282a3c9d0865aabb10cf18ca7f6f18"
  has: "363d3d373d3d3d363d732df7dcf4d19a7924e00ae96629cc1d1261670eee5af43d82803e903d91602b57fd5bf3"
  says: a minimal-proxy clone that delegates every call to the ERC20T implementation; the target is fixed in its code
  for: [proxy_of, upgradeable, what, evidence-1]
- id: permit-src
  source: "0x2df7dcf4d19a7924e00ae96629cc1d1261670eee"
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: "function permit("
  says: the token's permit recovers the owner with ecrecover and stores the allowance it signs
  for: [what, evidence-1, justification]
- id: approve-src
  source: "0x2df7dcf4d19a7924e00ae96629cc1d1261670eee"
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: "function approve(address spender, uint256 amount) public virtual returns (bool)"
  says: approve is a direct call, no signature
  for: [justification, action, evidence-2]
- id: owner
  call: "0xcce0416949282a3c9d0865aabb10cf18ca7f6f18"
  fn: owner()(address)
  is: "0xd8dd11f5feb511e72984c0c23450a677bda66045"
  says: the token's owner, fixed in the clone's config
  for: [admin]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the Solady permit recovers the owner with ecrecover (permit-src); approve is a direct call (approve-src), so holders keep the direct path"
  claims: "551fc963888fa609bcbdda5528a0be792f5723f95bca247b7c1cef16aa2fe11a"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0x2df7dcf4, verified on Sourcify or Blockscout (#1114)"
  claims: "fb38940f23d0af8ecc6439757ba2e0a28c881af98a88973be5adfa0020676f67"
related: []
---

## What happens

This ERC20T token (a Uniswap-v4 token with a taxed quote pool) runs as a clone of the ERC20T implementation, and its Solady permit lets a holder set an allowance with a signature. A holder whose account takes real code stops recovering in permit; approve and transfer stay direct.

## Evidence

- [permit](https://etherscan.io/address/0x2df7dcf4d19a7924e00ae96629cc1d1261670eee#code) recovers the owner with ecrecover and writes the signed allowance.
- [approve](https://etherscan.io/address/0x2df7dcf4d19a7924e00ae96629cc1d1261670eee#code) is a direct call, no signature.

## Reviewer notes

### Mechanism

The account is an EIP-1167-style clone of ERC20T 0x2df7dcf4d19a7924e00ae96629cc1d1261670eee with the token's config appended after the clone stub, so the exact-match clone rule of tools/new_finding.py missed it; the delegation stub names the implementation. ERC20T inherits Solady's ERC20, whose permit (ERC20.sol line 389) recovers the owner by ecrecover and writes the allowance; there is no ERC-1271 fallback on that path. approve (line 186) and transfer do the same acts by direct call. A holder whose account takes real code loses the signed path and keeps the direct one; nothing is locked.

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 1 address running this implementation.
- Ruled out: a PQ-17 stored signer: permit compares the recovered address with the owner named in the call, not a stored key.
- Ruled out: a break with nobody migrating: permit forwards ordinary gas to ecrecover, and at the block the token held nothing.
- Ruled out: an owner override of permit or approve: the ERC20T.sol source overrides transfer hooks only; permit and approve come from Solady's ERC20.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.

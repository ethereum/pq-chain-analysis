---
id: contract-06b2e39b-fixed-signer
format: 2
title: This router's Permit2-direct swaps stop if its fixed attestor key takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed attestor key takes real code; the router's other swap entries run without it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x06b2e39bff129fe54fc08eb4076d3404fc340604#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a router whose attestor can be replaced, and move to it before the attestor key's account takes real code.
evidence_level: bytecode
checks:
- id: getter
  call: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  fn: GUARDIAN()(address)
  is: "0x03db85dca97bf47ab4f8dc23d360a700d9a882e9"
  says: GUARDIAN is 0x03db85dca97bf47ab4f8dc23d360a700d9a882e9
  for:
  - what
  - evidence-1
- id: entry
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  has: "23a69e75"
  says: the dispatcher has the 0x23a69e75 entry point
  for:
  - what
- id: prec
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
- id: guardian-caller
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  has: "7f00000000000000000000000003db85dca97bf47ab4f8dc23d360a700d9a882e91633811480"
  says: the guardian constant is compared with CALLER
  for: [evidence-1, what]
- id: attestor
  call: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  fn: "BENCHMARK_ATTESTOR()(address)"
  is: "0x45183c1809583b41f1dde514ad9b6d1b8d2cca0a"
  says: BENCHMARK_ATTESTOR() is 0x4518...ca0a
  for: [evidence-2, what]
- id: attestor-push
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  has: "7f00000000000000000000000045183c1809583b41f1dde514ad9b6d1b8d2cca0a6001600160a01b0316"
  says: the attestor constant is pushed and masked beside the attestation hash
  for: [evidence-2, justification, action]
- id: err-route
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  has: "6313a2ca8b"
  says: the runtime reverts RouteNotAttested (0x13a2ca8b)
  for: [what, evidence-2]
- id: not-paused
  call: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  data: "0x5c975abb"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the router is not paused at the block
  for: [notes]
- id: mandatory
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  has: "7f00000000000000000000000045183c1809583b41f1dde514ad9b6d1b8d2cca0a6001600160a01b03169491"
  says: the attestor pushed and masked before the recovery whose mismatch jumps to RouteNotAttested
  for: [what, evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: p2-open
  call: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  data: "0x2b9b6043"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: permit2DirectPaused() is false at the block, so the attested entries are live
  for: [what, notes]
- id: maker-err
  bytecode: '0x06b2e39bff129fe54fc08eb4076d3404fc340604'
  has: "6312beca2360e21b5f5260045ffd"
  says: the code reverts with MakerLegNotAttested (0x4afb288c, built as 0x12beca23 shifted left by 2)
  for: [what, evidence-3]
- id: maker-attestor
  bytecode: '0x06b2e39bff129fe54fc08eb4076d3404fc340604'
  has: "45183c1809583b41f1dde514ad9b6d1b8d2cca0a6001600160a01b031615612d4556"
  says: the core swap's maker-leg decision reads the immutable attestor before it jumps to the MakerLegNotAttested revert
  for: [what, evidence-3, notes, justification]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: RouteNotAttested in the Permit2-direct entries against the immutable attestor, MakerLegNotAttested after the benchmark check; not paused"
  claims: "76101ac73496d97122bd29b09297ca49244be77bfeb6b16e03e22b314293e3b4"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: RouteNotAttested in the Permit2-direct entries against the immutable attestor, MakerLegNotAttested after the benchmark check; not paused"
  claims: "ff0aa78fb439284e0de3ca1bd1847318558863d254ed7dbc6a9547500e752a62"
related: []
---

## What happens

A swap router. Its Permit2-direct entries 0x4bb708e4 and 0x9a7e7e3e need a route attestation that ecrecover returns the fixed BENCHMARK_ATTESTOR for; its other entries need one for a maker leg. They are not paused. If that key takes real code, those swaps stop; unattested routes still run.

## Evidence

- GUARDIAN() 0x03db...82e9 is compared only with CALLER in the runtime ([bytecode](https://etherscan.io/address/0x06b2e39bff129fe54fc08eb4076d3404fc340604#code)).
- [0x4bb708e4 and 0x9a7e7e3e](https://etherscan.io/address/0x06b2e39bff129fe54fc08eb4076d3404fc340604#code) recover a route attestation and revert RouteNotAttested unless it is BENCHMARK_ATTESTOR 0x4518...ca0a.
- The [core swap](https://etherscan.io/address/0x06b2e39bff129fe54fc08eb4076d3404fc340604#code) of the other entries reverts MakerLegNotAttested for a maker leg without a valid attestation.

## Reviewer notes

### Mechanism

0x4bb708e4 and 0x9a7e7e3e first check the permit2DirectPaused flag (slot 6, low byte), then require Permit2 and the attestor to be set (else a revert at 0x134c), recover the attestation through the helper at 0x4312/0x43b5 (ecrecover at pc 0x444a) and revert RouteNotAttested (pc 0x1201) when the result is not the attestor (pc 0x1006 to 0x1046). The four other swap entries (0x1b2039f7, 0x35813824, 0x3de14dfd, 0xda0d9bb6) call the benchmark check at pc 0x3967, which returns true when no attestor is set; the result feeds the core swap's maker-leg decision (pc 0x2d37 to 0x2d49, and 0x2e84 to 0x2ebc, which reads the attestor), whose failure is MakerLegNotAttested (pc 0x19eb, error 0x4afb288c). The attestor is an immutable; nothing replaces it but a new deployment.

### Checks

- eth_getCode at block 26,590,000: 23,460 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x06b2e39bff129fe54fc08eb4076d3404fc340604: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Second reading at block 26,590,000: the guardian is a caller gate, not a signer; the signing key is the benchmark attestor.
- Third reading, from the runtime at block 26,590,000; RouteNotAttested found among the runtime's selectors and its revert walked back to the two Permit2-direct entries.
- Read at the block: the router is not paused, and permit2DirectPaused() is false.
- Fourth reading (#1599), on a fork of block 26,590,000: the ETH entry 0x35813824 takes (bytes32[] legs, Params p) with a ten-word p; with no legs, no attestation and minOut 1 it reverts InsufficientOutput(0, 1) (0x2c19b8b8), so an unattested swap passes the attestation gate there. A maker-leg route was not encoded; that maker legs need the attestation rests on the error name and its place after the benchmark check. The router has no transaction, trace or log since its deployment at block 26,566,985 (XATU), so no past swap exists to run, and its source is unverified on Sourcify and Blockscout.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): the guardian is a caller gate; the signer is the benchmark attestor; question narrowed.
- 2026-12-11: third reading (#1548): the attestation is mandatory in the Permit2-direct entries, which are live; whether the other entries swap without it is still open.
- 2026-12-11: fourth reading (#1599, parithosh:01a257ba-645f): the other entries swap without an attestation except for maker legs, which still need it; question closed, confirmed as a PQ-17 notice.

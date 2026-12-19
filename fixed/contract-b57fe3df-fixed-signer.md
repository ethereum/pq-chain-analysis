---
id: contract-b57fe3df-fixed-signer
format: 2
title: This trade executor stops if its fixed route signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed signer takes real code; the executor holds nothing and SIGNER can still sweep it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb57fe3df4cc9f76c10473c808cece0be22f51713#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep signer 0x1770...d2b9 free of real code while this executor is needed; an EIP-7702 delegation still signs.
evidence_level: bytecode
primitive: ecrecover
checks:
- id: getter
  call: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  fn: "SIGNER()(address)"
  is: "0x17701ea4718c8228b26912d6dd81a64341a2d2b9"
  says: "SIGNER() returns 0x1770...d2b9"
  for: [what, evidence-1]
- id: op-getter
  call: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  fn: "OPERATOR()(address)"
  is: "0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa"
  says: "OPERATOR() returns 0xa18f...e7aa"
  for: [evidence-2, notes]
- id: entry
  bytecode: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  has: "63fe463611"
  says: "the dispatcher routes the operator entry point 0xfe463611"
  for: [what, notes]
- id: ec
  bytecode: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  has: "60015afa"
  says: "the code calls the ecrecover precompile with all remaining gas"
  for: [what, evidence-1]
- id: cmp
  bytecode: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  has: "7f00000000000000000000000017701ea4718c8228b26912d6dd81a64341a2d2b916911603610bfa57"
  says: "the recovered address is subtracted from the SIGNER constant and a difference jumps to the revert block"
  for: [what, evidence-1, justification, action, notes]
- id: rev
  bytecode: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  has: "5b7f5cd5d233"
  says: "that block reverts with the custom error 0x5cd5d233, BadSignature()"
  for: [evidence-1, notes]
- id: op-gate
  bytecode: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  has: "7f000000000000000000000000a18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa163303"
  says: "CALLER is subtracted from the OPERATOR constant: only OPERATOR may call the entry point"
  for: [evidence-2, notes]
- id: sweep
  selector: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  fn: "sweepToken(address)"
  says: "the contract has sweepToken(address)"
  for: [evidence-2, justification]
- id: sweep-gate
  bytecode: "0xb57fe3df4cc9f76c10473c808cece0be22f51713"
  has: "7f00000000000000000000000017701ea4718c8228b26912d6dd81a64341a2d2b9163314"
  says: "sweepToken compares CALLER with the SIGNER constant"
  for: [evidence-2, justification, whose]
- id: signer-code
  code: "0x17701ea4718c8228b26912d6dd81a64341a2d2b9"
  is: delegation
  target: "0x7d091cb2e1d577c431cbda26677c3ae8f57fce92"
  says: "the signer is an account with an EIP-7702 delegation, not real code, so it still signs"
  for: [action, notes]
- id: signer-nonce
  nonce: "0x17701ea4718c8228b26912d6dd81a64341a2d2b9"
  is: 14960
  says: "the signer has sent 14,960 transactions"
  for: [notes]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26175-2539-760f-a485-88c5929eb6bd, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds: the route entry point reverts BadSignature() unless the recovered address is the fixed SIGNER; sweepToken is a withdrawal, not a twin; the signer is a delegation, so the path is live."
  claims: "b62c921eebcbbc1af92a452dc07730aa838014b570af6f0d8a8d143f0c8642f2"
related: []
---

## What happens

A trade executor. Its operator entry point runs a route only when the address ecrecover returns equals the fixed SIGNER 0x1770...d2b9. If that account takes real code, routes stop until a new deployment; SIGNER can still sweep tokens out.

## Evidence

- The [runtime](https://etherscan.io/address/0xb57fe3df4cc9f76c10473c808cece0be22f51713#code) compares the address ecrecover returns with the constant SIGNER and reverts with BadSignature() when they differ.
- Only OPERATOR 0xa18f...e7aa may call that entry point; [sweepToken](https://etherscan.io/address/0xb57fe3df4cc9f76c10473c808cece0be22f51713#code) runs only for SIGNER as the caller.

## Reviewer notes

### Mechanism

The entry point 0xfe463611 (uint256, bytes, bytes) first requires CALLER to be the OPERATOR constant and its first argument to equal the block number, checks the route in the first bytes argument, recovers a signer over it with ecrecover and subtracts it from the SIGNER constant; a difference jumps to a block that reverts with BadSignature() (0x5cd5d233). Then it runs the route through calls and reads its WETH balance before and after. SIGNER is an immutable: no function sets it, so only a new deployment changes it. sweepToken(address) requires CALLER to be SIGNER and moves the token's balance to SIGNER, so the operator's own funds stay reachable when the signed path stops. The selectors were read with a disassembler and each comparison was followed by executing the code on a local EVM.

### Checks

- eth_getCode at block 26,590,000: 4,628 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xb57fe3df4cc9f76c10473c808cece0be22f51713: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Direct twin looked for and not found: the only other non-view function is sweepToken, a withdrawal by SIGNER, which does not run a route; OPERATOR cannot run a route without the signature.
- Path state: no pause flag or stored switch guards the entry point; it runs whenever OPERATOR calls it with the current block number and a SIGNER signature.
- Path state at the block: the signer 0x1770...d2b9 holds an EIP-7702 delegation to 0x7d09...ce92, not real code, and has sent 14,960 transactions, so the signed path is live.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading for #1528; comparison read in the bytecode, no direct twin, rated INFORMATIONAL as a migration notice.

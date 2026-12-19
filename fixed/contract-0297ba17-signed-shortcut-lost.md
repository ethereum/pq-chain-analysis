---
id: contract-0297ba17-signed-shortcut-lost
format: 2
title: Theta Wheel vault token holders lose permit if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its own account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0297ba17964e28dbdc080f6f82953e99cc863263"
  name:
  project:
  label:
  code: decompiled
  code_url: code/7e597a0e3109115f3d73cbb2c411d2ee97682b8102ab721318755301aeadf951.sol
  proxy_of: "0xe9be165abb896f09d9569e1769a4f92242a1bd26"
  copies: 39
  family: "0x7e597a0e3109115f3d73cbb2c411d2ee97682b8102ab721318755301aeadf951"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: "0x0297ba17964e28dbdc080f6f82953e99cc863263"
  fn: name()(string)
  is: Theta Wheel wstETH/USDC - 2750
  says: the token's own name
  for:
  - what
- id: symbol
  call: "0x0297ba17964e28dbdc080f6f82953e99cc863263"
  fn: symbol()(string)
  is: thW-wstETH-2750
  says: the token's symbol
  for:
  - what
- id: supply
  call: "0x0297ba17964e28dbdc080f6f82953e99cc863263"
  fn: totalSupply()(uint256)
  is: "8239562800000000000"
  says: the token has a nonzero supply at this address, so it is in use
  for:
  - what
- id: no-1271
  bytecode: "0xe9be165abb896f09d9569e1769a4f92242a1bd26"
  has: "1626ba7e"
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: "0xe9be165abb896f09d9569e1769a4f92242a1bd26"
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the standard EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: approve-src
  bytecode: "0xe9be165abb896f09d9569e1769a4f92242a1bd26"
  has: "a9059cbb"
  says: the implementation holds the plain transfer selector beside approve, consistent with a direct ERC-20 path
  for:
  - notes
- id: approve-direct
  call: "0x0297ba17964e28dbdc080f6f82953e99cc863263"
  data: "0x095ea7b30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: a plain address can call approve directly and it sets that caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (0xd505accf) recovers by ECDSA with no ERC-1271 selector; approve from a plain address succeeds on chain. Team not established, project left empty (#209, 17:39)."
  claims: "87d8b38094d43d302572f862030b84486ac5bf8f3e101262aca2ed2b9fd7e59b"
related: []
---

## What happens

This vault share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open to anyone.

## Evidence

- No ERC-1271 selector exists anywhere in the [implementation](code/7e597a0e3109115f3d73cbb2c411d2ee97682b8102ab721318755301aeadf951.sol); its permit function is the standard EIP-2612 one, ECDSA-only.
- [approve](code/7e597a0e3109115f3d73cbb2c411d2ee97682b8102ab721318755301aeadf951.sol) sets the caller's own allowance directly, confirmed on chain from a plain address.

## Reviewer notes

### Mechanism

The clone is a 45-byte EIP-1167 proxy of an unverified implementation (0xe9be...bd26), decompiled with a disassembler. permit (selector 0xd505accf, the standard EIP-2612 shape) builds an EIP-712 digest, checks the deadline, increments a per-owner nonce, and reaches a signature-recovery routine with the usual ECDSA s-value malleability guard; no ERC-1271 selector (0x1626ba7e) or branch exists anywhere in the implementation. approve (0x095ea7b3) stores the allowance keyed by msg.sender directly, confirmed on chain for a plain, unrelated address with no signature at all. Under EIP-8151 a holder with real code loses the signed permit path; a delegated account still recovers, and approve is unaffected either way.

### Checks

- Header facts: this address alone, at block 26,590,000; 39 addresses run this code.
- Ruled out: an ERC-1271 or code-first path for holders with code: no such selector exists in the implementation.
- Ruled out: an unused copy: totalSupply() is nonzero (8.24 thW-wstETH-2750 base units), name and symbol both answer.
- Ruled out: a stored-key notice (PQ-17): permit recovers the message's own named owner argument, not a fixed operator key; any holder can use it for itself, and the direct call (approve) stays open, so this is a lost shortcut.

### History

- 2026-12-09: scaffolded and judged from a disassembly of the unverified implementation and on-chain calls.
- 2026-12-09: checked by parithosh:01a257b2-46d3; the team that runs it is not established, so `project` stays empty and the team question is dropped (the lead on #209, 17:39).

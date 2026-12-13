---
id: contract-20de5c0c-signed-order-entry
format: 2
title: Floor traders lose signed orders if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a trader's account takes real code; the direct floor order still places the same order.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x20de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7f3c6153afbadab33b99b1372e68cd1b00b26678#code
  proxy_of: "0x7f3c6153afbadab33b99b1372e68cd1b00b26678"
  copies: 1
  family: "0x48781ebd5d63a445efe35acac8812ba2978de80a14b298c4980035128da5e612"
  upgradeable: "yes"
  admin: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have traders whose accounts take real code place floor orders with the direct call 0xddde4bee.
evidence_level: bytecode
checks:
- id: signed-sel
  bytecode: "0x7f3c6153afbadab33b99b1372e68cd1b00b26678"
  has: "63a28ff5a7"
  says: the implementation dispatches the signed floor order 0xa28ff5a7
  for: [what, evidence-1]
- id: cmp
  bytecode: "0x7f3c6153afbadab33b99b1372e68cd1b00b26678"
  has: "6001600160a01b03161480610948575b15"
  says: 0xa28ff5a7 compares the recovered address (EQ) with the trader named in the call
  for: [what, evidence-1]
- id: direct-sel
  bytecode: "0x7f3c6153afbadab33b99b1372e68cd1b00b26678"
  has: "63ddde4bee"
  says: the implementation dispatches the direct floor order 0xddde4bee
  for: [justification, action, evidence-2]
- id: direct-caller
  bytecode: "0x7f3c6153afbadab33b99b1372e68cd1b00b26678"
  has: "916044359133614572565b938481"
  says: 0xddde4bee passes CALLER as the trader to the same order routine
  for: [justification, action, evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-21
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 0xa28ff5a7 compares the recovered address with the named trader; 0xddde4bee writes the same order with CALLER as trader"
  claims: "8296df80c41fb5df3dd19583c56824cbae1f30d93444afda96bb798ac6a599f8"
related: []
---

## What happens

This order book places a floor order either for the caller (0xddde4bee) or for a trader named in the call with that trader's signature, recovered with ecrecover (0xa28ff5a7). If a trader's account takes real code, the signed path stops; the direct one still works.

## Evidence

- [0xa28ff5a7](https://etherscan.io/address/0x7f3c6153afbadab33b99b1372e68cd1b00b26678#code) recovers the order signature and requires it to equal the trader named in the call.
- [0xddde4bee](https://etherscan.io/address/0x7f3c6153afbadab33b99b1372e68cd1b00b26678#code) writes the same order with the caller as its trader, with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of 0x7f3c6153. The signed 0xa28ff5a7 checks its deadline (Floor: signature expired), recovers the order (ecrecover at pc 0x4d79) and requires the result to equal its first argument (pc 0x7b0, else Floor: bad order signature). 0xddde4bee and 0xa28ff5a7 write the same order record (slots keyed by slot 5's counter): the direct call stores CALLER as the trader (pc 0x3db), the signed one its first argument. Under EIP-8151 a trader with real code keeps only the direct call.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- Guards read: no caller check on 0xa28ff5a7 besides each order's own deadline, and no pause in the implementation (no paused() or pause()).
- Second reading at block 26,590,000: runtimes read from the node and matched; both entries' storage writes compared in a symbolic run over the disassembly.
- Corrected: the pattern was PQ-21; the direct twin makes it a signed shortcut.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: read the proxy head's admin gate and the implementation's floor-order reverts at the block; the compare target is the order trader named in the call. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): compare target (the named trader) and the direct twin read; moved to PQ-19; confirmed.
- 2026-12-11: rebased on #1563's reading; this reading keeps the named-trader compare and the direct twin; the admin compare at the proxy head is not used.

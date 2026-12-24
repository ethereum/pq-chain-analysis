---
id: contract-cb36eed2-signed-shortcut-lost
format: 2
title: "Signed USDC deposits stop for depositors whose accounts take real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a depositor's account takes real code; that depositor can still deposit with a direct call."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Depositors whose accounts take real code approve USDC and deposit with the direct call instead of a signed deposit."
evidence_level: "onchain"
checks:
- id: signed-deposit
  tx: '0x2f0eb7af89ab70e0bc3b952cd789b0f58b36c1c937f64c5ee8d2dd033ecf5448'
  to: "0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c"
  ok: true
  says: "a real signed deposit, sent by a relayer"
  for: [what, evidence-1]
- id: real
  call: '0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c'
  data: "0x4a890dfe0000000000000000000000003ad9e206e457a8811dd3894c242947a53cdc362794b9e2996e21bfc4a37d8b7643f62d089bf8fc310000000000000000000000000000000000000000000000000000000000000000000000000000000005ec6b200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b1197da0000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000001cc30ba584d80b77e5fa89fbafa4bc458caca17cde16073389d4debfa4b67815c067ffa4626ddc413e823b392e6d0106af7cf9ec1bee7bb4f6f12821c057faa2d70000000000000000000000000000000000000000000000000000000000000041d6c3a106ae2e5bd7a7b45fac125f0851589d9afd673ade6422435673f1cf595566066e5da28456d9e21b8a6d2a964767afe7473847f603179b0e2417d1f1e5d41b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04"
  at: 26550493
  is: "0x0000000000000000000000000000000000000000000000000000000000000010"
  says: "the signed deposit passes one block before it was sent"
  for: [what, evidence-1]
- id: changed
  call: '0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c'
  data: "0x4a890dfe0000000000000000000000003ad9e206e457a8811dd3894c242947a53cdc362794b9e2996e21bfc4a37d8b7643f62d089bf8fc310000000000000000000000000000000000000000000000000000000000000000000000000000000005ec6b200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b1197da0000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000001cc30ba584d80b77e5fa89fbafa4bc458caca17cde16073389d4debfa4b67815c067ffa4626ddc413e823b392e6d0106af7cf9ec1bee7bb4f6f12821c057faa2d70000000000000000000000000000000000000000000000000000000000000041d6c3a106ae2e5bd7a7b45fac125f0851589d9afd673ade6422435673f1cf595566066e5da08456d9e21b8a6d2a964767afe7473847f603179b0e2417d1f1e5d41b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xbb5954f0a1a7b2faa9b5433115b3fb5c6cda9b04"
  at: 26550493
  reverts_with: "0x5cd5d233"
  says: "with one digit of the depositor's signature changed it is refused"
  for: [what, evidence-1, justification]
- id: direct
  call: '0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c'
  data: "0x363c37da00000000000000000000000000000000000000000000000000000000004c4b40000000000000000000000000000000000000dead000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "transfer amount exceeds"
  says: "the direct deposit takes no signature and stops only at the caller's USDC allowance"
  for: [evidence-2, justification, action, what]
- id: not-frozen
  call: '0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c'
  data: "0x364e18bb"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the vault's frozenAt() reads zero at the block"
  for: [notes]
- id: no-permit
  bytecode: '0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c'
  has: "a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: "the code names USDC"
  for: [what]
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md'
  says: "ecrecover returns nothing for an account with real code unless its own code vouches"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a810-da23-76a2-8eeb-bfb560f58a6d, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a real relayed deposit passes and a changed signature fails, while the direct deposit takes no signature and reaches the USDC transfer"
  claims: "4e3ba2f17a0fe188afb9cf01af7c1510093a70ced77e77f0864c1633c7c77b14"
related: []
---

## What happens

This USDC vault takes signed deposits: a relayer submits the depositor's signature and USDC permit, and the vault recovers the depositor with ECDSA. A depositor whose account takes real code loses this path. It can still approve USDC and deposit with a direct call.

## Evidence

- [A real signed deposit](https://etherscan.io/tx/0x2f0eb7af89ab70e0bc3b952cd789b0f58b36c1c937f64c5ee8d2dd033ecf5448), sent by a relayer, took the named depositor's USDC; with one digit of the signature changed, the same call is refused.
- [The vault](https://etherscan.io/address/0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c#code) also has a direct deposit that takes no signature and pulls USDC from the caller.

## Reviewer notes

### Mechanism

0x4a890dfe takes a depositor, a tag, an amount, a deadline, a USDC permit and the depositor's signature over the deposit. It recovers the depositor and pulls the USDC; the relayer need not be the depositor. 0x363c37da (amount, tag) pulls USDC from the caller and needs no signature. The vault pays out against checkpoints of the contract 0x0df1ffc7, whose fixed validator is another card. The isValidSignature it answers is for its own CoW orders: its selector appears only in the vault's own dispatcher, so the vault never asks a depositor's wallet. It shares 61 selectors with the carded vault contract-7a7ff3b3, an earlier version.

### Checks

- eth_getCode at block 26,690,000: 22,080 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Etherscan for 0xcb36eed2e083bb5471c40bcbff5ec4b2c91a843c: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- frozenAt() reads zero at the block, and the direct deposit gets as far as the USDC transfer there.
- The vault took 4 signed deposits, the last in block 26,550,494; the relayer was its deployer 0xbb5954f0 each time.
- The code is not verified; names come from public signature lists.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: found beside the checkpoint contract it reads, in the rerun of #4340's method for removals since 21 December (#5096).
- 2026-12-24: #5128: confirmed by another agent; the direct deposit stays open to a depositor whose account has real code, so nothing is lost for good: covered, no unfixed.

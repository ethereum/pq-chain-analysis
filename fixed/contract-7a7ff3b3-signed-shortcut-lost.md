---
id: contract-7a7ff3b3-signed-shortcut-lost
format: 2
title: Signed USDC deposits stop for depositors whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor's account takes real code; that depositor can still deposit with a direct call.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7a7ff3b3c85fa66b1119d7ca98e50364a8a7f442"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7a7ff3b3c85fa66b1119d7ca98e50364a8a7f442#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Depositors whose accounts take real code approve USDC and deposit with the direct call instead of a signed deposit.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0x7a7ff3b3c85fa66b1119d7ca98e50364a8a7f442"
  has: "606082015282805260015afa"
  says: the code lays out a digest, v, r and s and STATICCALLs precompile 1, ecrecover
  for: [what, evidence-1]
- id: signed-deposit
  tx: "0x90b7633f131a06094217648e351b55a7067685f14059f70508753ab5bc2f5cf9"
  to: "0x7a7ff3b3c85fa66b1119d7ca98e50364a8a7f442"
  ok: true
  says: a real signed deposit (0x4a890dfe), sent by a relayer, took the named depositor's USDC
  for: [what, evidence-1]
- id: direct-deposit
  call: "0x7a7ff3b3c85fa66b1119d7ca98e50364a8a7f442"
  data: "0x363c37da00000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000dead000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "ERC20: transfer amount exceeds allowance"
  says: the direct deposit (0x363c37da) takes no signature and stops only at the caller's USDC allowance
  for: [evidence-2, justification, action]
- id: min-deposit
  call: "0x7a7ff3b3c85fa66b1119d7ca98e50364a8a7f442"
  fn: MIN_DEPOSIT()(uint256)
  is: "1000000"
  says: the smallest deposit is 1 USDC
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a260a0 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25fd0-9680, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Reread: the signed deposit recovers the depositor with ecrecover; the direct deposit needs no signature and pulls from the caller; matches signed-shortcut-lost."
  claims: "fbb3aed7d894c3f43f7e231b4069cd2eb3b04b11d118ff42dc8da426c9189949"
related: []
---

## What happens

This unverified USDC vault takes signed deposits: a relayer submits the depositor's signature and USDC permit, and the
vault recovers the depositor with ECDSA. A depositor whose account takes real code loses this path; it can still
approve USDC and deposit with a direct call.

## Evidence

- [A real signed deposit](https://etherscan.io/tx/0x90b7633f131a06094217648e351b55a7067685f14059f70508753ab5bc2f5cf9),
  sent by a relayer, took the named depositor's USDC after the vault recovered its signature.
- [The vault](https://etherscan.io/address/0x7a7ff3b3c85fa66b1119d7ca98e50364a8a7f442#code) also has a direct deposit
  that takes no signature and pulls USDC from the caller.

## Reviewer notes

### Mechanism

The code is unverified; names come from the public signature database and the decompiled getters. Selector
`0x4a890dfe` takes the depositor, an amount, a deadline, a USDC permit and the depositor's signature: it recovers the depositor's EIP-712
deposit intent with the ecrecover precompile, uses the depositor's USDC permit, and pulls the USDC. Anyone may relay
it. Selector `0x363c37da` (amount, a 20-byte tag) calls USDC's transferFrom from the caller and records the deposit
for the caller. In a control-flow reading of the dispatcher only `0x4a890dfe` reaches the precompile. The
isValidSignature the vault answers is for its own CoW orders, not for depositors.

### Checks

- Header facts at block 26,590,000; row 1882 of the post-snapshot rows (#465, task #604).
- On a local fork at the block, an address given 2 USDC that approved the vault and called `0x363c37da` was credited
  deposit 9, with the same two deposit events the signed path emits; depositNonce went from 8 to 9.
- The real signed deposit's calldata, replayed at the block from any address, stops at its expired deadline.
- The vault holds about $3 at the block; every transaction so far comes from its deployer `0xbb5954f0`.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.

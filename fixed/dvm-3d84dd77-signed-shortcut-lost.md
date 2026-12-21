---
id: dvm-3d84dd77-signed-shortcut-lost
format: 2
title: DODO pool LP permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an LP holder's account takes real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3d84dd779a7356c1ed167a1695866be0a0733aca"
  name: "DVM"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3d84dd779a7356c1ed167a1695866be0a0733aca#code
  proxy_of: "0x3a64ec3606ff7310e8fad6fcc008e39705fb496d"
  copies: 4
  family: "0xd98b8db1ed795980e27dd3e38c804224da509783e672a1ed9c881d665a209c44"
  upgradeable: "no"
  admin:
value:
  usd: 26
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: LP holders whose accounts take real code approve with a direct call instead of a permit signature.
evidence_level: source
checks:
- id: permit
  source: "0x3a64ec3606ff7310e8fad6fcc008e39705fb496d"
  file: DVM_flatten.sol
  lines: [1181, 1184]
  has: "address recoveredAddress = ecrecover(digest, v, r, s); require( recoveredAddress != address(0) && recoveredAddress == owner,"
  says: the LP permit requires ecrecover to return the holder
  for: [what, evidence-1]
- id: permit-foreign
  call: "0x3d84dd779a7356c1ed167a1695866be0a0733aca"
  data: "0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "DODO_DVM_LP: INVALID_SIGNATURE"
  says: a permit whose signature recovers anyone but the holder is refused
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x3a64ec3606ff7310e8fad6fcc008e39705fb496d"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the holder's account is never asked
  for: [evidence-1]
- id: approve-src
  source: "0x3a64ec3606ff7310e8fad6fcc008e39705fb496d"
  file: DVM_flatten.sol
  line: 1121
  has: "function approve(address spender, uint256 amount) public returns (bool) {"
  says: approve is the direct path
  for: [action]
- id: approve
  call: "0x3d84dd779a7356c1ed167a1695866be0a0733aca"
  data: "0x095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: approve sets the caller's own allowance without a signature
  for: [evidence-2, justification, action]
- id: supply
  call: "0x3d84dd779a7356c1ed167a1695866be0a0733aca"
  fn: totalSupply()(uint256)
  is: "30000000"
  says: 30 LP tokens are in circulation
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover to return the holder (DVM_flatten.sol 1181-1184) with no 1626ba7e; approve (1121) stays as the direct path."
  claims: "cfc5a1dc484e4675e886be2021dfb2407b2e4107ea452653607f88612d815285"
related: []
---

## What happens

This DODO vending-machine pool's LP token has a permit that lets a holder approve a spender with an ECDSA signature
instead of a transaction. A holder whose account takes real code can no longer sign one; it can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x3a64ec3606ff7310e8fad6fcc008e39705fb496d#code) requires ecrecover to return the holder; the code has no ERC-1271
  check.
- [The pool](https://etherscan.io/address/0x3d84dd779a7356c1ed167a1695866be0a0733aca#readContract) lets the holder call approve directly; 30 LP tokens are in
  circulation.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of DODO's DVM `0x3a64ec36`. permit (DVM_flatten.sol, lines 1162-1186) builds the
EIP-712 digest, recovers it with ecrecover (line 1181) and requires the holder (lines 1182-1185); approve (line 1121)
sets the caller's allowance directly. Under EIP-8151 a holder whose account has real code is not recovered, so only
its permits stop. Trading and liquidity calls take no signature.

### Checks

- Header facts at block 26,590,000; row 1207 of the post-snapshot rows (#465, task #604), family `0xd98b8db1`, 4 rows of the post-snapshot rows run this code.
- A permit with a foreign signature reverts DODO_DVM_LP: INVALID_SIGNATURE; approve from any address returns true.
- Rows 1209 (`0x4f5fc9154ed1c4e1d17cab3025952c8fb3a010df`) and 1206 (`0x3667743060eba89345b55223b798a6543b4cd41c`)
  of task #604 are clones of the same code.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).

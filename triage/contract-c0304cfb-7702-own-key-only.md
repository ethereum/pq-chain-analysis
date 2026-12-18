---
id: contract-c0304cfb-7702-own-key-only
format: 2
title: Balance-sweeper account stops working if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xc0304cfb46b94c98906bd7a22a008ed924ae7d19"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc0304cfb46b94c98906bd7a22a008ed924ae7d19#code
  proxy_of:
  copies: 162
  family: '0xbf48cc867146acf4d521d3b8d5bdf59649d700861a1cd8fb43a6b4dd4e666fd1'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xc0304cfb46b94c98906bd7a22a008ed924ae7d19'
  is: delegation
  target: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xc0304cfb46b94c98906bd7a22a008ed924ae7d19'
  is: 7
  says: 'the account''s transaction nonce is 7: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc0304cfb46b94c98906bd7a22a008ed924ae7d19'
  is: '323005002938274'
  says: 'the account holds 0.000323 ETH'
  for:
  - evidence-3
- id: entry
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: '636ba06be3'
  says: 'the code dispatches selector 0x6ba06be3'
  for:
  - what
- id: own
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: '5b1630810361062957'
  says: 'a masked value is subtracted from ADDRESS and the code jumps to 0x0629 unless they are equal'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pool
  bytecode: '0x000d4c8bd3fcf1d03535d14aa41e7ef560709627'
  has: 'd94e5264cb3af8b9255fff5af6cb89ade2f29e04'
  says: 'the code carries the pool address 0xd94e5264'
  for:
  - evidence-2
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: 'ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers'
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: 'an account with real code cannot send transactions'
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs unverified sweeper logic through an EIP-7702 delegation, which keeps working. Anyone may sweep its assets to a fixed pool, but only with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x000d4c8bd3fcf1d03535d14aa41e7ef560709627#code) compares the recovered signer of a sweep with the account's own address and reverts otherwise.
- Its [sweeps](https://etherscan.io/address/0x000d4c8bd3fcf1d03535d14aa41e7ef560709627#code) send assets to a fixed pool address written into the code.
- The [account](https://etherscan.io/address/0xc0304cfb46b94c98906bd7a22a008ed924ae7d19) delegates to this logic, has nonce 7 and holds 0.000323 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627 (unverified). The EIP-712 signed sweeps 0x6ba06be3 and 0x81d51aa9 recover the signer and compute ADDRESS minus it, reverting with 0x6d502bbf(address(this)) unless zero (pc 0x3e4-0x3e8). The runtime code has no CALLER opcode. Assets go to the constant pool 0xd94e5264cb3af8b9255fff5af6cb89ade2f29e04. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 162 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627)
- the delegate 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xc0304cfb46b94c98906bd7a22a008ed924ae7d19: not verified
- Sourcify/Blockscout/Routescan for 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read: AND ADDRESS SUB JUMPI at pc 0x3e4-0x3eb; no CALLER opcode in the runtime code.
- Ruled out: another key: the code reads no stored signer.
- Copies: 162 accounts delegate to 0x000d4c8bd3fcf1d03535d14aa41e7ef560709627 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The delegate's code is unverified; the reading rests on its bytecode, not on source.
- That no CALLER opcode exists was read by the scan; the bytes check above shows the comparison, not the absence.

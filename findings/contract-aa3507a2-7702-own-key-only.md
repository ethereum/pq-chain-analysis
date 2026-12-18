---
id: contract-aa3507a2-7702-own-key-only
format: 2
title: Signed-sweep account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xaa3507a27b73a6e1d2b32c0d144d65b9ab8e751f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xaa3507a27b73a6e1d2b32c0d144d65b9ab8e751f#code
  proxy_of:
  copies: 1
  family:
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xaa3507a27b73a6e1d2b32c0d144d65b9ab8e751f'
  is: delegation
  target: '0x7deb1f149b67d8ed251f903f4bd8b47425f66ed7'
  says: the account's code is an EIP-7702 delegation to the logic at 0x7deb1f14
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0xaa3507a27b73a6e1d2b32c0d144d65b9ab8e751f'
  is: 28
  says: 'the account''s transaction nonce is 28: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaa3507a27b73a6e1d2b32c0d144d65b9ab8e751f'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: entry1
  bytecode: '0x7deb1f149b67d8ed251f903f4bd8b47425f66ed7'
  has: 8063bb21f49a146100eb5780
  says: the dispatch of the logic's sweep entry 0xbb21f49a
  for:
  - evidence-1
  - what
- id: entry2
  bytecode: '0x7deb1f149b67d8ed251f903f4bd8b47425f66ed7'
  has: 8063ef30c75f1461010a57610060
  says: the dispatch of the logic's sweep entry 0xef30c75f
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0x7deb1f149b67d8ed251f903f4bd8b47425f66ed7'
  has: 5b6001600160a01b03891630146102e957604051631f211c83
  says: an address argument compared by EQ with ADDRESS, else revert with error 0x1f211c83
  for:
  - action
  - evidence-1
  - what
- id: own
  bytecode: '0x7deb1f149b67d8ed251f903f4bd8b47425f66ed7'
  has: 8a6001600160a01b0316816001600160a01b03161461049a57604051635cd5d23360e01b
  says: the recovered address compared by EQ with that argument, else revert with error 0x5cd5d233
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering an argument that must equal ADDRESS; checks ok at 26650000"
  claims: "f5cdf96210960cfbc38611e6c238d061cc734c686b2856a79fbe289b43812900"
related: []
---

## What happens

This account runs unverified sweep logic via an EIP-7702 delegation, which keeps working. Anyone may submit a sweep, but it runs only for the account itself, with a signature that recovers it. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x7deb1f149b67d8ed251f903f4bd8b47425f66ed7#code) runs a sweep only for the account itself, with a signature that recovers the account.
- The [account](https://etherscan.io/address/0xaa3507a27b73a6e1d2b32c0d144d65b9ab8e751f) delegates to this logic, has nonce 28 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x7deb1f149b67d8ed251f903f4bd8b47425f66ed7, a sweep delegate. Its sweep entries 0xbb21f49a and 0xef30c75f have no caller check: they require their account argument to equal ADDRESS (pc 0x2c0-0x2d0, else error 0x1f211c83), ecrecover a digest over the stored sweepNonce (STATICCALL pc 0x44d) and require the result to equal that argument (pc 0x469-0x481, else error 0x5cd5d233), then bump sweepNonce (SSTORE pc 0x4a9) and move the funds (CALL pc 0x50c). The other entries are views (implementation, sweepNonce); the fallback reverts. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x7deb1f149b67d8ed251f903f4bd8b47425f66ed7)
- the delegate 0x7deb1f149b67d8ed251f903f4bd8b47425f66ed7 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xaa3507a27b73a6e1d2b32c0d144d65b9ab8e751f: not verified
- Sourcify/Blockscout/Routescan for 0x7deb1f149b67d8ed251f903f4bd8b47425f66ed7: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): four dispatched selectors; the account check, the recovery and the comparison. Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the code has no CALLER opcode and its only storage is the sweep nonce.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering an argument that must equal ADDRESS. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.

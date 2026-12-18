---
id: contract-a46766ca-7702-own-key-only
format: 2
title: Proposer-call account stops working if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xa46766caf6d23bbf173720ee6874abc21c7caf4f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa46766caf6d23bbf173720ee6874abc21c7caf4f#code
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
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xa46766caf6d23bbf173720ee6874abc21c7caf4f'
  is: delegation
  target: '0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xa46766caf6d23bbf173720ee6874abc21c7caf4f'
  is: 10
  says: 'the account''s transaction nonce is 10: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa46766caf6d23bbf173720ee6874abc21c7caf4f'
  is: '3268508171000'
  says: 'the account holds 0.00000327 ETH'
  for:
  - evidence-3
- id: entry
  selector: '0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  fn: call(address,bytes,uint256)
  says: 'the code dispatches call(address,bytes,uint256)'
  for:
  - what
- id: own
  bytecode: '0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  has: '5f51306001600160a01b039091160361069257'
  says: 'the recovered address is subtracted from ADDRESS, both masked, and the code jumps to 0x0692 unless equal'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  bytecode: '0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  has: '337f0000000000000000000000009ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  says: 'CALLER is compared with the constant 0x9ccc2f3e'
  for:
  - action
  - evidence-2
  - what
- id: self
  bytecode: '0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f'
  has: '5b503330141561058e56'
  says: 'CALLER is compared with ADDRESS'
  for:
  - action
  - evidence-2
  - what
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

This account runs unverified proposer-call logic through an EIP-7702 delegation, which keeps working. A fixed relay or the account may call it, and the signature must recover the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f#code) compares the recovered signer with the account's own address and reverts otherwise.
- Its [entry](https://etherscan.io/address/0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f#code) answers only a fixed relay contract or the account's own call.
- The [account](https://etherscan.io/address/0xa46766caf6d23bbf173720ee6874abc21c7caf4f) delegates to this logic, has nonce 10 and holds 0.00000327 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f (unverified). call(address,bytes,uint256) (0x4ae00041) reverts unless CALLER is the immutable PROPOSER_MULTICALL 0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 or ADDRESS (pc 0x55c-0x6d6); the signature is recovered (ecrecover at 0x620) and must equal ADDRESS (pc 0x628-0x634). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f)
- the delegate 0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xa46766caf6d23bbf173720ee6874abc21c7caf4f: not verified
- Sourcify/Blockscout/Routescan for 0x577a5a5a2a4d577b5d34a765a7fc9ee64e1d847f: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read: caller gate at pc 0x55c-0x58d and 0x6d4-0x6d6; ecrecover at 0x620; signer check at 0x628-0x638.
- Ruled out: another key: the relay only submits.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The delegate's code is unverified; the reading rests on its bytecode, not on source.

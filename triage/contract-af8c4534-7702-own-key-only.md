---
id: contract-af8c4534-7702-own-key-only
format: 2
title: Batch account stops working if it takes its logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xaf8c45345e79da97dd41db5fe04d13ad4beb1640"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xaf8c45345e79da97dd41db5fe04d13ad4beb1640#code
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
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  is: delegation
  target: '0xbcf835448ac37c4e5de6707d18c3634ae7f39894'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0xbcf83544'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xaf8c45345e79da97dd41db5fe04d13ad4beb1640'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0xbcf835448ac37c4e5de6707d18c3634ae7f39894'
  has: 306001600160a01b031661015b828686610289565b6001600160a01b03161461018257604051635cd5d233
  says: 'ADDRESS is pushed, the recovery helper runs, and the masked result must equal ADDRESS, else the call reverts with custom error 0x5cd5d233'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed
  selector: '0xbcf835448ac37c4e5de6707d18c3634ae7f39894'
  fn: 'execute((address,uint256,bytes)[],bytes)'
  says: the logic has a signed batch execute
  for:
  - evidence-1
- id: self
  bytecode: '0xbcf835448ac37c4e5de6707d18c3634ae7f39894'
  has: 3330146100af576040516314e1dbf760e1
  says: 'CALLER ADDRESS EQ, else a revert with a custom error: the unsigned batch continues only when the caller is the account itself'
  for:
  - action
  - evidence-2
  - what
- id: exec
  selector: '0xbcf835448ac37c4e5de6707d18c3634ae7f39894'
  fn: 'execute((address,uint256,bytes)[])'
  says: the logic has an unsigned batch execute
  for:
  - evidence-2
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: an account with real code cannot send transactions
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

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A batch runs only when the account calls itself or signs it with its own key. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [account's logic](https://etherscan.io/address/0xbcf835448ac37c4e5de6707d18c3634ae7f39894#code) runs a signed batch only when the signature recovers the account itself.
- Its [unsigned batch call](https://etherscan.io/address/0xbcf835448ac37c4e5de6707d18c3634ae7f39894#code) refuses any caller but the account itself.
- The [account](https://etherscan.io/address/0xaf8c45345e79da97dd41db5fe04d13ad4beb1640) delegates to this logic, has nonce 2 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0xbcf835448ac37c4e5de6707d18c3634ae7f39894 (1,752 bytes). The dispatcher has three selectors: execute((address,uint256,bytes)[]) (0x3f707e6b), execute((address,uint256,bytes)[],bytes) (0x6171d1c9) and nonce() (0xaffed0e0, slot 0). The unsigned execute requires CALLER == ADDRESS (offset 0x90). The signed execute hashes the nonce and calls as an Ethereum signed message, recovers it with precompile 1 (offset 0x311, all gas), requires the result to equal ADDRESS (offsets 0x147-0x169, else custom error 0x5cd5d233) and stores the next nonce (offset 0x18a). There is no stored key, owner, module or isValidSignature. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xbcf835448ac37c4e5de6707d18c3634ae7f39894)
- the delegate 0xbcf835448ac37c4e5de6707d18c3634ae7f39894 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xaf8c45345e79da97dd41db5fe04d13ad4beb1640: not verified
- Sourcify/Blockscout/Routescan for 0xbcf835448ac37c4e5de6707d18c3634ae7f39894: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another key or owner: the only storage is the nonce in slot 0, and the only recovery is compared with ADDRESS.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (offset 0x310).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.

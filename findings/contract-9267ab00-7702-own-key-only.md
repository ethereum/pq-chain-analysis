---
id: contract-9267ab00-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68#code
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
  code: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  is: delegation
  target: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  is: 128
  says: 'the account''s transaction nonce is 128: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel
  bytecode: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  has: 63b0b49641
  says: the code pushes selector 0xb0b49641, the signed batch entry
  for:
  - what
- id: own
  bytecode: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146106f057
  says: ADDRESS is compared for equality with the recovered signer; only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-self
  bytecode: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  has: 63353e6aec
  says: the code pushes selector 0x353e6aec, the unsigned batch entry
  for:
  - evidence-2
- id: self
  bytecode: '0x605eabda2e627021bc08d0f2e48eb3b775eee836'
  has: 5b3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461030857
  says: ADDRESS is compared for equality with CALLER; only equality goes on
  for:
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS; checks ok at 26650000"
  claims: "b10d85fe0dd8135817ca2cfdb675d3c3e1229482326453dc5edc5c03108fc2ce"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A relayer runs a batch only with a signature recovering the account itself, or the account calls itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0x605eabda2e627021bc08d0f2e48eb3b775eee836#code) runs a signed batch only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0x605eabda2e627021bc08d0f2e48eb3b775eee836#code) runs an unsigned batch only when the account calls itself.
- The [account](https://etherscan.io/address/0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68) delegates to this logic, has nonce 128 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x605eabda2e627021bc08d0f2e48eb3b775eee836 (no verified source). 0xb0b49641(calls, signature) takes a 65-byte signature with s at most n/2, recovers the signer with the ecrecover precompile (0xb8e) and reverts "Invalid signature" unless it equals ADDRESS (0x683-0x6a5). 0x353e6aec runs a batch only when CALLER equals ADDRESS (0x29b-0x2cd). A stored owner in slot 0 gates only changeOwner(address) (0xa6f9dae1, 0x399); the code also names a fixed recipient 0x461f3851332a07408d08a75a65439cccc4a2e2f7. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x605eabda2e627021bc08d0f2e48eb3b775eee836)
- the delegate 0x605eabda2e627021bc08d0f2e48eb3b775eee836 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x9267ab00242ae21acb987ee7c8d3a1522c1d8b68: not verified
- Sourcify/Blockscout/Routescan for 0x605eabda2e627021bc08d0f2e48eb3b775eee836: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the comparison with ADDRESS (0x683), the self-call gate (0x29b-0x2cd) and the owner gate on changeOwner (0x399).
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account) or CALLER == ADDRESS. The slot-0 owner gates only changeOwner (0xa6f9dae1), whose only write is slot 0. The fallback sends ETH to the fixed 0x461f3851332a07408d08a75a65439cccc4a2e2f7 (pc 0x1e6) for any caller; it needs no key and grants none. As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.

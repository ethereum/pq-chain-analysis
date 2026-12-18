---
id: contract-9823cf0d-7702-own-key-only
format: 2
title: Account's signed calls stop if it takes this logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x9823cf0d14c6acd58aa8ed1188387985666da454"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9823cf0d14c6acd58aa8ed1188387985666da454#code
  proxy_of:
  copies: 200
  family: '0xb85c9f14978fd950458a0a2eaf9d7eec582a317bf6e766e9868a25689fe3ea1a'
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
  code: '0x9823cf0d14c6acd58aa8ed1188387985666da454'
  is: delegation
  target: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0x9823cf0d14c6acd58aa8ed1188387985666da454'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9823cf0d14c6acd58aa8ed1188387985666da454'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel-a
  bytecode: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  has: 630e72e0f7
  says: the code pushes selector 0x0e72e0f7, a signed entry
  for:
  - what
- id: sel-b
  bytecode: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  has: 63407a6153
  says: the code pushes selector 0x407a6153, a signed entry
  for:
  - what
- id: own
  bytecode: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461025257
  says: ADDRESS is compared for equality with the recovered signer; only equality goes on
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-b
  bytecode: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461051457
  says: ADDRESS is compared for equality with the recovered signer on the second entry
  for:
  - evidence-1
  - what
- id: sel-1271
  selector: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  fn: isValidSignature(bytes32,bytes)
  says: the ERC-1271 function is in the code
  for:
  - evidence-2
- id: own-1271
  bytecode: '0x0518f137d60dd867e57cab0b5e6fab424e800ed5'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146103df57
  says: ADDRESS is compared for equality with the recovered signer in the ERC-1271 path
  for:
  - evidence-2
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
reviews: []
related: []
---

## What happens

This account runs unverified signed-call logic through an EIP-7702 delegation, which keeps working. Its calls and ERC-1271 answers need a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0x0518f137d60dd867e57cab0b5e6fab424e800ed5#code) runs a signed call, and answers ERC-1271, only when the signature recovers the address it runs at.
- The [same code](https://etherscan.io/address/0x0518f137d60dd867e57cab0b5e6fab424e800ed5#code) has the ERC-1271 check, which also accepts only the account's own key.
- The [account](https://etherscan.io/address/0x9823cf0d14c6acd58aa8ed1188387985666da454) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x0518f137d60dd867e57cab0b5e6fab424e800ed5 (no verified source). Both execute paths (0x0e72e0f7, 0x407a6153) require TIMESTAMP below a deadline, hash chainid, CALLER and the arguments, recover the signer and go on only when it equals ADDRESS (0x1e5, 0x4a7). isValidSignature recovers with ecrecover (0x388) and compares with ADDRESS (0x3a4). The code has no storage; replay is limited to the same caller before the deadline. No stored key, owner or other ERC-1271 signer was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 200 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x0518f137d60dd867e57cab0b5e6fab424e800ed5)
- the delegate 0x0518f137d60dd867e57cab0b5e6fab424e800ed5 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x9823cf0d14c6acd58aa8ed1188387985666da454: not verified
- Sourcify/Blockscout/Routescan for 0x0518f137d60dd867e57cab0b5e6fab424e800ed5: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the comparisons with ADDRESS (0x1e5, 0x4a7, 0x3a4).
- Copies: 200 accounts delegate to 0x0518f137d60dd867e57cab0b5e6fab424e800ed5 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.

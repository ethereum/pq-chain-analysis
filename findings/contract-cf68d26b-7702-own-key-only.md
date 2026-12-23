---
id: contract-cf68d26b-7702-own-key-only
format: 2
title: Signed-order account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xcf68d26bbb48b3a59e126e36aebadf9f6db22d5d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcf68d26bbb48b3a59e126e36aebadf9f6db22d5d#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 10
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xcf68d26bbb48b3a59e126e36aebadf9f6db22d5d'
  is: delegation
  target: '0x679fdf8f898b987ecf16f9bb5be2bc44f4b3d433'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xcf68d26bbb48b3a59e126e36aebadf9f6db22d5d'
  is: 46
  says: 'the account''s transaction nonce is 46: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcf68d26bbb48b3a59e126e36aebadf9f6db22d5d'
  is: '3854833360614338'
  says: 'the account holds 0.00385 ETH'
  for:
  - evidence-3
- id: entry
  selector: '0x679fdf8f898b987ecf16f9bb5be2bc44f4b3d433'
  fn: execute(bytes,bytes,string)
  says: 'the code dispatches execute(bytes,bytes,string)'
  for:
  - what
- id: addr
  bytecode: '0x679fdf8f898b987ecf16f9bb5be2bc44f4b3d433'
  has: '5b30936001600160a01b0393610e22'
  says: 'the code pushes ADDRESS, masked to 160 bits, before recovering the order''s signer'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own
  bytecode: '0x679fdf8f898b987ecf16f9bb5be2bc44f4b3d433'
  has: '5b1614610cab565b'
  says: 'a masked value is compared for equality (AND EQ) and passed to the check at 0x0cab'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  bytecode: '0x679fdf8f898b987ecf16f9bb5be2bc44f4b3d433'
  has: '6100bd30331461088956'
  says: 'a path compares ADDRESS with CALLER and passes the result to the check at 0x0889'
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
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addr, own and self checks hold; bytecode shows 6 selectors, the fee transfer 0x12704dcb gated by ADDRESS CALLER EQ at 0xb6, the other three views returning constants or data"
  claims: "1e2d05cda4e3ae34fc5e354303a9ef20d35eac308ff2a715f97245c0c3dbc052"
related: []
---

## What happens

This account runs unverified signed-order logic through an EIP-7702 delegation, which keeps working. A paymaster submits an order only on a signature recovering the account itself; fees need its own call. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [logic's code](https://etherscan.io/address/0x679fdf8f898b987ecf16f9bb5be2bc44f4b3d433#code) compares the recovered signer of an order with the account's own address.
- Its [fee transfer](https://etherscan.io/address/0x679fdf8f898b987ecf16f9bb5be2bc44f4b3d433#code) runs only when the account calls itself.
- The [account](https://etherscan.io/address/0xcf68d26bbb48b3a59e126e36aebadf9f6db22d5d) delegates to this logic, has nonce 46 and holds 0.00385 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x679fdf8f898b987ecf16f9bb5be2bc44f4b3d433 (unverified). execute(bytes,bytes,string) (0x87469b3d) must be sent by a paymaster that a registry authorises (STATICCALL at pc 0x61b checks CALLER, the paymaster, not the signer), rejects a used order, builds an eth-signed digest over the order index, data and address(this), and requires the recovered signer to equal ADDRESS (pc 0xe0c-0xe2b, else "Invalid signature"). It then marks the order used and runs the signed order as a CALL to ADDRESS itself (pc 0xe46), which is how it reaches the two value-moving entries: the fee transfer 0x12704dcb (pc 0xb6) and 0xe94af684 (pc 0x75d) each require CALLER == ADDRESS. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x679fdf8f898b987ecf16f9bb5be2bc44f4b3d433)
- the delegate 0x679fdf8f898b987ecf16f9bb5be2bc44f4b3d433 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xcf68d26bbb48b3a59e126e36aebadf9f6db22d5d: not verified
- Sourcify/Blockscout/Routescan for 0x679fdf8f898b987ecf16f9bb5be2bc44f4b3d433: not verified
- value at block 26,650,000: 0.00 ETH + 3 priced tokens = $10
- Bytecode read: ADDRESS at pc 0xe0c, AND EQ at 0xe29-0xe2a; ADDRESS CALLER EQ at 0xb6 and 0x75d.
- Ruled out: another key: the paymaster registry only gates who submits.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: execute runs the order as a call to the account itself.

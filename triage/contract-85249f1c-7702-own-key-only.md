---
id: contract-85249f1c-7702-own-key-only
format: 2
title: Gateway-action account stops working if it takes its logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x85249f1c42eee9db1388ef38fe55215113b6a80d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x85249f1c42eee9db1388ef38fe55215113b6a80d#code
  proxy_of:
  copies: 2
  family: '0x0e132d2fcd521dd1972eb121cb8dbb00ba5e19d9a79af53681bc1ef7f6021415'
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
  code: '0x85249f1c42eee9db1388ef38fe55215113b6a80d'
  is: delegation
  target: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x827af3ab'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0x85249f1c42eee9db1388ef38fe55215113b6a80d'
  is: 2
  says: 'the account''s transaction nonce is 2: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x85249f1c42eee9db1388ef38fe55215113b6a80d'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  has: 5b306001600160a01b039091160361063657
  says: the masked recovered address is subtracted from ADDRESS; a difference jumps away from the action path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own2
  bytecode: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  has: 5b306001600160a01b039091160361093557
  says: a second action entry makes the same comparison with ADDRESS
  for:
  - evidence-1
  - what
- id: own-1271
  bytecode: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  has: 5b6001600160a01b03163003610a83576020630b135d3f60e11b
  says: 'isValidSignature returns the ERC-1271 magic value only when the recovered address equals ADDRESS'
  for:
  - evidence-1
- id: rec
  bytecode: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  has: 5b5f526020604060805f60015afa
  says: precompile 1 (ecrecover) is called with all gas
  for:
  - evidence-1
- id: gw1
  bytecode: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  has: 7f000000000000000000000000e25248607f3da5dc018ba14c07a21fea743e89406001600160a01b0316330361075a57
  says: CALLER is compared with the immutable address 0xe25248607f3da5dc018ba14c07a21fea743e8940; a difference jumps to a revert
  for:
  - evidence-2
- id: gw2
  bytecode: '0x827af3ab938563e962816f7ad200bfa751a8800a'
  has: 7f000000000000000000000000e25248607f3da5dc018ba14c07a21fea743e89406001600160a01b0316330361098c
  says: the second action entry makes the same caller check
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
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: refuted
  note: "not affected: the second path of cb1ba796 skips the account's key. When a field of the call is non-zero (pc 0x20e) the code checks only that CALLER is the gateway 0xe25248607f3da5dc018ba14c07a21fea743e8940, takes a status of 3 or more from 0xff5a9078bb0e09c1d0e75202f4d4d7101e58dd53 and a true answer from 0x4d3724274ad585f5e5f64954b4d50027b2a5d117, then DELEGATECALLs the target named in the call (pc 0x30f) with no signature recovered: authority kept outside the account's key, as in #3531"
related: []
---

## What happens

This account runs unverified action logic through an EIP-7702 delegation, which keeps working. A fixed gateway submits actions, but each needs a signature from the account's own key. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [account's logic](https://etherscan.io/address/0x827af3ab938563e962816f7ad200bfa751a8800a#code) runs a gateway action, and answers isValidSignature, only when the signature recovers the account itself.
- Its [action functions](https://etherscan.io/address/0x827af3ab938563e962816f7ad200bfa751a8800a#code) accept only a fixed gateway address as caller; the gateway cannot sign for the account.
- The [account](https://etherscan.io/address/0x85249f1c42eee9db1388ef38fe55215113b6a80d) delegates to this logic, has nonce 2 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x827af3ab938563e962816f7ad200bfa751a8800a (3,655 bytes). Two action entries, 0xa867903d and 0xcb1ba796, require CALLER to be the immutable gateway 0xe25248607f3da5dc018ba14c07a21fea743e8940 (offsets 0xdb-0x10a, 0x782-0x7ae), then require an EIP-712 signature, recovered by helper 0x0c9b with precompile 1 (offset 0xcd6, all gas), to equal ADDRESS (offsets 0x595-0x5a5, 0x899-0x8a9). An action then runs by DELEGATECALL (offset 0x30f) into code found through immutable manager addresses (0x4d372427..., 0xff5a9078...). isValidSignature compares with ADDRESS (offsets 0xa56-0xa65). No stored key, owner or module can sign; the gateway only submits. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x827af3ab938563e962816f7ad200bfa751a8800a)
- the delegate 0x827af3ab938563e962816f7ad200bfa751a8800a is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x85249f1c42eee9db1388ef38fe55215113b6a80d: not verified
- Sourcify/Blockscout/Routescan for 0x827af3ab938563e962816f7ad200bfa751a8800a: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the gateway acting alone: it passes the caller check but not the signature check.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (offset 0xcd5).
- Copies: 2 accounts delegate to 0x827af3ab938563e962816f7ad200bfa751a8800a at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: refuted on a second reading (#3551): cb1ba796 has a path that delegatecalls without the account's signature.

### Questions

- Removal waits for a second reader of another model family (#3551): a second path of cb1ba796 delegatecalls a target from the call without recovering the account's signature, on the gateway's call and the manager's status.
- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The gateway and the manager contracts (0xe2524860..., 0x4d372427..., 0xff5a9078...) are unverified and were not read; what the delegatecalled action code can do, and whether the manager's code can change what a signed action does, was not checked.

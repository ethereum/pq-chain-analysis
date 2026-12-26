---
id: contract-abf14aa0-7702-own-key-only
format: 2
title: Token-sweep account stops working if it takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xabf14aa0839af6e47b2205f34f0a5f5438f739bf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xabf14aa0839af6e47b2205f34f0a5f5438f739bf#code
  proxy_of:
  copies: 2
  family: '0x47c548d0056c49e530cdbc355f43568a03f093f760a51d357489c1f4dc129fc5'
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
  code: '0xabf14aa0839af6e47b2205f34f0a5f5438f739bf'
  is: delegation
  target: '0xdea763896588555170971c6677476b1bd29ee14b'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0xdea76389'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0xabf14aa0839af6e47b2205f34f0a5f5438f739bf'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xabf14aa0839af6e47b2205f34f0a5f5438f739bf'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0xdea763896588555170971c6677476b1bd29ee14b'
  has: 309060019060a0016020604051602081039080840390855afa15801561011a573d6000803e3d6000fd5b505050602060405103516001600160a01b03161461016a5760405162461bcd60e51b815260206004820152600d60248201526c626164207369676e6174757265
  says: ecrecover's result must equal ADDRESS, else the call reverts with 'bad signature'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel
  bytecode: '0xdea763896588555170971c6677476b1bd29ee14b'
  has: 632d3a72c01461002057
  says: the dispatcher routes selector 0x2d3a72c0
  for:
  - evidence-2
- id: no1271
  selector: '0xdea763896588555170971c6677476b1bd29ee14b'
  fn: 'isValidSignature(bytes32,bytes)'
  absent: true
  says: the logic has no ERC-1271 isValidSignature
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
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "d1cc1ed474feca4dd6426c6fd7bbb8813cc9e73e584d7ea11221b1319f24fa06"
related: []
---

## What happens

This account runs unverified token-sweep logic through an EIP-7702 delegation, which keeps working. Anyone may submit a sweep, but it runs only with a signature from the account's own key. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [account's logic](https://etherscan.io/address/0xdea763896588555170971c6677476b1bd29ee14b#code) sweeps a token only when the signature recovers the account itself, else it reverts 'bad signature'.
- Its only [function](https://etherscan.io/address/0xdea763896588555170971c6677476b1bd29ee14b#code) is that signed sweep; there is no owner, other key or ERC-1271 answer.
- The [account](https://etherscan.io/address/0xabf14aa0839af6e47b2205f34f0a5f5438f739bf) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0xdea763896588555170971c6677476b1bd29ee14b (1,131 bytes). The dispatcher has one function, 0x2d3a72c0(token, to, deadline, v, r, s); any other call stops. It checks the deadline against TIMESTAMP, hashes the request with ADDRESS, recovers it with precompile 1 (offset 0x109, all gas) and requires the result to equal ADDRESS (offsets 0xf1-0x132, else 'bad signature'); it then transfers the account's whole balance of the token to the signed recipient. The code has no SLOAD, SSTORE or CALLER, so no stored key, owner or module exists. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xdea763896588555170971c6677476b1bd29ee14b)
- the delegate 0xdea763896588555170971c6677476b1bd29ee14b is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xabf14aa0839af6e47b2205f34f0a5f5438f739bf: not verified
- Sourcify/Blockscout/Routescan for 0xdea763896588555170971c6677476b1bd29ee14b: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another key or owner: the single recovery is compared with ADDRESS, and the code reads no storage.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (offset 0x108).
- Copies: 2 accounts delegate to 0xdea763896588555170971c6677476b1bd29ee14b at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 2, every account on the delegate at block 26,650,000 (#3670).

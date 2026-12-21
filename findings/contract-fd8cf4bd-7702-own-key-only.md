---
id: contract-fd8cf4bd-7702-own-key-only
format: 2
title: Signed-execute account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xfd8cf4bd8d6419f17d4a7c57189738dde22d86ec"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xfd8cf4bd8d6419f17d4a7c57189738dde22d86ec#code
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
  code: '0xfd8cf4bd8d6419f17d4a7c57189738dde22d86ec'
  is: delegation
  target: '0xab99993e740b75da7d914ff558f7bbc4ac5b90d2'
  says: 'the account''s code is an EIP-7702 delegation to this logic'
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xfd8cf4bd8d6419f17d4a7c57189738dde22d86ec'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfd8cf4bd8d6419f17d4a7c57189738dde22d86ec'
  is: '0'
  says: 'the account holds no ETH'
  for:
  - evidence-3
- id: entry
  selector: '0xab99993e740b75da7d914ff558f7bbc4ac5b90d2'
  fn: execute(address,uint256,bytes,bytes)
  says: 'the code dispatches execute(address,uint256,bytes,bytes)'
  for:
  - evidence-2
  - what
- id: own
  bytecode: '0xab99993e740b75da7d914ff558f7bbc4ac5b90d2'
  has: '306001600160a01b031661022b82888861036f565b6001600160a01b03161461027057'
  says: 'ADDRESS is pushed, the signer is recovered, and the two are compared for equality before the code goes on'
  for:
  - action
  - evidence-1
  - justification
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
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "e4b4ae0747a0d865d843b616f0dc0503a83a85d6d42bae2bd1bc342c27b7a3a5"
related: []
---

## What happens

This account runs unverified signed-execute logic through an EIP-7702 delegation, which keeps working. Its one execute path runs only with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so it could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0xab99993e740b75da7d914ff558f7bbc4ac5b90d2#code) compares the recovered signer with the account's own address and reverts otherwise.
- The [logic](https://etherscan.io/address/0xab99993e740b75da7d914ff558f7bbc4ac5b90d2#code) takes the signature as an argument of execute and checks it before the call runs.
- The [account](https://etherscan.io/address/0xfd8cf4bd8d6419f17d4a7c57189738dde22d86ec) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0xab99993e740b75da7d914ff558f7bbc4ac5b90d2 (unverified). execute(address,uint256,bytes,bytes) (0xda0980c7) hashes (nonce, to, value, data) with chain id and ADDRESS (pc 0x111-0x131), recovers the signer and requires it to equal ADDRESS (pc 0x217-0x235, else "bad sig"), then increments the namespaced nonce (pc 0x296). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act through this logic. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xab99993e740b75da7d914ff558f7bbc4ac5b90d2)
- the delegate 0xab99993e740b75da7d914ff558f7bbc4ac5b90d2 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xfd8cf4bd8d6419f17d4a7c57189738dde22d86ec: not verified
- Sourcify/Blockscout/Routescan for 0xab99993e740b75da7d914ff558f7bbc4ac5b90d2: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read: ADDRESS at pc 0x217, recover at 0x36f, EQ at 0x235.
- Ruled out: another key: the only storage is the nonce.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.

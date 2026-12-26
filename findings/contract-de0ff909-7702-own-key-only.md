---
id: contract-de0ff909-7702-own-key-only
format: 2
title: Account's signed intents stop if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xde0ff909dd702436ebf313c6a76a74520f294508"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xde0ff909dd702436ebf313c6a76a74520f294508#code
  proxy_of:
  copies: 3
  family: '0x35d15258ce7e47f7bb4d95e4160462e78940f0d5efd18ca6a7abdfa2f7297b22'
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
  code: '0xde0ff909dd702436ebf313c6a76a74520f294508'
  is: delegation
  target: '0x9205d3dcdd475f82dfe36c74855144265b294f13'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xde0ff909dd702436ebf313c6a76a74520f294508'
  is: 272
  says: 'the account''s transaction nonce is 272: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xde0ff909dd702436ebf313c6a76a74520f294508'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: sel
  bytecode: '0x9205d3dcdd475f82dfe36c74855144265b294f13'
  has: 63e823cb41
  says: the code pushes selector 0xe823cb41, the account-side intent entry
  for:
  - what
- id: acct
  bytecode: '0x9205d3dcdd475f82dfe36c74855144265b294f13'
  has: 6001600160a01b036109c083610e24565b16301415
  says: a masked value read by a helper is compared for equality with ADDRESS
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x9205d3dcdd475f82dfe36c74855144265b294f13'
  has: 5b6001600160a01b036101bc83610e24565b166001600160a01b03909116036108c057
  says: the masked recovered signer is subtracted from the same helper's value; a non-zero result jumps away
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x9205d3dcdd475f82dfe36c74855144265b294f13'
  has: 0152606082015282805260015afa15610c9557
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: coord
  bytecode: '0x9205d3dcdd475f82dfe36c74855144265b294f13'
  has: 7f0000000000000000000000009205d3dcdd475f82dfe36c74855144265b294f136001600160a01b0316913383
  says: the code compares CALLER with its own deployment address 0x9205d3dc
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
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs the router path: the account answers only the logic's own address, which calls it only after the recovered signer equals it; checks ok at 26650000"
  claims: "6838f9c6208bd15c4f770b4d27a91a9526a41a47eab60410c91b569afd6038fd"
related: []
---

## What happens

This account runs unverified signed-intent logic through an EIP-7702 delegation, which keeps working. Its coordinator runs an intent at the account only with a signature recovering the account itself. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [logic's code](https://etherscan.io/address/0x9205d3dcdd475f82dfe36c74855144265b294f13#code) runs a signed intent only when the signature recovers the intent's account, which must be the address it runs at.
- The [same code](https://etherscan.io/address/0x9205d3dcdd475f82dfe36c74855144265b294f13#code) takes an intent at the account only from its own deployment address, the coordinator.
- The [account](https://etherscan.io/address/0xde0ff909dd702436ebf313c6a76a74520f294508) delegates to this logic, has nonce 272 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to logic 0x9205d3dcdd475f82dfe36c74855144265b294f13 (no verified source). The account-side entry 0xe823cb41 reverts 0x271a26f1 unless CALLER is the immutable deployment address 0x9205d3dc (0xe8-0x115), the intent's account field equals ADDRESS (0x9ae-0x9c3) and CHAINID is 1. It then recovers the signature (helper 0x141f, ecrecover with all remaining gas at 0x15c9) and reverts unless the signer equals that account field (0x1ab-0x1ca). The coordinator entry 0x8c6b8831 on the deployment address forwards signed intents. Per-intent replay flags are stored (0x23d, 0x254). No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending. 3 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x9205d3dcdd475f82dfe36c74855144265b294f13)
- the delegate 0x9205d3dcdd475f82dfe36c74855144265b294f13 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xde0ff909dd702436ebf313c6a76a74520f294508: not verified
- Sourcify/Blockscout/Routescan for 0x9205d3dcdd475f82dfe36c74855144265b294f13: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan getsourcecode for the delegate: no verified source.
- Read from the disassembly: the coordinator gate (0xe8-0x115), the account field against ADDRESS (0x9b0-0x9c4), the recovery (0x15c9) and the signer against the account field (0x1ab-0x1ca).
- Copies: 3 accounts delegate to 0x9205d3dcdd475f82dfe36c74855144265b294f13 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs on the account's side CALLER == the deployment, together with a signature recovering the intent's account field, the same calldata word that must equal ADDRESS. As real code the account fails the 0xef0100 check, recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
- 2026-12-24: copies stay 3, every account on the delegate at block 26,650,000 (#3670).

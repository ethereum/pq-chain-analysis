---
id: contract-e103ee43-7702-own-key-only
format: 2
title: Signed-sweep account stops working if it takes its logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xe103ee43e9cf1da1477991d00bba2146241d33b3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe103ee43e9cf1da1477991d00bba2146241d33b3#code
  proxy_of:
  copies: 2
  family: '0x44853dbfcc2bc0146ee75b579d5369a74612ec5c24b7e699b2d3fe4e168d18a5'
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
  code: '0xe103ee43e9cf1da1477991d00bba2146241d33b3'
  is: delegation
  target: '0x3884358d8669f795496685118335e8e98744c049'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x3884358d'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0xe103ee43e9cf1da1477991d00bba2146241d33b3'
  is: 7
  says: 'the account''s transaction nonce is 7: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe103ee43e9cf1da1477991d00bba2146241d33b3'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x3884358d8669f795496685118335e8e98744c049'
  has: 6001600160a01b0381161580159061058e57506001600160a01b03811630145b6105c35760405162461bcd60e51b815260206004820152600660248201526539b4b3b732b960d11b
  says: 'the recovered address must be non-zero and, masked, equal ADDRESS, else the call reverts ''signer'''
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x3884358d8669f795496685118335e8e98744c049'
  has: 855afa158015610561573d5f5f3e3d5ffd
  says: the recovery STATICCALL forwards all gas
  for:
  - evidence-1
- id: sweep
  selector: '0x3884358d8669f795496685118335e8e98744c049'
  fn: 'sweep(address,address,uint256,uint256,bytes)'
  says: the logic has the signed sweep
  for:
  - evidence-1
  - evidence-2
- id: batch
  bytecode: '0x3884358d8669f795496685118335e8e98744c049'
  has: 63870564b61461005757
  says: the dispatcher routes the batch selector 0x870564b6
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

This account runs unverified sweep logic through an EIP-7702 delegation, which keeps working. Anyone may submit a sweep, but it runs only with a signature from the account's own key. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [account's logic](https://etherscan.io/address/0x3884358d8669f795496685118335e8e98744c049#code) sweeps only when the signature recovers the account itself, else it reverts 'signer'.
- Its [batch sweep](https://etherscan.io/address/0x3884358d8669f795496685118335e8e98744c049#code) only calls the same signed sweep on the account; the logic has no owner or other key.
- The [account](https://etherscan.io/address/0xe103ee43e9cf1da1477991d00bba2146241d33b3) delegates to this logic, has nonce 7 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x3884358d8669f795496685118335e8e98744c049 (3,043 bytes). sweep(token, to, amount, deadline, signature) (0x93f1cf9c) hashes the request under an EIP-712 domain, recovers it with precompile 1 (offset 0x552, all gas) and requires a non-zero result equal to ADDRESS (offsets 0x56f-0x592, else 'signer'); it then increments a sweep nonce kept in a namespaced slot (offset 0x5e9) and transfers. 0x870564b6 is a batch that calls the account's own sweep; 0xa0f2e784, 0xbaa5f233 and 0xf698da25 return constants or views. The code reads CALLER nowhere, and no stored key, owner or module exists. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act. 2 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x3884358d8669f795496685118335e8e98744c049)
- the delegate 0x3884358d8669f795496685118335e8e98744c049 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xe103ee43e9cf1da1477991d00bba2146241d33b3: not verified
- Sourcify/Blockscout/Routescan for 0x3884358d8669f795496685118335e8e98744c049: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $0
- Ruled out: another key or owner: the only recovery is compared with ADDRESS, and storage holds only the sweep nonce.
- Copies: 2 accounts delegate to 0x3884358d8669f795496685118335e8e98744c049 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- That the batch 0x870564b6 only calls the account's own sweep was taken from the classification, not traced.

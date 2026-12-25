---
id: contract-44622cb9-7702-own-key-only
format: 2
title: Account's own signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x44622cb90d83d1e874742a4fa6a1e474b4e0e447'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x74abd7dc7017f6ee00302f3cd2653096befd86bf#code
  proxy_of: null
  copies: 523
  family: '0xedee5b84364394b05f5aa6cb0bace0bb21d640ab784dff98bd533ae6ad561295'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x44622cb90d83d1e874742a4fa6a1e474b4e0e447'
  is: delegation
  target: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  says: the account's code is an EIP-7702 delegation to 0x74abd7dc
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x44622cb90d83d1e874742a4fa6a1e474b4e0e447'
  is: 2
  says: the account's nonce is 2
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x44622cb90d83d1e874742a4fa6a1e474b4e0e447'
  is: '27120205346464'
  says: the account holds 0.00002712 ETH
  for:
  - evidence-2
- id: ec
  bytecode: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  has: 6020604051602081039080840390855afa
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: self
  bytecode: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  has: 5b3061024b6102448661
  says: the signed function puts ADDRESS on the stack before recovering
  for:
  - what
  - evidence-1
- id: cmp
  bytecode: '0x74abd7dc7017f6ee00302f3cd2653096befd86bf'
  has: 5b6001600160a01b03161461027257
  says: after recovery the signer is compared with that address; a mismatch reverts with 0x8baa579f
  for:
  - what
  - evidence-1
  - justification
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: skylenet:T-01a25beb-24ce-715d-b647-980772a81fba (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed sweep reverts unless signer equals ADDRESS; only ecrecover site is this check. As real code the route dies and sending stops. Claims match checks."
  claims: "ba66f21af18273060d06b02215b8335d3afc396895f648f72fc4c20b922918fe"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and accepts it only from the account's own address. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x74abd7dc7017f6ee00302f3cd2653096befd86bf#code) recovers a signature and reverts with InvalidSignature unless the signer is the account's own address.
- The [account](https://etherscan.io/address/0x44622cb90d83d1e874742a4fa6a1e474b4e0e447) delegates to this code, has nonce 2 and holds 0.00002712 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x74abd7dc7017f6ee00302f3cd2653096befd86bf (unverified). Two functions: nextNonce() and 0x03f063fb, which pushes ADDRESS (0x237), hashes the call, recovers the signer (precompile at 0x70d) and reverts with InvalidSignature (0x8baa579f) unless it equals ADDRESS (0x24b), then bumps the nonce and transfers a fixed token to the caller (a relayer fee). As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 285 new accounts delegating to 0x74abd7dc7017f6ee00302f3cd2653096befd86bf; type-4 authorizations since 2026-10-20 show 522 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another signer: the only ecrecover call site is the one in 0x03f063fb.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 17 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 285 -> 523, every account on the delegate at block 26,590,000 (#3670).

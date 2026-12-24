---
id: contract-9c1135c9-7702-own-key-only
format: 2
title: Account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x9c1135c92be5fd5a7335efcdc20d6553abe7c6dd'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x2852a7cc5b6520278104527f495e474ef49e5ebf#code
  proxy_of: null
  copies: 2
  family: '0xe4562775ec429326d96706e082ab1cdafe5962eea0ca6944e2d09d39f3aacf24'
  upgradeable: null
  admin: null
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x9c1135c92be5fd5a7335efcdc20d6553abe7c6dd'
  is: delegation
  target: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  says: the account's code is an EIP-7702 delegation to 0x2852a7cc
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x9c1135c92be5fd5a7335efcdc20d6553abe7c6dd'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9c1135c92be5fd5a7335efcdc20d6553abe7c6dd'
  is: '6578345847974644'
  says: the account holds 0.0066 ETH
  for:
  - evidence-2
- id: ec
  bytecode: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  has: 60019060a0016020604051602081039080840390855afa
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: self1
  bytecode: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  has: 306001600160a01b0316610b81
  says: the first signed path puts ADDRESS on the stack before recovering
  for:
  - what
  - evidence-1
- id: cmp1
  bytecode: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  has: 5b6001600160a01b031614610ba757
  says: after recovery the signer is compared with that address; a mismatch reverts
  for:
  - what
  - evidence-1
  - justification
  - action
- id: self2
  bytecode: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  has: 306001600160a01b0316610d37
  says: the second signed path does the same
  for:
  - what
  - evidence-1
- id: cmp2
  bytecode: '0x2852a7cc5b6520278104527f495e474ef49e5ebf'
  has: 5b6001600160a01b031614610d5d57
  says: and compares the signer with the account's address
  for:
  - what
  - evidence-1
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
  note: "tools/verify_card.py, another model, from --prepare: Both signed paths compare recovered signer with ADDRESS and revert Unauthorized; no other ecrecover site. Claims match checks."
  claims: "ccee765a46a2aca81185b03e0e83a362ed8f039009ede3a0efbd034249b7b6e7"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and accepts it only from the account's own address. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0x2852a7cc5b6520278104527f495e474ef49e5ebf#code) recovers a signature in both signed entry points and reverts with Unauthorized unless the signer is the account's own address.
- The [account](https://etherscan.io/address/0x9c1135c92be5fd5a7335efcdc20d6553abe7c6dd) delegates to this code, has nonce 1 and holds 0.0066 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x2852a7cc5b6520278104527f495e474ef49e5ebf (unverified). A USDC and CCTP forwarder (immutables USDC, MESSAGE_TRANSMITTER, TREASURY). Two signed entry points push ADDRESS (0xb39, 0xcef), recover the signer with OpenZeppelin's tryRecover (0x1941, precompile call at 0x1b0b) and compare it with ADDRESS (0xb81, 0xd37), reverting with Unauthorized (0x82b42900) otherwise. executeBatch needs CALLER == ADDRESS. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 3 new accounts delegating to 0x2852a7cc5b6520278104527f495e474ef49e5ebf; type-4 authorizations since 2026-10-20 show 3 accounts delegating to it at the block, and this one holds the most.
- Ruled out: another signer: the only ecrecover call site (0x1b0b) is reached from these two checks, and both compare with ADDRESS.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 11 of the post-snapshot proxy rows of #524).
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670), and this one, which joined later.

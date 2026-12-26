---
id: contract-fa7aeda0-7702-own-key-only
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
  address: '0xfa7aeda0c1887d55faedffd2e92751be69fa9d07'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x87dc58542dbda22af93f122f289969b3cf7609b6#code
  proxy_of: null
  copies: 9
  family: '0x3ff200e5ae2821671243a381114d3e3a60d7ad289d36ed8ecc3c4b4dcc971cac'
  upgradeable: null
  admin: null
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0xfa7aeda0c1887d55faedffd2e92751be69fa9d07'
  is: delegation
  target: '0x87dc58542dbda22af93f122f289969b3cf7609b6'
  says: the account's code is an EIP-7702 delegation to 0x87dc5854
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xfa7aeda0c1887d55faedffd2e92751be69fa9d07'
  is: 221
  says: the account's nonce is 221
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfa7aeda0c1887d55faedffd2e92751be69fa9d07'
  is: '57152982961356'
  says: the account holds 0.00006 ETH
  for:
  - evidence-3
- id: own1271
  call: '0xfa7aeda0c1887d55faedffd2e92751be69fa9d07'
  data: '0x1626ba7e2ac0d1bc1a451dc1e9320ff4677809d25d46db63e65f8d12ed1672e9f5c37ecb0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004187a0223672a13f3b503adbc90029d29dcb00a0598ad1cb4f5d5a32f2dc7a9669391e1b4a529894e360a6eb4c010d8fccf3ad9ef78390fc9d0ffaa0aeb008fad11c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0xfa7aeda0c1887d55faedffd2e92751be69fa9d07'
  data: '0x1626ba7e2ac0d1bc1a451dc1e9320ff4677809d25d46db63e65f8d12ed1672e9f5c37ecb000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000419922b713a9194c3d2ec95207a07efa77fdfdcb209747dddf93e19433663a9a0517ffc3206fada5c118941a89b90dde14d3d55109f62b5331467601e4eb3106a51b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xcbe4d30098918617b1ba30eb57c8f4ce6cb795a8369b01df86c147e18390cddc'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x87dc58542dbda22af93f122f289969b3cf7609b6'
  has: 40830152606082015282805260015afa15612165
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - notes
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
- id: ownerdead
  call: '0xfa7aeda0c1887d55faedffd2e92751be69fa9d07'
  fn: owner()(address)
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: owner() (and every other admin selector) refuses to run through the delegated account
  for:
  - notes
- id: execfromsvc
  call: '0xfa7aeda0c1887d55faedffd2e92751be69fa9d07'
  data: '0xe1ab3e10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: the account's one executor-style selector also refuses a stranger
  for:
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; admin and executor selectors refuse strangers (ownerdead, execfromsvc); bal 57152982961356 wei matches 0.00006 ETH"
  claims: "d2ea489b00f7b2b4eec72d35908052a591f35d479bb304854c374aa83a199008"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0xfa7aeda0c1887d55faedffd2e92751be69fa9d07)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xcbe4d30098918617b1ba30eb57c8f4ce6cb795a8369b01df86c147e18390cddc) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x87dc58542dbda22af93f122f289969b3cf7609b6#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0xfa7aeda0c1887d55faedffd2e92751be69fa9d07) delegates to this code, has nonce 221 and holds 0.00006 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x87dc58542dbda22af93f122f289969b3cf7609b6 (unverified). From the decompiled code: the owner, pending owner, fee wallet, pause and block list are functions that run only at the delegate's own address (they revert when address(this) is not 0x87dc5854); in the account, isValidSignature recovers the signer and the signed paths compare it with the account. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 4 new accounts delegating to 0x87dc58542dbda22af93f122f289969b3cf7609b6; type-4 authorizations since 2026-10-20 show 11 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0xcbe4d30098918617b1ba30eb57c8f4ce6cb795a8369b01df86c147e18390cddc: the hash keccak256(0x05 || rlp([1, delegate, 220])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Ruled out: other entry points. owner, pendingOwner, feeWallet, paused and the rest of the admin surface compare address(this) with the service's own hardcoded address and so never run through a delegated account (ownerdead): they are dead code here, reachable only by calling the deployed service directly. The one selector that does run through the account (0xe1ab3e10) in turn answers only a call from the service itself, never a plain stranger (execfromsvc); traced on a local replay of this state with the service as caller, it still refuses without a signature that recovers to the account, the same scheme as the sibling service at 0x6d94554900937c5b3efb52ed21c09a4953b7c451 (contract-8aa4243e).
- In use: nonce 221 at the block, 0.00006 ETH held.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 8 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): every admin path is dead code through the delegated account; the one reachable path still needs the account's own signature.
- 2026-12-24: copies 4 -> 9, every account on the delegate at block 26,438,999 (#3670).

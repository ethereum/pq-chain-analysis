---
id: contract-45764a01-7702-own-key-only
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
  address: '0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xdd7c700e8c519ee2003f622dd7cbd594624a32ef#code
  proxy_of: null
  copies: 2
  family: '0xfe6a072e91caae178413d048587a453b8eed16dd8646ccee5f2a2ec79b1a161d'
  upgradeable: null
  admin: null
value:
  usd: 96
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
  code: '0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f'
  is: delegation
  target: '0xdd7c700e8c519ee2003f622dd7cbd594624a32ef'
  says: the account's code is an EIP-7702 delegation to 0xdd7c700e
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f'
  is: 21
  says: the account's nonce is 21
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f'
  is: '40899116483789814'
  says: the account holds 0.0409 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f'
  is: '38125110'
  says: the account holds 38.13 USDT
  for:
  - evidence-3
- id: own1271
  call: '0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f'
  data: '0x1626ba7ee99f2b641e1f7f6d07b050a4b03672ff0e0cfdc82142e891de74aba29a4f3fff0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004190c09c71aea09c1d2c41399cb3bb94e1662e5edce4cf5f315c9958cd977cc752074f44d6992ebd48e92a303b2818cfc430a070bdab9a1a68f7e9af4d4bb9674f1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f'
  data: '0x1626ba7ee99f2b641e1f7f6d07b050a4b03672ff0e0cfdc82142e891de74aba29a4f3fff00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041f65ba3c67af7f1673beda9ad71d61b6d0680c4d306f4b2c04e004ec5e87912d2227975cd81d34d79d421710b9d85d4b22a6aee49016d27419879c479ab4ebf031b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x79d0cd2e7498cdfaa83f27277efad61badbca04d8043c1bb3c5b6fc4a122bc4a'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0xdd7c700e8c519ee2003f622dd7cbd594624a32ef'
  has: 60019060a0016020604051602081039080840390855afa15801561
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
- id: notself
  call: '0xdd7c700e8c519ee2003f622dd7cbd594624a32ef'
  data: '0xa3e7d35c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x1592b7f9'
  says: the signed entry point refuses to run at the delegate's own deployed address, only through a delegated account
  for:
  - notes
- id: expired
  call: '0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f'
  data: '0xa3e7d35c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xcd21db4f'
  says: a call without the account's signature is refused as expired before any transfer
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
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; the signed entry point refuses a stranger (expired) and runs only via delegation (notself); 0.0409 ETH and 38.13 USDT hold"
  claims: "0f913b0ee2595d4bbac05c7b70f9243c971fab0ee959b41435fd27dcc6a2ff8f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 2) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "815ca61e9e35a6418acf137b196719097bee06eb0202f1307a7963c667eac25d"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x79d0cd2e7498cdfaa83f27277efad61badbca04d8043c1bb3c5b6fc4a122bc4a) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0xdd7c700e8c519ee2003f622dd7cbd594624a32ef#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x45764a01eb8cb313dbd4f0c4d8278bef2ae8071f) delegates to this code, has nonce 21 and holds 0.0409 ETH and 38.13 USDT.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xdd7c700e8c519ee2003f622dd7cbd594624a32ef (unverified). From the decompiled code: the signed entry point (0xa3e7d35c) recovers a signer and runs only in a delegated account (it reverts at the delegate's own address); isValidSignature recovers the signer. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0xdd7c700e8c519ee2003f622dd7cbd594624a32ef; XATU's code changes show 2 accounts on it at the block, and this one holds the most ETH.
- The own-key call uses the account's authorization in transaction 0x79d0cd2e7498cdfaa83f27277efad61badbca04d8043c1bb3c5b6fc4a122bc4a: the hash keccak256(0x05 || rlp([1, delegate, 20])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Ruled out: other entry points. The other selectors are typehash and domain getters (view), nonce()/MAX_CALLS()/VERSION()/NAME() (view), hashCalls (view), and a handful of invalidate-style functions sharing the same structure as the signed entry point (notself): each refuses to run at the delegate's own address, each recovers a signer through the one shared ecrecover routine in this contract (check ec), and each compares the recovered address with address(this) before it moves anything. No function answers any other address or key.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 21 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): every value-moving selector shares one recovery routine and checks the signer against the account itself.
- 2026-12-24: copies 1 -> 2, every account on the delegate at block 26,590,000 (#3670).

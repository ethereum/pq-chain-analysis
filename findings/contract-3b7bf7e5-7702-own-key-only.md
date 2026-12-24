---
id: contract-3b7bf7e5-7702-own-key-only
format: 2
title: Account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x3b7bf7e5f7935c895f6cc06fab7e76370db3305e'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x6640c1cccaf07dbe765ec05e294fe427cc92831c#code
  proxy_of: null
  copies: 496
  family: '0x30f573f76cd42d3e913b711684a9ad918cf5a5fc7664922a591b2c9e9d3b9cbb'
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
evidence_level: onchain
checks:
- id: deleg
  code: '0x3b7bf7e5f7935c895f6cc06fab7e76370db3305e'
  is: delegation
  target: '0x6640c1cccaf07dbe765ec05e294fe427cc92831c'
  says: the account's code is an EIP-7702 delegation to 0x6640c1cc
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x3b7bf7e5f7935c895f6cc06fab7e76370db3305e'
  is: 9
  says: the account's nonce is 9
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3b7bf7e5f7935c895f6cc06fab7e76370db3305e'
  is: '19871025971469'
  says: the account holds 0.00002 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x3b7bf7e5f7935c895f6cc06fab7e76370db3305e'
  data: '0x1626ba7eb0ee404cfdc09d18d13caeb6b12d6b9247056f39f6328589b880f0875ba3289d000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415d882a251637ea91e732b42ca5cc91fcb370d60f914037094fcc8dd4d04b2c9907d0b3ea0b9b56fa1b5fe635439cda1db135f9a6a557f1cbc2702083ca5fa6881c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x3b7bf7e5f7935c895f6cc06fab7e76370db3305e'
  data: '0x1626ba7eb0ee404cfdc09d18d13caeb6b12d6b9247056f39f6328589b880f0875ba3289d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e4de12a8b3b6a41d94186186f9b9bef9305bd7bd28675fa39d6dba84f8a0130d45d2974713245a21868aea7252051b7ae3832965dbed7195cfcf9dc58bbb63691c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x63ce06cb8912a8b19f701821c1d1b19c9df0cca2f32782c63c04d8b493deddd4'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x6640c1cccaf07dbe765ec05e294fe427cc92831c'
  has: 60820152600093849182805260015afa1561113d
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
- id: nonce90
  nonce: '0x3b7bf7e5f7935c895f6cc06fab7e76370db3305e'
  at: 25942000
  is: 0
  says: the account's nonce was 0 ninety days before the block, so it sent transactions since
  for:
  - notes
- id: epgate
  call: '0x3b7bf7e5f7935c895f6cc06fab7e76370db3305e'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  - '0x'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xe6fce6a5'
  says: execute refuses a caller other than the EntryPoint
  for:
  - notes
- id: wdgate
  call: '0x3b7bf7e5f7935c895f6cc06fab7e76370db3305e'
  fn: withdrawDepositTo(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x47762421'
  says: withdrawDepositTo refuses another caller
  for:
  - notes
- id: ownkey
  bytecode: '0x6640c1cccaf07dbe765ec05e294fe427cc92831c'
  has: 5b6001600160a01b03809316301461
  says: the user-operation check compares the recovered address with the account's own address
  for:
  - notes
- id: cosign
  bytecode: '0x6640c1cccaf07dbe765ec05e294fe427cc92831c'
  has: 7f00000000000000000000000082eace5d23ef8fc5e825a05e8eacd908289ee4dc165afa
  says: the user-operation check also asks the fixed contract 0x82eace5d
  for:
  - notes
- id: cosignowner
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the co-signing contract has no owner left to change its setting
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
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; epgate, wdgate refuse strangers; bal 19871025971469 wei matches 0.00002 ETH, so funds-locked fits PQ-20"
  claims: "d39ae5dbbb232a13e1a06095291157f1619e209e52a8386ec90497975cd11b74"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (13 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "e4b3af99db4a39858c6965fb0b5b089fa7ed1224ed26e61981ed33aca63475e0"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0x3b7bf7e5f7935c895f6cc06fab7e76370db3305e)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x63ce06cb8912a8b19f701821c1d1b19c9df0cca2f32782c63c04d8b493deddd4) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x6640c1cccaf07dbe765ec05e294fe427cc92831c#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x3b7bf7e5f7935c895f6cc06fab7e76370db3305e) delegates to this code, has nonce 9 and holds 0.00002 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x6640c1cccaf07dbe765ec05e294fe427cc92831c (unverified). From the decompiled code: validateUserOp (0x3a871cdd), execute (0xb61d27f6) and executeBatch answer only EntryPoint 0.6 (0x5ff137d4); withdrawDepositTo answers the account itself or the EntryPoint; isValidSignature recovers the signer of the hash. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 4 new accounts delegating to 0x6640c1cccaf07dbe765ec05e294fe427cc92831c; type-4 authorizations since 2026-10-20 show 8 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x63ce06cb8912a8b19f701821c1d1b19c9df0cca2f32782c63c04d8b493deddd4: the hash keccak256(0x05 || rlp([1, delegate, 7])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Ruled out: other entry points. The dispatcher has 12 selectors: execute and executeBatch answer only the EntryPoint (epgate); withdrawDepositTo answers the EntryPoint or the account (wdgate); addDeposit, getDeposit, entryPoint, ENTRY_POINT, fallbackHandler, 0xa600845b and supportsInterface are views or move only the caller's own value. The delegate has no SLOAD, SSTORE or DELEGATECALL, so no key or module can be registered.
- validateUserOp requires both a yes from the fixed contract 0x82eace5d (cosign; owner renounced, cosignowner) and a signature that recovers to the account itself (ownkey): the co-signer cannot act alone.
- In use: nonce 0 ninety days before the block, 9 at it (nonce90, nonce).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 9 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): every value-moving path needs the account's own signature through the EntryPoint; the co-signer cannot act alone.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 4 -> 496, every account on the delegate at block 26,438,999 (#3670).

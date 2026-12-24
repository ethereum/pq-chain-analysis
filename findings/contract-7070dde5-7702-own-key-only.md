---
id: contract-7070dde5-7702-own-key-only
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
  address: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x0000000035a740e62ca1cb8558028942e7d61a7e#code
  proxy_of: null
  copies: 7
  family: '0x372f4a427089ae65dfaef11c6ef7d5bb85fcb008282628ce37b7eaa2109544eb'
  upgradeable: null
  admin: null
value:
  usd: 4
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
  code: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  is: delegation
  target: '0x0000000035a740e62ca1cb8558028942e7d61a7e'
  says: the account's code is an EIP-7702 delegation to 0x00000000
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  is: 35
  says: the account's nonce is 35
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  is: '2979184189239730'
  says: the account holds 0.003 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  data: '0x1626ba7e8481a0309ae70e5d714885c27615206dbe59001da5c173c888602c8699751b76000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000411168c3ab51609a5ba94ae37b5b503fd66bb59fab9a8f16c52df38247a11f4cb544afbaa29d66b271c4a272cc66ab15df4f4e29b82ad865638612dd1182a849e01c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  data: '0x1626ba7e8481a0309ae70e5d714885c27615206dbe59001da5c173c888602c8699751b7600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041d0073d17567217ca5269a87807848e0f6e19cc5cc897751164545fbefad800582a38abefb7add8d7805bf84cfd66aa41fc2de77d9ae598d48802ab36e170b9611c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x89fcd676601061df651d54ee5de7073082cd678ec7082a5dcf6d1e46f7b2c526'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x0000000035a740e62ca1cb8558028942e7d61a7e'
  has: 40830152606082015282805260015afa15610b16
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
- id: stranger-exec
  call: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x29c3b7ee'
  says: 'execute called by any other address is refused (NotSelf)'
  for:
  - notes
- id: stranger-xfe
  call: '0x7070dde58c805de5737016dfa7b9e3c2d0eea87e'
  data: '0xd691c964000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x1a4b3a04'
  says: 'executeFromExecutor called by any other address is refused (NotDelegationManager)'
  for:
  - notes
- id: self-gate
  bytecode: '0x0000000035a740e62ca1cb8558028942e7d61a7e'
  has: '30330361036e57'
  says: 'the delegate compares the caller with the account itself before executing'
  for:
  - notes
- id: mgr-gate
  bytecode: '0x0000000035a740e62ca1cb8558028942e7d61a7e'
  has: '00000000ceee13253f1f6a27452a4b401690ce8f6001600160a01b0316330361055f57'
  says: 'executeFromExecutor runs only for the immutable delegation manager 0x00000000'
  for:
  - notes
- id: mgr-size
  code: '0x00000000ceee13253f1f6a27452a4b401690ce8f'
  is: contract
  bytes: 10378
  says: 'the delegation manager is unverified code of 10,378 bytes'
  for:
  - notes
- id: mm-size
  code: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  is: contract
  bytes: 11503
  says: 'MetaMask''s verified DelegationManager is 11,503 bytes, so the runtime codes differ'
  for:
  - notes
- id: mgr-codesize
  bytecode: '0x00000000ceee13253f1f6a27452a4b401690ce8f'
  has: '3b610f0b57'
  says: 'the manager checks whether a delegator has code before it checks the delegation''s signature'
  for:
  - notes
- id: mgr-1271
  bytecode: '0x00000000ceee13253f1f6a27452a4b401690ce8f'
  has: '630b135d3f60e11b'
  says: 'for a delegator with code the manager calls its isValidSignature (0x1626ba7e)'
  for:
  - notes
- id: mgr-1271-err
  bytecode: '0x00000000ceee13253f1f6a27452a4b401690ce8f'
  has: '63155ff42760e01b'
  says: 'a refused ERC-1271 answer reverts the redemption with InvalidERC1271Signature'
  for:
  - notes
- id: relayer
  call: '0x00000000ceee13253f1f6a27452a4b401690ce8f'
  fn: 'allowedRelayers(address)(bool)'
  args:
  - '0x32fc24418941b852d688c32483d0e738c8d8e752'
  is: true
  says: 'the caller used below is one of the manager''s allowed relayers'
  for:
  - notes
- id: forged-delegation
  call: '0x00000000ceee13253f1f6a27452a4b401690ce8f'
  data: '0xcef6d209000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000004c0000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000032fc24418941b852d688c32483d0e738c8d8e7520000000000000000000000007070dde58c805de5737016dfa7b9e3c2d0eea87effffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000041809ee574b21ded80b9617388cc90da000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ce4e0c500626ddc120d6e910bd731723000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d302d8edee91c14395497cddb83543c500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041068c109ce94e3562b9a4dc854698ec51e7ebadab11cc5d332134a683409eb5667a5ac6e8420e41572116e355f8a57c692a88b5b666a7ebe7c631e6f88fef19f21c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x32fc24418941b852d688c32483d0e738c8d8e752'
  reverts_with: '0x155ff427'
  says: 'a delegation naming the account as delegator but signed by another key is refused (InvalidERC1271Signature)'
  for:
  - notes
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: execute self-only, executeFromExecutor only the manager, which refuses a forged delegation; 1271 and balances confirmed on node"
  claims: "e4a52a40079ebf016ef3fb32211bfbb79494d695b49f4f8bbe5f30256e6172ed"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (1 to 7) and family changed: every account on the delegate at the card's block by XATU's code changes, each read on the node; the note naming the old count follows it."
  claims: "f7dbc3e2d2fce5e41427a1d0b76ff1b9ee682a375d27363352126259a8fffb7e"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0x7070dde58c805de5737016dfa7b9e3c2d0eea87e)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x89fcd676601061df651d54ee5de7073082cd678ec7082a5dcf6d1e46f7b2c526) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x0000000035a740e62ca1cb8558028942e7d61a7e#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x7070dde58c805de5737016dfa7b9e3c2d0eea87e) delegates to this code, has nonce 35 and holds 0.003 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x0000000035a740e62ca1cb8558028942e7d61a7e (unverified). The delegate names itself EIP7702StatelessDeleGator, a copy of MetaMask's without an EntryPoint. Its dispatcher has 17 entry points and an empty receive: execute (0xe9ae5c53, 0x5c1c6dcd), enableDelegation, disableDelegation and redeemDelegations answer only the account itself; executeFromExecutor (0xd691c964) answers only the immutable delegation manager 0x00000000ceee13253f1f6a27452a4b401690ce8f; isValidSignature recovers the signer and accepts only the account's own address; the rest are views and token-receiver hooks. The manager (unverified) is MetaMask's DelegationManager logic with an allowlist of relayers and a list of required caveat enforcers added: redeemDelegations checks every delegation's signature, through the delegator's isValidSignature when the delegator has code (an EIP-7702 account has 23 bytes) and by ECDSA otherwise, so it redeems only delegations the account signed with its own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, its delegations would stop redeeming, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0x0000000035a740e62ca1cb8558028942e7d61a7e; XATU's code changes show 7 accounts on it at the block, and this one holds the most ETH.
- The own-key call uses the account's authorization in transaction 0x89fcd676601061df651d54ee5de7073082cd678ec7082a5dcf6d1e46f7b2c526: the hash keccak256(0x05 || rlp([1, delegate, 0])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Second reading (#722): every selector of the delegate read from its bytecode; no entry point accepts another key. Calls from another address to execute and executeFromExecutor revert.
- The manager's runtime differs from MetaMask's verified DelegationManager at 0xdb9b1e94 (10,378 against 11,503 bytes). Its owner can pause it, set relayers and set the enforcer list; none of these calls the account. A delegation from relayer 0x32fc2441 that names the account as delegator, with the three listed enforcers and a signature by another key, reverts with InvalidERC1271Signature.
- In use: the account holds ETH at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 23 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): the delegation manager redeems a delegation only when the account's isValidSignature accepts it, and every other entry point answers only the account.
- 2026-12-24: copies 1 -> 7 (#3670).

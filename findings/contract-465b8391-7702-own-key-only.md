---
id: contract-465b8391-7702-own-key-only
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
  address: '0x465b8391d2d93be8f4b9395cd43bb7f38860e16a'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000228a69a77a83bba0d354505b8d17dc65#code
  proxy_of: null
  copies: 167
  family: '0x4b9b044dcb4a51e96e4701305e27d4bc599f92bf4c4cd2955f1a70a94203c22b'
  upgradeable: null
  admin: null
value:
  usd: 3928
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
  code: '0x465b8391d2d93be8f4b9395cd43bb7f38860e16a'
  is: delegation
  target: '0x00000000228a69a77a83bba0d354505b8d17dc65'
  says: the account's code is an EIP-7702 delegation to 0x00000000
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x465b8391d2d93be8f4b9395cd43bb7f38860e16a'
  is: 24
  says: the account's nonce is 24
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x465b8391d2d93be8f4b9395cd43bb7f38860e16a'
  is: '15455709320894486'
  says: the account holds 0.0155 ETH
  for:
  - evidence-3
- id: uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x465b8391d2d93be8f4b9395cd43bb7f38860e16a'
  is: '1005356582848826973142'
  says: the account holds 1,005 UNI
  for:
  - evidence-3
- id: aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x465b8391d2d93be8f4b9395cd43bb7f38860e16a'
  is: '991291586171375779'
  says: the account holds 0.9913 AAVE
  for:
  - evidence-3
- id: own1271
  call: '0x465b8391d2d93be8f4b9395cd43bb7f38860e16a'
  data: '0x1626ba7e30e2c19572c1ec0dd5df56238c28eaec3e97146bc715e14ecb3fdf6dcc840c77000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414eec1c4112ad3a24d018b32e79f3b85e02fe8a81dd21f351b820b60f0e512ced736fba45c1079bd3436965b55d2ea4f4ab067ecc5e50720c9e8172f5a45296271b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x465b8391d2d93be8f4b9395cd43bb7f38860e16a'
  data: '0x1626ba7e30e2c19572c1ec0dd5df56238c28eaec3e97146bc715e14ecb3fdf6dcc840c77000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415e9ce041a7c3afec89d2b3e79b31df1d25d2b9932515c346a545b4060f1df3d112ff31435c2391a871f37baa55af357e4c67e86433f75b9c67e1f70333b48e3e1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x5f23ab1e63373cc858e68b30cd804dbb41a88699beac747a27acd2743a7c5fed'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x00000000228a69a77a83bba0d354505b8d17dc65'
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
  call: '0x465b8391d2d93be8f4b9395cd43bb7f38860e16a'
  data: '0xe9ae5c53000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x29c3b7ee'
  says: 'execute called by any other address is refused (NotSelf)'
  for:
  - notes
- id: stranger-xfe
  call: '0x465b8391d2d93be8f4b9395cd43bb7f38860e16a'
  data: '0xd691c964000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x1a4b3a04'
  says: 'executeFromExecutor called by any other address is refused (NotDelegationManager)'
  for:
  - notes
- id: self-gate
  bytecode: '0x00000000228a69a77a83bba0d354505b8d17dc65'
  has: '30330361036e57'
  says: 'the delegate compares the caller with the account itself before executing'
  for:
  - notes
- id: mgr-gate
  bytecode: '0x00000000228a69a77a83bba0d354505b8d17dc65'
  has: '00000000f3c6609110f3a0682ae7d9c4b9dbb85f6001600160a01b0316330361055f57'
  says: 'executeFromExecutor runs only for the immutable delegation manager 0x00000000'
  for:
  - notes
- id: mgr-size
  code: '0x00000000f3c6609110f3a0682ae7d9c4b9dbb85f'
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
  bytecode: '0x00000000f3c6609110f3a0682ae7d9c4b9dbb85f'
  has: '3b610f0b57'
  says: 'the manager checks whether a delegator has code before it checks the delegation''s signature'
  for:
  - notes
- id: mgr-1271
  bytecode: '0x00000000f3c6609110f3a0682ae7d9c4b9dbb85f'
  has: '630b135d3f60e11b'
  says: 'for a delegator with code the manager calls its isValidSignature (0x1626ba7e)'
  for:
  - notes
- id: mgr-1271-err
  bytecode: '0x00000000f3c6609110f3a0682ae7d9c4b9dbb85f'
  has: '63155ff42760e01b'
  says: 'a refused ERC-1271 answer reverts the redemption with InvalidERC1271Signature'
  for:
  - notes
- id: relayer
  call: '0x00000000f3c6609110f3a0682ae7d9c4b9dbb85f'
  fn: 'allowedRelayers(address)(bool)'
  args:
  - '0x0d5d0ee476b5f0ee50491392a9891f49a55009e6'
  is: true
  says: 'the caller used below is one of the manager''s allowed relayers'
  for:
  - notes
- id: forged-delegation
  call: '0x00000000f3c6609110f3a0682ae7d9c4b9dbb85f'
  data: '0xcef6d209000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000004c000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000d5d0ee476b5f0ee50491392a9891f49a55009e6000000000000000000000000465b8391d2d93be8f4b9395cd43bb7f38860e16affffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000089c4f921a941bf78893e5bfda6434f92000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eb5e1c743c3876b653fd147281994eba000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e2e284a188a6519c75ef4a531d869e5a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041068c109ce94e3562b9a4dc854698ec51e7ebadab11cc5d332134a683409eb5667a5ac6e8420e41572116e355f8a57c692a88b5b666a7ebe7c631e6f88fef19f21c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0d5d0ee476b5f0ee50491392a9891f49a55009e6'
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
  claims: "bfc719db0d65c63ddb1463cfe235d35b6671a7fa4af7f6f0a9792b783aa29703"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0x465b8391d2d93be8f4b9395cd43bb7f38860e16a)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x5f23ab1e63373cc858e68b30cd804dbb41a88699beac747a27acd2743a7c5fed) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x00000000228a69a77a83bba0d354505b8d17dc65#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x465b8391d2d93be8f4b9395cd43bb7f38860e16a) delegates to this code, has nonce 24 and holds 0.0155 ETH, 1,005 UNI and 0.9913 AAVE.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x00000000228a69a77a83bba0d354505b8d17dc65 (unverified). The delegate names itself EIP7702StatelessDeleGator, a copy of MetaMask's without an EntryPoint. Its dispatcher has 17 entry points and an empty receive: execute (0xe9ae5c53, 0x5c1c6dcd), enableDelegation, disableDelegation and redeemDelegations answer only the account itself; executeFromExecutor (0xd691c964) answers only the immutable delegation manager 0x00000000f3c6609110f3a0682ae7d9c4b9dbb85f; isValidSignature recovers the signer and accepts only the account's own address; the rest are views and token-receiver hooks. The manager (unverified) is MetaMask's DelegationManager logic with an allowlist of relayers and a list of required caveat enforcers added: redeemDelegations checks every delegation's signature, through the delegator's isValidSignature when the delegator has code (an EIP-7702 account has 23 bytes) and by ECDSA otherwise, so it redeems only delegations the account signed with its own key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, its delegations would stop redeeming, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 71 new accounts delegating to 0x00000000228a69a77a83bba0d354505b8d17dc65; type-4 authorizations since 2026-10-20 show 149 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x5f23ab1e63373cc858e68b30cd804dbb41a88699beac747a27acd2743a7c5fed: the hash keccak256(0x05 || rlp([1, delegate, 0])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Second reading (#722): every selector of the delegate read from its bytecode; no entry point accepts another key. Calls from another address to execute and executeFromExecutor revert.
- The manager's runtime differs from MetaMask's verified DelegationManager at 0xdb9b1e94 (10,378 against 11,503 bytes). Its owner can pause it, set relayers and set the enforcer list; none of these calls the account. A delegation from relayer 0x0d5d0ee4 that names the account as delegator, with the three listed enforcers and a signature by another key, reverts with InvalidERC1271Signature.
- In use: the account holds ETH at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 22 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): the delegation manager redeems a delegation only when the account's isValidSignature accepts it, and every other entry point answers only the account.
- 2026-12-24: copies 71 -> 167 (#3670).

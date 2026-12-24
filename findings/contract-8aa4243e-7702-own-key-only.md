---
id: contract-8aa4243e-7702-own-key-only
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
  address: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x6d94554900937c5b3efb52ed21c09a4953b7c451#code
  proxy_of: null
  copies: 230
  family: '0xdaa5f8654b1e8327f99d7725eb5494eb8bdfb8b1a15752ab1f5a93194fb0f280'
  upgradeable: null
  admin: null
value:
  usd: 0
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
  code: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  is: delegation
  target: '0x6d94554900937c5b3efb52ed21c09a4953b7c451'
  says: the account's code is an EIP-7702 delegation to 0x6d945549
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  is: 979
  says: the account's nonce is 979
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  data: '0x1626ba7e9fe5534adb164a37f045f3dc514101f179d4e074d8aa8e20e0eef4ce02a7daa60000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004162dfb872bc29bcd1e02b5673c1382bb281cb606a7ad6cd52190020d3c14e8c35691cf2ed90759610e978dbb255cdf265ed9c52db64860df6793db087c4b60e0a1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  data: '0x1626ba7e9fe5534adb164a37f045f3dc514101f179d4e074d8aa8e20e0eef4ce02a7daa6000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415e791f574383547b1c3fd5294c531eb6f812a78ca9c6cf51e7aafc71c2946a2b2ee7ab43e55df384b699be9d254941c4fea38df41719813a5315fd626a7cdbfb1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x1c6d78798d2dd520fbd8e377f48753c9a6c0b8017a0e711ecd036b569f467041'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x6d94554900937c5b3efb52ed21c09a4953b7c451'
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
- id: execgate
  call: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  fn: executeMoveERC20(address,address[],address)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: executeMoveERC20 refuses a caller other than the service contract 0x6d945549
  for:
  - notes
- id: badsig
  call: '0x6d94554900937c5b3efb52ed21c09a4953b7c451'
  fn: moveERC20(address,address,address[],uint256,bytes)()
  args:
  - '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  - '0x000000000000000000000000000000000000dead'
  - - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 9999999999
  - '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000011b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x8baa579f'
  says: the service's moveERC20 refuses a forged signature for this account (InvalidSigner)
  for:
  - notes
- id: notblocked
  call: '0x6d94554900937c5b3efb52ed21c09a4953b7c451'
  fn: blocked(address)(bool)
  args:
  - '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  is: false
  says: the account is not on the service's block list
  for:
  - notes
- id: pause-on-account
  call: '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  data: '0x8456cb59'
  from: '0x65ee2d1ca97bd864758bb6acfddc0b86e3160a55'
  reverts_with: '0x82b42900'
  says: pause(), called on the delegated account, is refused
  for:
  - notes
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf'
  is: '225'
  says: the account holds 225 satoshi of WBTC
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
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; executeMoveERC20 refuses strangers and the service refuses a forged signature (execgate, badsig); deleg, nonce 979, 0 ETH hold"
  claims: "b9d51a790e2b53981f6d10b60dfbabd469364c2c914bc1d78790469841e298b0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 show the ERC-1271 check takes only the account's key; deleg, nonce 979, 0 ETH and 225 sat WBTC re-read ok; execgate, badsig, pause-on-account rule out other exits"
  claims: "46f706d9d197896c55e0e0e6fd7596e64822ba67e4a282ee3ff0e7fa1ce440a9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The account's isValidSignature accepts its own authorization signature and refuses another key's (own1271, other1271); executeMoveERC20 and pause refuse other callers (execgate, pause-on-account)"
  claims: "0ff65a0afaa9ad5a796da22114496ed9eec3c8f99a4755fa03407bb37d124281"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 184 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "950ba1b55688defd6f2d9549f4ca67309aa98f7f1accf696d722a223c6b48232"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 230, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "9b3f13ee7ee8a290d9e5cc38b27448a7c7107c7872a481df8fee007de9933b1c"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x1c6d78798d2dd520fbd8e377f48753c9a6c0b8017a0e711ecd036b569f467041) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x6d94554900937c5b3efb52ed21c09a4953b7c451#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x8aa4243ef5fe3d6ebe375fa6d47a710266cb0caf) delegates to this code, has nonce 979 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x6d94554900937c5b3efb52ed21c09a4953b7c451 (unverified). From the decompiled code: the owner, fee wallet, pause and block list are functions that run only at the delegate's own address (they revert when address(this) is not 0x6d945549); in the account, isValidSignature recovers the signer. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds 225 satoshi of WBTC (wbtc), under a dollar, which would lock with it.

### Checks

- Header facts at block 26,590,000; 230 accounts delegate to this code (its copies list).
- The own-key call uses the account's authorization in transaction 0x1c6d78798d2dd520fbd8e377f48753c9a6c0b8017a0e711ecd036b569f467041: the hash keccak256(0x05 || rlp([1, delegate, 978])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Ruled out: other entry points. Of the service's functions reachable on a delegated account, executeMoveERC20 answers only a call from the service itself (execgate), and the service's own moveERC20 recovers a signer from an EIP-712 message and reverts InvalidSigner for anything that is not that signature, re-run with a forged one (badsig). Traced on a local replay of this state: the recovered signer is compared with the `account` argument itself, not a fixed operator key, and the per-account nonce and block-list (be0c742c, notblocked) are keyed the same way. Its setters (pause, blockAccount and the like) revert with the same "not self" guard whenever address(this) is the account rather than the service (pause-on-account); its getters (owner, feeWallet, paused) only read the account's empty storage.
- In use: nonce 979 at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 29 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): the service only moves tokens on a signature that recovers to the account itself; every owner/admin path is unreachable through the delegated account.
- 2026-12-19: copies 41 -> 184 in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 184 -> 230, every account on the delegate at the block (#4188).

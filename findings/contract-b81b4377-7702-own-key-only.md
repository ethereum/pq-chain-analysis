---
id: contract-b81b4377-7702-own-key-only
format: 2
title: This account's own signatures stop if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb81b4377bef32837551ca5ef1e61cd5678567cc7'
  code: bytecode
  code_url: https://etherscan.io/address/0xb81b4377bef32837551ca5ef1e61cd5678567cc7#code
  copies: 9
  family: '0x3ff200e5ae2821671243a381114d3e3a60d7ad289d36ed8ecc3c4b4dcc971cac'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xb81b4377bef32837551ca5ef1e61cd5678567cc7'
  is: delegation
  target: '0x87dc58542dbda22af93f122f289969b3cf7609b6'
  says: the account's code is an EIP-7702 delegation to 0x87dc5854
  for:
  - evidence-3
  - justification
  - what
- id: nonce
  nonce: '0xb81b4377bef32837551ca5ef1e61cd5678567cc7'
  is: 44
  says: the account's nonce is 44 at the block
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb81b4377bef32837551ca5ef1e61cd5678567cc7'
  is: '68122586711602'
  says: the account holds 0.000068122586711602 ETH at the block
  for:
  - evidence-3
  - what
  - whose
- id: own1271
  call: '0xb81b4377bef32837551ca5ef1e61cd5678567cc7'
  data: '0x1626ba7e1a88b5c342669d8d8ded7d7f982801ce4aa0b96d23fd218ef83960756b480bb10000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004131d0226361a6b9fab6e87e473698cc33cf9d1c11133e6fe6c11f7b0882391c03113d95eef036f5c1a12d377f2e77aa4c80a45e7221f4677862a3e691f11df0161b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts the signature of its own authorization
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: other1271
  call: '0xb81b4377bef32837551ca5ef1e61cd5678567cc7'
  data: '0x1626ba7e1a88b5c342669d8d8ded7d7f982801ce4aa0b96d23fd218ef83960756b480bb100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c61753d431fb43510cf4d14e482237b402c1f0b6fe121c49fff385b3c5cf56e267e87357c6c2b0a94e645720aeb85a58c565b0ffd7be4a23f385b9f65ff55ad11c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - evidence-1
  - what
- id: selfcmp
  bytecode: '0x87dc58542dbda22af93f122f289969b3cf7609b6'
  has: 6001600160a01b03163003611ae257
  says: the ERC-1271 path compares the recovered address with the address the code runs at
  for:
  - evidence-2
  - what
- id: ec
  bytecode: '0x87dc58542dbda22af93f122f289969b3cf7609b6'
  has: 606082015282805260015afa15
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
- id: notself
  call: '0xb81b4377bef32837551ca5ef1e61cd5678567cc7'
  fn: owner()(address)
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x82b42900'
  says: 'owner() reverts through the account: the admin getters run only at the delegate'
  for:
  - notes
- id: sweep
  call: '0xb81b4377bef32837551ca5ef1e61cd5678567cc7'
  fn: recover(address,address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x1b42529ac1f527e457e520fb9db2db65819ab6c4'
  reverts_with: '0x82b42900'
  says: the operator sweep refuses the delegate's owner when called on the account
  for:
  - notes
- id: notatdelegate
  call: '0x87dc58542dbda22af93f122f289969b3cf7609b6'
  data: '0x1626ba7e1a88b5c342669d8d8ded7d7f982801ce4aa0b96d23fd218ef83960756b480bb10000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004131d0226361a6b9fab6e87e473698cc33cf9d1c11133e6fe6c11f7b0882391c03113d95eef036f5c1a12d377f2e77aa4c80a45e7221f4677862a3e691f11df0161b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x82b42900'
  says: the code refuses to answer ERC-1271 at the delegate's own address
  for:
  - notes
- id: authtx
  tx: '0x0206c07ed31968c24a2055685ec75a31d5e038d902bd75c62ec449ffe5235c22'
  to: '0x87dc58542dbda22af93f122f289969b3cf7609b6'
  ok: true
  says: the transaction that carried the account's own authorization
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: replay8151
  replay: '0xba20e3499a9fbc6fc2b7359cfbb6b45d961329696e48f87f6edcbba27d7b2cf5'
  run: eip8151
  ok: true
  says: the family's real transaction still succeeds under EIP-8151 alone
  for:
  - notes
- id: replaysigner
  replay: '0xba20e3499a9fbc6fc2b7359cfbb6b45d961329696e48f87f6edcbba27d7b2cf5'
  run: eip8151_signer_code
  ok: false
  says: the same transaction fails once the recovered signer has real code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b81b4377, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: This account runs its logic as an EIP-7702 delegation whose ERC-1271 answers only for the account''s
    own key and whose bytecode compares the recovery with ADDRESS; every other account-side entry point reverts
    there, so a holder that takes the logic as real code locks its funds (0.000068 ETH). Re-rated LOW to INFORMATIONAL
    (migration notice, PQ-20, funds-locked), a candidate on bytecode evidence. Live at the block. Refuter agreed;
    no corrections. Checked with verify_card.py (accept). The 9 other accounts running this code are separate rows.'
- who: "reader-67"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The account's 7702 delegate answers ERC-1271 only for its own key and compares the recovery with ADDRESS; other entry points revert at the account; it holds 0.000068 ETH, so funds lock"
  claims: "d8846afb81a8f8b25d1282229e294e25b08168fb4d1d8106d82361a74219e665"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: ERC-1271 accepts only the account's own authorization signature, compares recovery with address(this), replay fails only with real code at the signer; no other finding."
  claims: "a47023c88ab376f5fac9d485deff7660d02b5fae8c5a31b005680d25f5d3de51"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (13 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "2ba13b82ee9ac6b276682d5e26b2a500b9e8b23b221682a6ef8de6ac0010b9b7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 9, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "9a365afebf7fcd91f4ba24583b180eef60b8d178b596f87b7eb7a293db59c28a"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts only the account's own key and is live at the block. If the account takes this logic as real code, its key recovers nothing, it cannot send transactions, and its funds lock.

## Evidence

- The [account](https://etherscan.io/address/0xb81b4377bef32837551ca5ef1e61cd5678567cc7)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x0206c07ed31968c24a2055685ec75a31d5e038d902bd75c62ec449ffe5235c22) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x87dc58542dbda22af93f122f289969b3cf7609b6#code) is unverified bytecode that recovers the signer with all remaining gas and compares it with the address the code runs at.
- The [account](https://etherscan.io/address/0xb81b4377bef32837551ca5ef1e61cd5678567cc7) delegates to this code, has nonce 44 and holds 0.000068 ETH.

## Reviewer notes

### Mechanism

The account's code is the 23-byte EIP-7702 indicator 0xef0100 followed by 0x87dc58542dbda22af93f122f289969b3cf7609b6 (unverified, 12,124 bytes). In that bytecode isValidSignature (0x1626ba7e) slices the 65-byte signature, maps v 0/1 to 27/28, rejects s above secp256k1n/2, calls the ecrecover precompile with GAS (all remaining gas), masks the result to 160 bits and subtracts ADDRESS: it returns 0x1626ba7e only when the recovered address is the account running the code, and 0xffffffff otherwise. At block 26,438,999 a call with the hash and signature of the account's own EIP-7702 authorization returns 0x1626ba7e; the same hash signed by another key returns 0xffffffff. owner(), feeWallet() and paused() revert with Unauthorized (0x82b42900) through the account, and every call at the delegate's own address reverts, so the delegate is not an account in use. The family's replay shows the same recovery failing only when the signer has real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 accounts delegate to this code.
- Ruled out: breaks-by-itself: the precompile call forwards all remaining gas (ec), so EIP-8151's higher recovery cost is covered; the family's real transaction still succeeds under EIP-8151 alone (replay8151) and fails only when its signer has real code (replaysigner).
- Ruled out: other entry points: owner(), feeWallet() and paused() revert with Unauthorized through the account (notself), and the operator sweep refuses even the delegate's owner there (sweep), so no admin path reaches a delegated account.
- Ruled out: unused implementation: this address is in use. Its delegation was set by a transaction carrying its own authorization (authtx), its nonce is 44 (nonce) and it holds ETH (bal). The delegate's own address answers nothing (notatdelegate); the 9 other accounts running this code are their own rows, not this card.
- Ruled out: value: the ETH is this account's own, and the tool's read finds no priced token held; the sweep that could move funds out refuses the delegate's owner at this account (sweep).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 10 -> 9, every account on the delegate at block 26,438,999 (#3670).

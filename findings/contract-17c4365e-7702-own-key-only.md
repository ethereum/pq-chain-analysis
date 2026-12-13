---
id: contract-17c4365e-7702-own-key-only
format: 2
title: Account's own-key signatures stop if it takes this unverified logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x17c4365eb2bac646c1903f398e7f2e047b1e473a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x17c4365eb2bac646c1903f398e7f2e047b1e473a#code
  proxy_of:
  copies: 1
  family: '0xd1993826f677a6f928466a50ed3d0e6a2c86a19634b4821cec697b2b5174f212'
  upgradeable:
  admin:
value:
  usd: 165
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x17c4365eb2bac646c1903f398e7f2e047b1e473a'
  is: delegation
  target: '0x88eebdc227c360cc78b8e481a2a87b863716605a'
  says: the account's code is an EIP-7702 delegation to 0x88eebdc2
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x17c4365eb2bac646c1903f398e7f2e047b1e473a'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x17c4365eb2bac646c1903f398e7f2e047b1e473a'
  is: '2403500000000000'
  says: the account holds 0.0024 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x17c4365eb2bac646c1903f398e7f2e047b1e473a'
  data: '0x1626ba7e5a63e9a3aa8c24c5a95d5a51cbf45db02f6e9bb1815193bd6d53594ccaea06aa0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004103b143e9ca4d8401c54740cb0ae8cd03ba6e737dc1b8b1baac7479e9c2cc798a65a1746c90800e70ae215bf152617d6e5f352d364a2ac3306e7baee6b3e3b0d41c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x17c4365eb2bac646c1903f398e7f2e047b1e473a'
  data: '0x1626ba7e5a63e9a3aa8c24c5a95d5a51cbf45db02f6e9bb1815193bd6d53594ccaea06aa00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cdf02af9635218a18cbbb5cd6d8cf8ca4ecc059695aec6004b8ad743581e46fe5098ab2314a49d39be7430737770bca44a6c9dc1f3b5c71880413331f7304edc1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0xb90a06a6250320a7c3e42dab39110fe695a8ce23da5496c1e97f842e4ed4d12e'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes

- id: ep
  bytecode: '0x88eebdc227c360cc78b8e481a2a87b863716605a'
  has: 4337084d9e255ff0702461cf8895ce9e3b5ff108
  says: the delegate names EntryPoint 0.8 as its only other caller
  for:
  - evidence-2
- id: seluo
  selector: '0x88eebdc227c360cc78b8e481a2a87b863716605a'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the delegate exposes validateUserOp
  for:
  - evidence-2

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
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; own1271 and other1271 show the ERC-1271 check accepts the account own authorization signature and refuses another key"
  claims: "52b76d007ec68afc67e97c662bd5e14e1d60b077ea1bb37933fe91584a0f0fdd"
- who: "skylenet:T-01a261d8-a566-76db-87f5-0458e475661c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271/other1271 accept only the account's key; the bytecode's calls answer the account or EntryPoint 0.8, whose validateUserOp requires recovery to address(this)"
  claims: "7aefd6b8e32e29e1e9804dd6ffd90c12b4665f9f498f0bb3c3a549b80f1336f4"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0x17c4365eb2bac646c1903f398e7f2e047b1e473a)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0xb90a06a6250320a7c3e42dab39110fe695a8ce23da5496c1e97f842e4ed4d12e) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x88eebdc227c360cc78b8e481a2a87b863716605a#code) is unverified bytecode that runs calls only for the account itself or EntryPoint 0.8.
- The [account](https://etherscan.io/address/0x17c4365eb2bac646c1903f398e7f2e047b1e473a) delegates to this code, has nonce 1 and holds 0.0024 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0x88eebdc227c360cc78b8e481a2a87b863716605a. From the decompiled code: a minimal ERC-4337 account. execute (0xb61d27f6), executeBatch (0x34fcd5be) and 0x0df5c776 run only for the account itself or EntryPoint 0.8 (0x4337084d...f108); validateUserOp (0x19822f7c) answers only that EntryPoint and accepts a user operation only when its signature recovers to the account; isValidSignature does the same. No stored key appears. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0x88eebdc227c360cc78b8e481a2a87b863716605a)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x17c4365eb2bac646c1903f398e7f2e047b1e473a: not verified
- Sourcify/Blockscout for 0x88eebdc227c360cc78b8e481a2a87b863716605a: not verified
- value at block 26,590,000: 0.00 ETH + 3 priced tokens = $165
- Delegated accounts: 1 accounts delegate to 0x88eebdc2 at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.00 ETH + 3 priced tokens = $165.
- The own-key call uses the authorization in transaction 0xb90a06a6250320a7c3e42dab39110fe695a8ce23da5496c1e97f842e4ed4d12e: the hash keccak256(0x05 || rlp([1, delegate, nonce])) and its (r, s, 27 + y_parity), which the ecrecover precompile returns as the account at the block.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: confirmed for #1426 after re-reading at the block.

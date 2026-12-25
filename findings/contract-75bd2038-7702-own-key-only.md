---
id: contract-75bd2038-7702-own-key-only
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
  address: '0x75bd20383715e198df9b5a1890314e7fdf8d7879'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x034304c387dd5bd1d129ccfc26680a8d2594db2a#code
  proxy_of: null
  copies: 4
  family: '0x4ea5a5ab2ea418358960c4e65e3705170bcb637e6e7235078da07c5ec6697883'
  upgradeable: null
  admin: null
value:
  usd: 6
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
  code: '0x75bd20383715e198df9b5a1890314e7fdf8d7879'
  is: delegation
  target: '0x034304c387dd5bd1d129ccfc26680a8d2594db2a'
  says: the account's code is an EIP-7702 delegation to 0x034304c3
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x75bd20383715e198df9b5a1890314e7fdf8d7879'
  is: 4
  says: the account's nonce is 4
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x75bd20383715e198df9b5a1890314e7fdf8d7879'
  is: '815327922176437'
  says: the account holds 0.0008 ETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x75bd20383715e198df9b5a1890314e7fdf8d7879'
  is: '3966088'
  says: the account holds 3.97 USDC
  for:
  - evidence-3
- id: own1271
  call: '0x75bd20383715e198df9b5a1890314e7fdf8d7879'
  data: '0x1626ba7e22599e5e382a659562425a147540d91f5036b8175ca16b7d94ce7e54557888950000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004179a5b0f2033ea11ac01c4c1abbc3643d0e34246be0aa8de5098614a5b2c9722024d1b0417e8658d500c7393279a4514be7fdf7f318428724a2f1f935010a290f1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x75bd20383715e198df9b5a1890314e7fdf8d7879'
  data: '0x1626ba7e22599e5e382a659562425a147540d91f5036b8175ca16b7d94ce7e54557888950000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004104ce9dbd910df13c1d9aa290fb86e405cf30cf3924e7a394ac38aa576c9d1eeb00a73cc06c536382c64fccf94f47ee75184314d6dd160a423fa1e18516904b761b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x80a746426108c6d2b69cbdacc328060a7e1731192fd6feb4b9de98fc554b9d1a'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x034304c387dd5bd1d129ccfc26680a8d2594db2a'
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
- id: sig-self
  bytecode: '0x034304c387dd5bd1d129ccfc26680a8d2594db2a'
  has: '6001600160a01b038116301461054c57'
  says: 'the signed entry point compares the recovered address with the account''s own address'
  for:
  - notes
- id: sig-error
  bytecode: '0x034304c387dd5bd1d129ccfc26680a8d2594db2a'
  has: '496e76616c69642056796e7472696373205369676e6174757265'
  says: 'a mismatch reverts with "Invalid Vyntrics Signature"'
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
  note: "tools/verify_card.py, another model, from --prepare: signed entry point needs recovery to the account (sig-self, sig-error); own1271/other1271, nonce, balances confirmed"
  claims: "0000d30f3765eb94b4a7b1bc6ef87d67017f0dffce3c22089ba8b11922731a39"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account](https://etherscan.io/address/0x75bd20383715e198df9b5a1890314e7fdf8d7879)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x80a746426108c6d2b69cbdacc328060a7e1731192fd6feb4b9de98fc554b9d1a) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x034304c387dd5bd1d129ccfc26680a8d2594db2a#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x75bd20383715e198df9b5a1890314e7fdf8d7879) delegates to this code, has nonce 4 and holds 0.0008 ETH and 3.97 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x034304c387dd5bd1d129ccfc26680a8d2594db2a (unverified). Its dispatcher has six entry points: the signed entry point (0x143ca9b0) refuses a used nonce, marks it, recovers the signer and requires it to be the account (error "Invalid Vyntrics Signature") before it makes the calls; isValidSignature recovers the signer and accepts only the account; 0x6717e41c reads the used-nonce map; the other three are token-receiver hooks. Any other call data does nothing. No entry point accepts another key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 2 new accounts delegating to 0x034304c387dd5bd1d129ccfc26680a8d2594db2a; type-4 authorizations since 2026-10-20 show 2 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x80a746426108c6d2b69cbdacc328060a7e1731192fd6feb4b9de98fc554b9d1a: the hash keccak256(0x05 || rlp([1, delegate, 1])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Second reading (#722): every selector of the delegate read from its bytecode; only the signed entry point makes calls, after the own-key comparison.
- In use: the account holds ETH at the block.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 66 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed on a second reading (#722): every entry point of the delegate reads from its bytecode, and the only one that makes calls requires the account's own signature.
- 2026-12-24: copies 2 -> 4, every account on the delegate at block 26,590,000 (#3670).

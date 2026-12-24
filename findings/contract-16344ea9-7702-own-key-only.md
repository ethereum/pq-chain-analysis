---
id: contract-16344ea9-7702-own-key-only
format: 2
title: Account logic accepts only the account's own key; real code stops its calls
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; keeping the EIP-7702 delegation avoids it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16344ea95e25505d9c72c4be0a0d0719f651c5f0'
  code: bytecode
  code_url: https://etherscan.io/address/0x16344ea95e25505d9c72c4be0a0d0719f651c5f0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before taking real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x16344ea95e25505d9c72c4be0a0d0719f651c5f0'
  is: contract
  bytes: 8867
  says: the address holds 8,867 bytes of contract code, not an EIP-7702 delegation
  for:
  - evidence-3
  - what
- id: nonce
  nonce: '0x16344ea95e25505d9c72c4be0a0d0719f651c5f0'
  is: 1
  says: the address has nonce 1, as a deployed contract
  for:
  - notes
- id: ecr
  bytecode: '0x16344ea95e25505d9c72c4be0a0d0719f651c5f0'
  has: 6020604051602081039080840390855afa
  says: the recovery call forwards all gas and reads a 32-byte result, at three sites
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfcmp
  bytecode: '0x16344ea95e25505d9c72c4be0a0d0719f651c5f0'
  has: 8073ffffffffffffffffffffffffffffffffffffffff163073ffffffffffffffffffffffffffffffffffffffff1614
  says: the code masks the recovered address and compares it with ADDRESS, at three sites
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x16344ea95e25505d9c72c4be0a0d0719f651c5f0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - action
  - evidence-1
- id: sel-transfer
  selector: '0x16344ea95e25505d9c72c4be0a0d0719f651c5f0'
  fn: transfer(address,address,bytes)
  says: the code has a transfer(address,address,bytes) entry point
  for:
  - evidence-2
- id: own
  call: '0x2836fdcd2cefdf731d9a8bf9c077df7df303b8b9'
  data: '0x9e625f6c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000008a9d15495e1d9cddccbd56f547054ab1f76b8aaa000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000411c57614cd8a20a71b0ba965912e0616b17766b8af21f2f2049c19e25ac56d466159d78cb41bbcf4ccdeb78fa601c432aed5cc2a9aa2411f6411e7def09f636281b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2836fdcd2cefdf731d9a8bf9c077df7df303b8b9':
      code: '0xef010016344ea95e25505d9c72c4be0a0d0719f651c5f0'
  is: 0x
  says: on a test account given this code as a delegation, its own key's signed transfer runs
  for:
  - evidence-2
  - justification
  - what
- id: other
  call: '0x2836fdcd2cefdf731d9a8bf9c077df7df303b8b9'
  data: '0x9e625f6c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000008a9d15495e1d9cddccbd56f547054ab1f76b8aaa0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000004157f99f1c5e37318f654ee74dd6aba4713a76eac4b502eee1b5bd952e2c35c85e1ec48daeef4e0e5ff99bc96f629960e9a4e4eb1e385cba56200ba9eff4780f541c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2836fdcd2cefdf731d9a8bf9c077df7df303b8b9':
      code: '0xef010016344ea95e25505d9c72c4be0a0d0719f651c5f0'
  reverts_with: Only admin
  says: the same transfer signed by another key reverts with 'Only admin'
  for:
  - evidence-2
  - justification
  - what
- id: bfown
  call: '0x2836fdcd2cefdf731d9a8bf9c077df7df303b8b9'
  data: '0xbf104f48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000002836fdcd2cefdf731d9a8bf9c077df7df303b8b90000000000000000000000008a9d15495e1d9cddccbd56f547054ab1f76b8aaa00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041a7fbbf15097871fea193b0183883c35b57f7da4c9cadeb7050a311f7c0ac09826c922241bf1486d0a240e9710647747f4c9879640b51f85bfd3207c818339f921b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2836fdcd2cefdf731d9a8bf9c077df7df303b8b9':
      code: '0xef010016344ea95e25505d9c72c4be0a0d0719f651c5f0'
  is: 0x
  says: a second signed transfer entry point accepts the account's own key
  for:
  - what
- id: bfother
  call: '0x2836fdcd2cefdf731d9a8bf9c077df7df303b8b9'
  data: '0xbf104f48000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000002836fdcd2cefdf731d9a8bf9c077df7df303b8b90000000000000000000000008a9d15495e1d9cddccbd56f547054ab1f76b8aaa00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041bd39f26c890aa2dfa7b1c7d8221baf8b5aa8a3a6997640bdd9cb2acb92da7ed40217cd5f4e2a7906ed5d356933a2202bfea516d4ed9e81de67d36cd3c84ad8361c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2836fdcd2cefdf731d9a8bf9c077df7df303b8b9':
      code: '0xef010016344ea95e25505d9c72c4be0a0d0719f651c5f0'
  reverts_with: Only admin
  says: the second signed transfer entry point refuses another key's signature
  for:
  - what
- id: swap-other
  call: '0x2836fdcd2cefdf731d9a8bf9c077df7df303b8b9'
  data: '0x9aebfad600000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000008a9d15495e1d9cddccbd56f547054ab1f76b8aaa00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x2836fdcd2cefdf731d9a8bf9c077df7df303b8b9':
      code: '0xef010016344ea95e25505d9c72c4be0a0d0719f651c5f0'
  reverts_with: Only admin
  says: the swap entry point reverts 'Only admin' for a signature that does not recover to the account
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16344ea95e25505d9c72c4be0a0d0719f651c5f0'
  is: '0'
  says: the address holds 0 ETH
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-16344ea9, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-166, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x16344ea9 is 8,867 bytes of unverified EIP-7702 account logic (not a 23-byte delegation), with
    11 other addresses running its code; its signed calls recover with ecrecover and require the recovered address
    to equal the address the code runs at, and it has no ERC-1271 path; an account that takes it as real code loses
    those calls and EIP-3607 stops it sending, while a delegation keeps working. Re-rated LOW to INFORMATIONAL (PQ-20
    migration notice), impact liveness: the logic address holds 0 ETH and no delegating account''s value is shown
    here. Action: keep the delegation or move to logic with another key before taking real code. Refuter agreed
    with no objections; reader read the sheet, no corrections.'
- who: "reader-166"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run: the 8,867-byte unverified logic compares the recovered signer with ADDRESS at three sites, has no ERC-1271 selector, and own-key vs other-key overridden calls differ."
  claims: "91e82b9c460d5d4ffe76c61e50c01f7c0afd15da872109ede538013a426768cc"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "f2eb1a536ba23077728a9ca990239949e7f8ba6bb0591ae3c8398efbe06b0405"
related: []
---

## What happens

This address is the account logic itself: 8,867 bytes of code, not an EIP-7702 delegation. Its signed calls run only when ecrecover returns the account's own address. An account taking this logic as real code loses these calls and cannot send transactions; a delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x16344ea95e25505d9c72c4be0a0d0719f651c5f0#code) compares each recovered signer with the address it runs at and has no ERC-1271 function.
- With this code as a delegation, [a transfer](https://etherscan.io/address/0x16344ea95e25505d9c72c4be0a0d0719f651c5f0) runs with the account's own key and reverts 'Only admin' for another key.
- The [address](https://etherscan.io/address/0x16344ea95e25505d9c72c4be0a0d0719f651c5f0) holds 8,867 bytes of logic code and 0 ETH.

## Reviewer notes

### Mechanism

The address holds 8,867 bytes of unverified runtime code (code; not a delegation; nonce 1). Its five selectors are 0x9e625f6c transfer(address,address,bytes), 0xbf104f48 (address,address,address,bytes), 0x9aebfad6 (three arrays, address, bytes) and two batch helpers 0x11e7c58e and 0x874988d8 that forward calls to a caller-supplied array of addresses. The three signed paths load r, s, v from a bytes argument, hash their arguments with keccak256, call ecrecover (0x01) with all gas, and compare the result with ADDRESS: 0x9e625f6c over keccak256(abi.encodePacked(arg0, arg1)), 0xbf104f48 over keccak256(abi.encodePacked(arg0, arg1, arg2)), and 0x9aebfad6 in internal helper 0xe40. A mismatch reverts 'Only admin'. 0x9e625f6c then sends SELFBALANCE by a 2,300-gas call when arg0 is zero, or calls token.transfer(arg1, balanceOf(ADDRESS)); 0xbf104f48 calls the token's transferFrom; 0x9aebfad6 approves and swaps through the Uniswap V2 router. The code has no SLOAD, SSTORE, owner, stored key or ERC-1271 selector. Under EIP-8151 ecrecover returns nothing for an account with real code, so the comparison never matches; an EIP-7702 delegation still recovers, and EIP-3607 stops an account with real code sending transactions. Checks own/other and bfown/bfother run on a throwaway account 0x2836fdcd...b8b9 with the code overridden to 0xef0100...c5f0: the same digest signed by its key passes, another key reverts 'Only admin'.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: another key, owner or stored signer: no SLOAD or SSTORE opcode, no owner function and no ERC-1271 selector (no1271); all three ecrecover sites compare the result with ADDRESS (selfcmp), and another key's signature reverts 'Only admin' (other, bfother).
- Ruled out: a direct call without a signature: the two batch helpers only call the addresses in the caller's array with the caller's arguments; aimed back at this account they reach the same signed functions and still need the account's own signature.
- Ruled out: a fixed gas amount: GAS precedes each STATICCALL (ecr), so recovery forwards all gas; nothing fails with nobody migrating.
- Ruled out: the amended EIP-8151 vouch: this code has no function that vouches for a signature in the same transaction.
- Ruled out: an account that keeps the delegation: EIP-8151 still recovers a delegation indicator, so the checks keep passing (eip).
- Ruled out: the address in use: 0 ETH (bal), nonce 1 (nonce), no verified source, 0 calls in the 90 days recorded for the row; 11 other addresses run this code.
- Ruled out: a fault usable today: none found; every path that moves this account's ETH or tokens is behind the own-key check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 12 -> 1 (#3670): the 11 accounts that delegate to this logic are on contract-4ef12957.

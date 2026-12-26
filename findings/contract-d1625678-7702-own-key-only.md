---
id: contract-d1625678-7702-own-key-only
format: 2
title: Account's own-key-only delegate logic locks its funds as real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account takes this logic as real code.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-20
block: 26668129
contract:
  address: '0xd1625678f9c04acc04e0004136a44f4ffa40456b'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xd1625678f9c04acc04e0004136a44f4ffa40456b#code
  proxy_of: null
  copies: 11
  family: '0xd325fc8969cf25b1b1e96d9ba34ac3d09a2d7005858e40400f36a6b7e47c34d3'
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
action: Keep the EIP-7702 delegation, or move to logic with another key, before giving this account real code.
evidence_level: bytecode
sources:
- who: skylenet:T-01a290a0-3954-721a-811d-75f7ec150eb8, Amazon Ergo
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegate's bytecode, read at 26,668,129, gates every value-moving path on the account's own call, the EntryPoint running its own-key check, or a recovery equal to the account."
  claims: "17747a5f7052b5aa27fcf6e35795e4b5ba277fe8c3994fba20e6a0b9e65e3e72"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 11, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "1c58bfb78b413c25b656616ccacab80a0b29dec6fd756d6d482efd89cad62f5e"
related: []
checks:
- id: deleg
  code: '0xd1625678f9c04acc04e0004136a44f4ffa40456b'
  is: delegation
  target: '0x4caeaa1509795fe3fad3300bf2ac791e7985bc85'
  says: the account's code is an EIP-7702 delegation to 0x4caeaa15
  for:
  - what
  - justification
  - action
  - evidence-2
- id: nonce
  nonce: '0xd1625678f9c04acc04e0004136a44f4ffa40456b'
  is: 1
  says: the account's transaction nonce is 1
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd1625678f9c04acc04e0004136a44f4ffa40456b'
  is: '20000000000000'
  says: the account holds 0.00002 ETH
  for:
  - evidence-2
- id: impl
  code: '0x4caeaa1509795fe3fad3300bf2ac791e7985bc85'
  is: contract
  bytes: 4367
  says: the delegate is a 4,367-byte contract
  for:
  - what
  - evidence-1
- id: rec
  bytecode: '0x4caeaa1509795fe3fad3300bf2ac791e7985bc85'
  has: 60015afa
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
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
- id: own
  bytecode: '0x4caeaa1509795fe3fad3300bf2ac791e7985bc85'
  has: 6001600160a01b03163014
  says: the recovered address is compared with the address the code runs at
  for:
  - what
  - evidence-1
  - justification
  - action
- id: cmp1271
  bytecode: '0x4caeaa1509795fe3fad3300bf2ac791e7985bc85'
  has: 6001600160a01b03163014
  says: the signature check masks the recovery and compares it with the running address
  for:
  - evidence-1
- id: cmpvu
  bytecode: '0x4caeaa1509795fe3fad3300bf2ac791e7985bc85'
  has: '3091160361045757'
  says: validateUserOp reverts unless the user operation's sender is the running address
  for:
  - evidence-1
  - what
- id: execstranger
  call: '0xd1625678f9c04acc04e0004136a44f4ffa40456b'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dEaD000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x5c427cd9'
  says: execute reverts UnauthorizedCaller for a stranger
  for:
  - what
- id: execself
  call: '0xd1625678f9c04acc04e0004136a44f4ffa40456b'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dEaD000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd1625678f9c04acc04e0004136a44f4ffa40456b'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: execute succeeds when the account itself makes the call
  for:
  - what
- id: tokusdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd1625678f9c04acc04e0004136a44f4ffa40456b'
  is: '30000'
  says: the account holds 0.03 USDC
  for:
  - evidence-2
- id: epcaller
  bytecode: '0x4caeaa1509795fe3fad3300bf2ac791e7985bc85'
  has: 7f0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da0328116330361048857
  says: validateUserOp reverts unless the caller is the EntryPoint v0.7
  for:
  - notes
- id: execguard
  bytecode: '0x4caeaa1509795fe3fad3300bf2ac791e7985bc85'
  has: 337f0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da0326001600160a01b03161415
  says: execute and executeBatch run only when the caller is the EntryPoint or the account itself
  for:
  - notes
- id: notdelegate
  bytecode: '0x4caeaa1509795fe3fad3300bf2ac791e7985bc85'
  has: 307f0000000000000000000000004caeaa1509795fe3fad3300bf2ac791e7985bc856001600160a01b031614610e0e57
  says: the code reverts when it runs at the delegate's own address
  for:
  - notes
---





## What happens

This account delegates through EIP-7702 to logic that accepts only the account's own key. As a delegation it keeps working. As real code the account can no longer authorise anything and, with code, it cannot send transactions, so what it holds locks.

## Evidence

- The [delegate code](code/236214db79ab83552819252b8616e9f8b4e39eb32ffe831a6726ea74e3048791.sol) recovers a signer and compares it with the address it runs at.
- The [account](https://etherscan.io/address/0xd1625678f9c04acc04e0004136a44f4ffa40456b) delegates to this logic, has nonce 1 and holds 0.00002 ETH and 1 priced token.

## Reviewer notes

### Mechanism

In the bytecode, validateUserOp runs only when the caller is the EntryPoint v0.7 (0x0000000071727De22E5E9d8BAf0edAc6f37da032) and the operation's sender is the account. It accepts only execute or executeBatch call data. It takes a 71-byte signature (a 6-byte nonzero validUntil, then 65 bytes of ECDSA), recovers a signer over an EIP-712 digest and compares it with address(this). isValidSignature also compares its recovery with address(this). execute and executeBatch run only when the caller is the EntryPoint or the account itself. No stored key or other signer path stands beside the account's own key: the code has no SLOAD, SSTORE or DELEGATECALL, and it reverts when called at the delegate's own address, so it works only through a delegation. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account can no longer authorise anything.

### Checks

- value.usd rounds to 0; the account still holds 0.00002 ETH and 0.03 USDC.
- At block 26,668,129: the account's code is an EIP-7702 delegation to 0x4caeaa1509795fe3fad3300bf2ac791e7985bc85; the delegate's runtime code is 4,367 bytes. The account has nonce 1 and holds 0.00002 ETH and 1 priced token.
- Accounts on this delegate: 11 at the list's block, by XATU's code changes, each read on the node. The first count was 7: 6 from public Xatu type-4 authorizations since 2026-10-20 (latest authorization per authority), plus the study's family-richest account, which delegates here. 2 of the accounts read already have a card, an entry or a row and are left as they are.
- The logic is read as own-key-only: the account card circle-singleowner7702account-07052f21-7702-own-key-only and reader-69 read the same code: validateUserOp compares with the account itself, and execute runs only for the EntryPoint or the account.
- Public Xatu's authorization columns start on 2026-10-20; accounts that delegated earlier and still hold the delegation are not in this count.

### History

- 2026-12-20: found by task #3824 from public Xatu type-4 authorizations since 2026-10-20; scaffolded by tools/new_finding.py at block 26,668,129; the logic was first read from #3733's decompiled code and the earlier account cards of the same code, and was then confirmed from the bytecode, where the decompile inverts the delegate-address guard and the EntryPoint caller check.
- 2026-12-20: #3864: second reading from the runtime bytecode of the delegate at block 26,668,129: every value-moving path needs a recovery equal to the account, the account's own call, or the fixed EntryPoint running this logic's own-key check; corrections: the decompile inverts the delegate-address and EntryPoint guards; three bytecode checks back the bytecode's direction; `copies` is the finder's count and stays unconfirmed until its list is published.
- 2026-12-24: copies 7 -> 11, every account on the delegate at block 26,438,999 (#3670).

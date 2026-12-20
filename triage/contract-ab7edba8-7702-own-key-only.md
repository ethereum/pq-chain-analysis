---
id: contract-ab7edba8-7702-own-key-only
format: 2
title: Account's own-key-only delegate logic locks its funds as real code
status: candidate
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account takes this logic as real code.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-20
block: 26668129
contract:
  address: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xab7edba8ea85392d9fdb47dad5724824a426b914#code
  proxy_of: null
  copies: 1
  family: '0xc92577d84ce0d69a1cd2d7a6beb057909abd0e0942d595a5ad4ffee12240d394'
  upgradeable: null
  admin: null
value:
  usd: 2842817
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
reviews: []
related: []
checks:
- id: deleg
  code: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  is: delegation
  target: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  says: the account's code is an EIP-7702 delegation to 0xa845c743
  for:
  - what
  - justification
  - action
  - evidence-2
- id: nonce
  nonce: '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  is: 28
  says: the account's transaction nonce is 28
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  is: '1818282461600527150089'
  says: the account holds 1,818.28 ETH
  for:
  - evidence-2
- id: impl
  code: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  is: contract
  bytes: 2303
  says: the delegate is a 2,303-byte contract
  for:
  - what
  - evidence-1
- id: rec
  bytecode: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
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
  bytecode: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  has: 6000516001600160a01b03163014
  says: the recovered address is compared with the address the code runs at
  for:
  - what
  - evidence-1
  - justification
  - action
- id: noexec
  selector: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  fn: execute(address,uint256,bytes)
  absent: 'true'
  says: the logic has no execute function that the EntryPoint or the account could call without the validator
  for:
  - what
- id: noexecop
  selector: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  fn: executeUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  absent: 'true'
  says: the logic has no executeUserOp entry
  for:
  - notes
- id: simgate
  bytecode: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  has: 336100e457
  says: the unsigned batch function jumps to the InvalidSender revert whenever the caller is not zero
  for:
  - what
- id: valself
  bytecode: '0x380ff86716cf5911b1d770ed53b74e524a8e5e25'
  has: 5b6001600160a01b03908116911603610c8557565b604051638baa579f60e01b8152600490fd
  says: the validator reverts unless a recovered address is the expected one
  for:
  - evidence-1
  - what
- id: valcaller
  bytecode: '0x380ff86716cf5911b1d770ed53b74e524a8e5e25'
  has: 33610c4e56
  says: the validator checks the second signature against CALLER, the account itself
  for:
  - action
  - evidence-1
  - what
- id: valcall
  bytecode: '0xa845c74344fc9405b1fcf712f04668979573c1bf'
  has: 7f000000000000000000000000380ff86716cf5911b1d770ed53b74e524a8e5e256001600160a01b03165af1
  says: the relayed batch calls the validator fixed in the logic before running the calls
  for:
  - evidence-1
- id: valsigner
  bytecode: '0x380ff86716cf5911b1d770ed53b74e524a8e5e25'
  has: 5b60015490939084906001600160a01b0316610c4e56
  says: the validator checks the first signature against its stored co-signer
  for:
  - evidence-1
  - what
- id: tokweth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  is: '100000000000'
  says: the account holds 0 WETH
  for:
  - evidence-2
- id: tokdai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab7edba8ea85392d9fdb47dad5724824a426b914'
  is: '137994842'
  says: the account holds 0 DAI
  for:
  - evidence-2
---


## What happens

This account delegates through EIP-7702 to logic that accepts only the account's own key. As a delegation it keeps working. As real code the account can no longer authorise anything and, with code, it cannot send transactions, so what it holds locks.

## Evidence

- The [delegate code](code/e8a65d1e2f25056ad25ab39c2694e190633e926236877071662ac1e4220e9caa.sol) recovers a signer and compares it with the address it runs at.
- The [account](https://etherscan.io/address/0xab7edba8ea85392d9fdb47dad5724824a426b914) delegates to this logic, has nonce 28 and holds 1,818.28 ETH and 2 priced tokens.

## Reviewer notes

### Mechanism

The decompiled validateUserOp recovers a signer and compares it with address(this); the unsigned batch function reverts unless the account calls, and no execute or executeUserOp entry exists. Relayed batches call the validator fixed in the logic, which checks one signature against its stored co-signer and a second against CALLER, the account itself. No stored key or other signer replaces the account's own key. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account can no longer authorise anything.

### Checks

- At block 26,668,129: the account's code is an EIP-7702 delegation to 0xa845c74344fc9405b1fcf712f04668979573c1bf; the delegate's runtime code is 2,303 bytes. The account has nonce 28 and holds 1,818.28 ETH and 2 priced tokens.
- Accounts on this delegate: 1: 0 from public Xatu type-4 authorizations since 2026-10-20 (latest authorization per authority), plus the study's family-richest account, which delegates here. 0 of the accounts read already have a card, an entry or a row and are left as they are.
- The logic is read as own-key-only: the account card contract-86689f69-7702-own-key-only reads the same code: one recovery compares with ADDRESS, and the relayed validator checks its second signature against CALLER.
- Public Xatu's authorization columns start on 2026-10-20; accounts that delegated earlier and still hold the delegation are not in this count.

### History

- 2026-12-20: found by task #3824 from public Xatu type-4 authorizations since 2026-10-20; scaffolded by tools/new_finding.py at block 26,668,129; the logic is read from #3733's decompiled code and the earlier account cards of the same code.

---
id: contract-b0991ab7-7702-own-key-only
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
  address: '0xb0991ab7a760c356fe3b142e3535483e671657da'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x4caeaa1509795fe3fad3300bf2ac791e7985bc85#code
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
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0xb0991ab7a760c356fe3b142e3535483e671657da'
  is: delegation
  target: '0x4caeaa1509795fe3fad3300bf2ac791e7985bc85'
  says: the account's code is an EIP-7702 delegation to 0x4caeaa15
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0xb0991ab7a760c356fe3b142e3535483e671657da'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb0991ab7a760c356fe3b142e3535483e671657da'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own1271
  call: '0xb0991ab7a760c356fe3b142e3535483e671657da'
  data: '0x1626ba7ea585692b73e82213c4bdc55cb8f8bc02ae13053df0329dd6d3cbae48c9e5b92000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041df145e808c19e1d4b15d04a18433de6afa54b58a416cd2f5102871e9d2d6f71b0fd1238b9d744a35d3445d374e2a23fe6484bcb2ebeb8046f4ae2de36b1295621c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0xb0991ab7a760c356fe3b142e3535483e671657da'
  data: '0x1626ba7ea585692b73e82213c4bdc55cb8f8bc02ae13053df0329dd6d3cbae48c9e5b92000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041b87626f67c969cf9bd750cd438305bf1fd7db186ee83bdbc0537874d60c3d6b82574c56214a31f6cf2ba5c640a6a1a0b67877c0bebbfee75e9078b285de12f9a1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x996e3905ce8c732882021b27994837049ccf57a454f8acda948c3dca2d8df51e'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x4caeaa1509795fe3fad3300bf2ac791e7985bc85'
  has: 60820152600092839182805260015afa156110c1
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
- id: batch-stranger
  call: '0xb0991ab7a760c356fe3b142e3535483e671657da'
  data: '0x34fcd5be00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x5c427cd9'
  says: 'executeBatch from a stranger reverts UnauthorizedCaller'
  for: [notes]
- id: exec-stranger
  call: '0xb0991ab7a760c356fe3b142e3535483e671657da'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x5c427cd9'
  says: 'execute from a stranger reverts UnauthorizedCaller'
  for: [notes]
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
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the delegate's writing entry points all need the account's own signature or call, as the stranger and self probes show."
  claims: "31f95f3855425cb75450e2862d6360d9057190b02f4b146816ca93b8ad2ccb76"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [account](https://etherscan.io/address/0xb0991ab7a760c356fe3b142e3535483e671657da)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x996e3905ce8c732882021b27994837049ccf57a454f8acda948c3dca2d8df51e) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x4caeaa1509795fe3fad3300bf2ac791e7985bc85#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0xb0991ab7a760c356fe3b142e3535483e671657da) delegates to this code, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x4caeaa1509795fe3fad3300bf2ac791e7985bc85 (unverified). From the decompiled code: validateUserOp (0x19822f7c) and the execute functions answer only EntryPoint 0.7 or the account itself; isValidSignature checks a replay-safe hash of the message (getReplaySafeMessageHash) against the account's own address. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; it holds nothing priced, so the loss is its signatures.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 1 new accounts delegating to 0x4caeaa1509795fe3fad3300bf2ac791e7985bc85; type-4 authorizations since 2026-10-20 show 6 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x996e3905ce8c732882021b27994837049ccf57a454f8acda948c3dca2d8df51e: the hash keccak256(0x05 || rlp([1, delegate, 0])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Every entry point read: in the delegate's dispatcher only execute (0xb61d27f6), executeBatch (0x34fcd5be) and validateUserOp (0x19822f7c) write; a stranger's execute and executeBatch revert UnauthorizedCaller (exec-stranger, batch-stranger). The rest are views or token callbacks.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 13 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): every entry point read; the open question is settled in Checks.
- 2026-12-24: copies 1 -> 11, every account on the delegate at block 26,438,999 (#3670).

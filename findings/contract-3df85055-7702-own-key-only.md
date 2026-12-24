---
id: contract-3df85055-7702-own-key-only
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
  address: '0x3df85055a0455233bb0cb48695279259da4afb47'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x3df85055a0455233bb0cb48695279259da4afb47#code
  proxy_of: null
  copies: 16
  family: '0x2491d22db28e65ffd60fdf47c077a8759adc795fd95090d464b28c2149f5a0c4'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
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
  note: "tools/verify_card.py, another model, from --prepare: Delegate 0xd2b71fcf equals 0x490aac77 except its validator 0x7d74fcde, which equals 0x696ada22 except the domain separator and still checks the second signature against CALLER, the account."
  claims: "0295b8ca9b20cc98df407475438d241b0d80728257de254cf9c2ad70c042d06e"
related: []
checks:
- id: deleg
  code: '0x3df85055a0455233bb0cb48695279259da4afb47'
  is: delegation
  target: '0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28'
  says: the account's code is an EIP-7702 delegation to 0xd2b71fcf
  for:
  - what
  - justification
  - action
  - evidence-2
- id: nonce
  nonce: '0x3df85055a0455233bb0cb48695279259da4afb47'
  is: 3
  says: the account's transaction nonce is 3
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3df85055a0455233bb0cb48695279259da4afb47'
  is: '30692109000'
  says: the account holds 0 ETH
  for:
  - evidence-2
- id: impl
  code: '0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28'
  is: contract
  bytes: 2725
  says: the delegate is a 2,725-byte contract
  for:
  - what
  - evidence-1
- id: rec
  bytecode: '0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28'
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
  bytecode: '0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28'
  has: 5f516001600160a01b03163014
  says: the recovered address is compared with the address the code runs at
  for:
  - what
  - evidence-1
  - justification
  - action
- id: noexec
  selector: '0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28'
  fn: execute(address,uint256,bytes)
  absent: 'true'
  says: the logic has no execute function that the EntryPoint or the account could call without the validator
  for:
  - what
- id: noexecop
  selector: '0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28'
  fn: executeUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  absent: 'true'
  says: the logic has no executeUserOp entry
  for:
  - notes
- id: valself
  bytecode: '0x7d74fcdeaa84dfaf1388019be0604b05c379fa04'
  has: 6001600160a01b0390811691160361144a57565b638baa579f
  says: the validator reverts InvalidSignature unless the second recovered address equals CALLER
  for:
  - evidence-1
  - what
- id: valcaller
  bytecode: '0x7d74fcdeaa84dfaf1388019be0604b05c379fa04'
  has: '33611419'
  says: the validator checks the second signature against CALLER, the account itself
  for:
  - action
  - evidence-1
  - what
- id: toksteth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3df85055a0455233bb0cb48695279259da4afb47'
  is: '1'
  says: the account holds 0 stETH
  for:
  - evidence-2
- id: valaddr
  bytecode: '0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28'
  has: 7f0000000000000000000000007d74fcdeaa84dfaf1388019be0604b05c379fa04
  says: the delegate calls a constant validator 0x7d74fcde, not one from storage
  for:
  - notes
- id: nosigbatch
  bytecode: '0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28'
  has: 336100ef57
  says: the unsigned batch functions revert for any non-zero caller
  for:
  - notes
---


## What happens

This account delegates through EIP-7702 to logic that accepts only the account's own key. As a delegation it keeps working. As real code the account can no longer authorise anything and, with code, it cannot send transactions, so what it holds locks.

## Evidence

- The [delegate code](code/9e399d76ccad82d8e070857afde3f16f10231ca9c0bfb9c1c319ddbbf7037cde.sol) recovers a signer and compares it with the address it runs at.
- The [account](https://etherscan.io/address/0x3df85055a0455233bb0cb48695279259da4afb47) delegates to this logic, has nonce 3 and holds 0 ETH and 1 priced token.

## Reviewer notes

### Mechanism

The decompiled validateUserOp (selector 0x19822f7c) recovers a signer and compares it with address(this); the unsigned batch functions 0xf0513f6e and 0x3b135650 revert for every caller other than address zero (their only guard is CALLER at 0x00cd and 0x0318, error 0xddb5de5e), so they never run on chain, and no execute or executeUserOp entry exists. Relayed batches go through the validator 0x7d74fcdeaa84dfaf1388019be0604b05c379fa04 fixed in the logic, which needs one signature from a co-signer listed in its storage (changeable by its owner) and a second that recovers to the account itself (CALLER); its owner cannot change that second requirement. No stored key or other signer replaces the account's own key: the co-signer is required in addition, and isValidSignature (0x1626ba7e) also accepts only a 64-byte signature that recovers to the account. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account can no longer authorise anything.

### Checks

- At block 26,668,129: the account's code is an EIP-7702 delegation to 0xd2b71fcf23e5e99e0a7a4f52f276ef9b9adadc28; the delegate's runtime code is 2,725 bytes. The account has nonce 3 and holds 0 ETH and 1 priced token.
- Accounts on this delegate: 3 from public Xatu type-4 authorizations since 2026-10-20 (latest authorization per authority). 1 of the accounts read already have a card, an entry or a row and are left as they are.
- The logic is read as own-key-only: the delegate's code equals 0x490aac77 (read by card contract-b122017e-7702-own-key-only) except the validator constant and the metadata hash. Its validator 0x7d74fcde equals 0x490aac77's validator 0x696ada22 except the EIP-712 domain separator constant, the metadata hash, and instruction order in the signer-only sweep of its own ETH balance; the second signature is still checked against CALLER. At block 26,668,129 the validator's owner() is 0x892afe25be91699b45c8bd618504aca4cb815ac0, it lists 4 co-signers and is not paused.
- Public Xatu's authorization columns start on 2026-10-20; accounts that delegated earlier and still hold the delegation are not in this count.

### History

- 2026-12-20: task #3824, from Xatu type-4 authorizations since 2026-10-20; scaffolded at block 26,668,129; the logic is read from #3733's decompiled code and the earlier account cards of the same code.
- 2026-12-20: #3864: second reading from the runtime bytecode of the delegate and of its fixed validator 0x7d74fcde at block 26,668,129: every value-moving path needs a recovery equal to the account, the account's own call, or the fixed EntryPoint running this logic's own-key check; corrections: the validator is 0x7d74fcde, not 0x696ada22, the unsigned batch functions run only for caller zero, the validator's owner can change only the co-signer list; `copies` is the finder's count and stays unconfirmed until its list is published.
- 2026-12-24: copies 3 -> 16 (#3670).

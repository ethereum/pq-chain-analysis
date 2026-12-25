---
id: contract-ab34b69b-7702-own-key-only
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
  address: '0xab34b69b062007ef0d3c7b57a75b9a67dcc16e18'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xab34b69b062007ef0d3c7b57a75b9a67dcc16e18#code
  proxy_of: null
  copies: 142068
  family: '0xc4ccbe092743099a70ae6a593d1eb2c827b3fec98da78fef9063a2d5e4a10699'
  upgradeable: null
  admin: null
value:
  usd: 10161274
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
  note: "tools/verify_card.py, another model, from --prepare: Delegate 0x490aac77 code at 26,668,129: every value path needs a recovery equal to the account (0x094e, validator 0x696ada22 checks CALLER) or caller zero; none runs without the account's key."
  claims: "b37d3e629df553acd15b5a557907d7aae5351e8c79ffd2ecbe4260875165c91d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (30,924 to 142,068) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "1b844ac12e8f59d80165699774fd6fe1347223d4b77248991718ac593081db1d"
related: []
checks:
- id: deleg
  code: '0xab34b69b062007ef0d3c7b57a75b9a67dcc16e18'
  is: delegation
  target: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  says: the account's code is an EIP-7702 delegation to 0x490aac77
  for:
  - what
  - justification
  - action
  - evidence-2
- id: nonce
  nonce: '0xab34b69b062007ef0d3c7b57a75b9a67dcc16e18'
  is: 100
  says: the account's transaction nonce is 100
  for:
  - evidence-2
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xab34b69b062007ef0d3c7b57a75b9a67dcc16e18'
  is: '387395535435542020'
  says: the account holds 0.387396 ETH
  for:
  - evidence-2
- id: impl
  code: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  is: contract
  bytes: 2725
  says: the delegate is a 2,725-byte contract
  for:
  - what
  - evidence-1
- id: rec
  bytecode: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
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
  bytecode: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  has: 5f516001600160a01b03163014
  says: the recovered address is compared with the address the code runs at
  for:
  - what
  - evidence-1
  - justification
  - action
- id: noexec
  selector: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  fn: execute(address,uint256,bytes)
  absent: 'true'
  says: the logic has no execute function that the EntryPoint or the account could call without the validator
  for:
  - what
- id: noexecop
  selector: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  fn: executeUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  absent: 'true'
  says: the logic has no executeUserOp entry
  for:
  - notes
- id: valself
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: 6001600160a01b0390811691160361144d57565b638baa579f
  says: the validator reverts InvalidSignature unless the second recovered address equals CALLER
  for:
  - evidence-1
  - what
- id: valcaller
  bytecode: '0x696ada227454bd0bf38e8605ab7bacc02a293605'
  has: 3361141c
  says: the validator checks the second signature against CALLER, the account itself
  for:
  - action
  - evidence-1
  - what
- id: tokusdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab34b69b062007ef0d3c7b57a75b9a67dcc16e18'
  is: '10167810213631'
  says: the account holds 10,167,810.21 USDT
  for:
  - evidence-2
- id: tokshib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab34b69b062007ef0d3c7b57a75b9a67dcc16e18'
  is: '18858441518688000000'
  says: the account holds 18.8584 SHIB
  for:
  - evidence-2
- id: tokcrvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xab34b69b062007ef0d3c7b57a75b9a67dcc16e18'
  is: '100000000000000'
  says: the account holds 0.0001 crvUSD
  for:
  - evidence-2
- id: valaddr
  bytecode: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  has: 7f000000000000000000000000696ada227454bd0bf38e8605ab7bacc02a293605
  says: the delegate calls a constant validator 0x696ada22, not one from storage
  for:
  - notes
- id: nosigbatch
  bytecode: '0x490aac77c960b0569c8e446ac7e12490bd44ca1d'
  has: 336100ef57
  says: the unsigned batch functions revert for any non-zero caller
  for:
  - notes
---


## What happens

This account delegates through EIP-7702 to logic that accepts only the account's own key. As a delegation it keeps working. As real code the account can no longer authorise anything and, with code, it cannot send transactions, so what it holds locks.

## Evidence

- The [delegate code](code/64e773032629ad58a69738c7a4e2daaf75ed054ec14e2f69496c3bfce247e48a.sol) recovers a signer and compares it with the address it runs at.
- The [account](https://etherscan.io/address/0xab34b69b062007ef0d3c7b57a75b9a67dcc16e18) delegates to this logic, has nonce 100 and holds 0.387396 ETH and 3 priced tokens.

## Reviewer notes

### Mechanism

The decompiled validateUserOp (selector 0x19822f7c) recovers a signer and compares it with address(this); the unsigned batch functions 0xf0513f6e and 0x3b135650 revert for every caller other than address zero (their only guard is CALLER at 0x00cd and 0x0318, error 0xddb5de5e), so they never run on chain, and no execute or executeUserOp entry exists. Relayed batches go through the validator fixed in the logic, which needs one signature from a co-signer listed in its storage (changeable by its owner) and a second that recovers to the account itself (CALLER); its owner cannot change that second requirement. No stored key or other signer replaces the account's own key: the co-signer is required in addition, and isValidSignature (0x1626ba7e) also accepts only a 64-byte signature that recovers to the account. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code the account can no longer authorise anything.

### Checks

- At block 26,668,129: the account's code is an EIP-7702 delegation to 0x490aac77c960b0569c8e446ac7e12490bd44ca1d; the delegate's runtime code is 2,725 bytes. The account has nonce 100 and holds 0.387396 ETH and 3 priced tokens.
- Accounts on this delegate: 30,924: 30,923 from public Xatu type-4 authorizations since 2026-10-20 (latest authorization per authority), plus the study's family-richest account, which delegates here. 2 of the accounts read already have a card, an entry or a row and are left as they are.
- The logic is read as own-key-only: the account card contract-b122017e-7702-own-key-only reads the same code: one recovery compares with ADDRESS, and the relayed validator needs the account's own signature.
- Public Xatu's authorization columns start on 2026-10-20; accounts that delegated earlier and still hold the delegation are not in this count.

### History

- 2026-12-20: found by task #3824 from public Xatu type-4 authorizations since 2026-10-20; scaffolded by tools/new_finding.py at block 26,668,129; the logic is read from #3733's decompiled code and the earlier account cards of the same code.
- 2026-12-20: #3864: second reading from the runtime bytecode of the delegate and of its fixed validator 0x696ada22 at block 26,668,129: every value-moving path needs a recovery equal to the account, the account's own call, or the fixed EntryPoint running this logic's own-key check; corrections: the unsigned batch functions run only for caller zero, the validator is a constant, its owner can change only the co-signer list; `copies` is the finder's count and stays unconfirmed until its list is published.
- 2026-12-24: copies 30,924 -> 142,068, every account on the delegate at block 26,668,129 (#3670).

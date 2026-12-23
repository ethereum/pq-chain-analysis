---
id: contract-fc3c7f62-own-signature-only-exit
format: 2
title: Key holders who take real code can no longer take this contract's ETH
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until a key's account takes real code; then it cannot take the ETH, and the other
  key can take it all.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  code: bytecode
  code_url: https://etherscan.io/address/0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4#code
  copies: 1
  admin: '0xd6f0d5c36790830a09333215da18d3427c94923e'
value:
  usd: 67
  basis: held
activity:
  txs_90d: 226
impact: funds-locked
action: Take the ETH out before either key's account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  is: contract
  bytes: 10881
  says: the address runs 10,881 bytes of its own code, not a delegation
  for:
  - evidence-1
  - what
- id: hash
  storage: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  slot: '0x06'
  is: '0x83d2ba6724ab45234ff0755c33459a13c50d5d6a41b23a681e959370565423f2'
  says: storage slot 6 holds the one message hash both stored signatures sign
  for:
  - evidence-1
  - what
- id: v1
  storage: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  slot: '0x09'
  is: '0x1b'
  says: storage slot 9 holds the first stored signature's v, 27
  for:
  - what
- id: r1
  storage: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  slot: '0x07'
  is: '0x33900d3b85a3117d74aab99b8930a2579f377c746eece4c2f233f2f210a5daea'
  says: storage slot 7 holds the first stored signature's r
  for:
  - what
- id: s1
  storage: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  slot: '0x08'
  is: '0x50c34bd6bde10661fdad342a29bf08a856bc8a881180ac382a33d0e423866953'
  says: storage slot 8 holds the first stored signature's s
  for:
  - what
- id: v2
  storage: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  slot: '0x0c'
  is: '0x1b'
  says: storage slot 12 holds the second stored signature's v, 27
  for:
  - what
- id: r2
  storage: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  slot: '0x0a'
  is: '0xf6e9a1350a0d587c8624d12f3315ef07542eafb9b1b78e6ed546d7a56c968057'
  says: storage slot 10 holds the second stored signature's r
  for:
  - what
- id: s2
  storage: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  slot: '0x0b'
  is: '0x6f6574e2c56910ac8c736ce48a5179a64e75eb95e226c70e8a351ce016936e76'
  says: storage slot 11 holds the second stored signature's s
  for:
  - what
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x83d2ba6724ab45234ff0755c33459a13c50d5d6a41b23a681e959370565423f2000000000000000000000000000000000000000000000000000000000000001b33900d3b85a3117d74aab99b8930a2579f377c746eece4c2f233f2f210a5daea50c34bd6bde10661fdad342a29bf08a856bc8a881180ac382a33d0e423866953'
  is: '0x000000000000000000000000b14910bafbf1200766b85217d3e9824ab80b8d6e'
  says: the first stored signature recovers to one account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec2
  call: '0x0000000000000000000000000000000000000001'
  data: '0x83d2ba6724ab45234ff0755c33459a13c50d5d6a41b23a681e959370565423f2000000000000000000000000000000000000000000000000000000000000001bf6e9a1350a0d587c8624d12f3315ef07542eafb9b1b78e6ed546d7a56c9680576f6574e2c56910ac8c736ce48a5179a64e75eb95e226c70e8a351ce016936e76'
  is: '0x0000000000000000000000009bcd8076840378a6edffc97ed824621c48d9104a'
  says: the second stored signature recovers to the other account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: key1
  call: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  data: '0x7556a6ea'
  from: '0xb14910bafbf1200766b85217d3e9824ab80b8d6e'
  is: 0x
  says: the first account calls the ETH function and it succeeds
  for:
  - action
  - justification
  - what
- id: key2
  call: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  data: '0x7556a6ea'
  from: '0x9bcd8076840378a6edffc97ed824621c48d9104a'
  is: 0x
  says: the second account calls the ETH function and it succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stranger
  call: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  data: '0x7556a6ea'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: any other caller reverts on the same function
  for:
  - action
  - justification
  - what
- id: sweep
  tx: '0x0b6180f792d8f02ebcfa83a1f26ad36d2001467dc238f57b98537dce98d1d3a5'
  to: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  ok: true
  says: a transaction to the contract succeeded in the block its balance went to zero
  for:
  - evidence-2
- id: before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  at: 26350982
  is: '4534103474458161670'
  says: the contract's ETH balance just before that call
  for:
  - evidence-2
- id: after
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  at: 26350983
  is: '0'
  says: 'the balance right after it is zero: the call took all of it'
  for:
  - evidence-2
- id: holds
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  is: '37213498367121896'
  says: the ETH balance the contract holds at the pinned block
  for:
  - what
- id: multi
  tx: '0xca9ba923f7e4a5cb86795295032cb64f5d95cf10c3d7cf46d3a0aea5cefe5e87'
  to: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  ok: true
  says: the second account called the contract at block 26,417,051
  for:
  - evidence-3
- id: eoa1
  code: '0xb14910bafbf1200766b85217d3e9824ab80b8d6e'
  is: empty
  says: the first account has no code at the block
  for:
  - evidence-3
- id: eoa2
  code: '0x9bcd8076840378a6edffc97ed824621c48d9104a'
  is: empty
  says: the second account has no code at the block
  for:
  - evidence-3
- id: nonce1
  nonce: '0xb14910bafbf1200766b85217d3e9824ab80b8d6e'
  is: 209
  says: the first key's account has sent 209 transactions
  for:
  - evidence-3
- id: batch-out
  bytecode: '0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4'
  has: 51602001516040516111579190611fb9565b5f6040518083038185875af1
  says: the key's batch function 0xd11633dc makes each call with its value and all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fc3c7f62e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from entry-by-own-signature-only to own-signature-only-exit, PQ-16, INFORMATIONAL, a candidate
    from unverified code: this address has no entry or registration function. The only act its signature gates is
    taking the contract''s ETH: selector 0x7556a6ea recovers the caller from one of two signatures stored in slots
    6-12 and requires the recovered address to equal msg.sender, so a key whose account takes real code can no longer
    take the ETH. The two stored signatures recover to 0xb14910bafbf1200766b85217d3e9824ab80b8d6e and 0x9bcd8076840378a6edffc97ed824621c48d9104a,
    both code-free EOAs, and the constructor writes them with no later SSTORE touching those slots. No unsigned
    path takes the ETH: selector 0xd11633dc and the fallback''s multicall branch re-run the same recover-equals-sender
    check, and Multicall3.tryAggregate sends no value. The path is live: the call at block 26,350,983 swept the
    balance from 4.53 ETH to zero, and the address holds 0.0372 ETH at the block. The refuter agreed with no objection
    and re-ran the two keys, the stranger''s revert, the fallback branches and the sweep itself. The row''s original
    claim (an entry locked out by its own signature) is false, which is why the row moves rather than being kept.'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: selector 0x7556a6ea recovers one of two signatures stored in slots 6-12 and requires the recovered address to be msg.sender before sending SELFBALANCE, the two keys 0xb14910ba and 0x9bcd8076 are code-free EOAs, no other selector or the fallback reaches the ETH without the same check, and a call from one key emptied the balance at block 26,350,983."
  claims: "561ee2ca3d82eab7a16cd87bcba14b41dae6d924742a4065c1234c708f46c40b"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the key holder sends the call itself (the code requires the recovered key to be msg.sender: checks key1, key2, stranger), so its own account, once it has real code, vouches for its stored signature first; 0xd11633dc moves the ETH with all gas (batch-out), so the 2,300-gas transfer is not the only exit."
related: []
---

## What happens

This contract holds ETH that only two accounts can take: it recovers one of two stored signatures and requires the result to be the caller. If one of them takes real code, its recovery returns nothing and it can no longer take the ETH; the other key still can.

## Evidence

- The [contract](https://etherscan.io/address/0xfc3c7f624123ed6950a7037f7cc625f9dd5c62a4#code) is unverified; its ETH function (0x7556a6ea) recovers one of two stored signatures and requires the caller to be that account.
- [A call](https://etherscan.io/tx/0x0b6180f792d8f02ebcfa83a1f26ad36d2001467dc238f57b98537dce98d1d3a5) from one of the two accounts emptied the contract's ETH balance at block 26,350,983.
- Both keys are live accounts with no code: [the second](https://etherscan.io/tx/0xca9ba923f7e4a5cb86795295032cb64f5d95cf10c3d7cf46d3a0aea5cefe5e87) used the contract at block 26,417,051, and [the first](https://etherscan.io/address/0xb14910bafbf1200766b85217d3e9824ab80b8d6e) has sent 209 transactions.

## Reviewer notes

### Mechanism

The dispatcher has sixteen functions. 0x7556a6ea takes no argument: it reads one message hash and two (v, r, s) triples from storage slots 6 to 12, recovers each with ecrecover (a STATICCALL to 0x01 given all gas) and requires one recovered address to be msg.sender; it then sends SELFBALANCE to msg.sender and requires the send to succeed. 0xd11633dc((address,bytes,uint256)[]) runs the same check, then performs each call with its value. The fallback, for a selector whose keccak256 is 0xe9d77342..., runs the same check (the internal function at 0x0909) and delegate-calls Multicall3.tryAggregate; without the check it only logs an event. No function writes slots 6 to 12: the only SSTOREs write the balance and allowance mappings and the owner slot. The owner can only transfer or renounce ownership, and the code has no selfdestruct, so the two keys are fixed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an account with code: none; the recovered address is compared with the caller only.
- Ruled out: another route to the ETH: the multicall 0xd11633dc and the fallback's delegate-call to Multicall3.tryAggregate both run the same two-signature check, and tryAggregate sends no value; the fallback forwards only msg.value.
- Ruled out: the owner: owner() is a live account (nonce 1) that can transfer or renounce ownership, and no owner function moves ETH.
- Ruled out: a fixed gas amount for the recovery: all six ecrecover calls are STATICCALLs given GAS. The sender-gas row on this address covers the tight transaction and is not re-argued here.
- Ruled out: the study's replay 0xca9ba923 with code at the first key still succeeds: the check accepts either key and the caller was the second one, so that run says nothing about the first key.
- Ruled out: an unused address: the contract is called (226 times in the last 90 days) and a sweep of its whole balance ran at block 26,350,983.
- Ruled out: an EIP-7702 delegation: the study's change still recovers a delegation, so this notice is about real code only.

### Questions

- Who sent the ETH this contract holds, and so whose it is: only the two keys can take it and no verified source names a depositor. The fallback logs each sender under topic 0x989e4b60fb62690d7a56060ca5fdd795d2ad8cf6644bd2b3356fc8ad0ed85ffb.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/: the key holder sends the call itself and its own account vouches first.

---
id: contract-1c2b1d69-7702-own-key-only
format: 2
title: Batch-call account logic accepts only its own key, not real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account takes this logic as real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f'
  code: bytecode
  code_url: https://etherscan.io/address/0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f#code
  copies: 7
  family: '0x3394f4d7c2afc1f0142d8920fd28eceb034eb9f35b85f7c44157c9cf837cb9ab'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f'
  is: delegation
  target: '0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4'
  says: the account's code is an EIP-7702 delegation to 0x9831fd65
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - what
- id: nonce
  call: '0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f'
  fn: nonce()(uint256)
  is: '4'
  says: 'the logic''s batch nonce at this account is 4: batches have run here'
  for:
  - notes
- id: sel-exec-sig
  selector: '0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4'
  fn: execute((address,uint256,bytes)[],bytes)
  says: the logic has a signed batch execute
  for:
  - what
- id: sel-exec
  selector: '0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4'
  fn: execute((address,uint256,bytes)[])
  says: the logic has an unsigned batch execute
  for:
  - what
- id: self-sig
  bytecode: '0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with ADDRESS, the account itself
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: self-caller
  bytecode: '0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614
  says: the unsigned path compares CALLER with ADDRESS, the account itself
  for:
  - justification
  - what
- id: msg-sig
  bytecode: '0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4'
  has: 496e76616c6964207369676e6174757265
  says: the logic holds the revert text Invalid signature
  for:
  - evidence-2
  - what
- id: msg-auth
  bytecode: '0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4'
  has: 496e76616c696420617574686f72697479
  says: the logic holds the revert text Invalid authority
  for:
  - what
- id: all-gas
  bytecode: '0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4'
  has: 855afa
  says: the recovery STATICCALL forwards all remaining gas
  for:
  - notes
- id: no-1271
  bytecode: '0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4'
  has: 1626ba7e
  absent: true
  says: the logic holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4'
  has: 20c13b0b
  absent: true
  says: the logic holds no legacy isValidSignature selector
  for:
  - action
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
- who: r-1c2b1d69, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EOA delegated (EIP-7702) to unverified batch-call logic 0x9831fd65: signed execute runs only when
    the signature recovers the account itself, unsigned execute only on a self-call; no ERC-1271, no stored key,
    no pause; batch nonce 4. Works while delegated; stops if the account takes this logic as real code. Holds no
    ETH (the old row''s $165 not reproduced). Candidate (bytecode). PQ-20, INFORMATIONAL. Refuter agreed.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EOA delegated (EIP-7702) to unverified batch-call logic 0x9831fd65: signed execute runs only when the signature recovers the account itself, unsigned execute only on a self-call; no ERC-1271, no st..."
  claims: "7b4b938bc9568dd46127a904efe6ae62c3bedffed272c0a4c1ab9e55b0e2e3ef"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok: both execute paths gated by the account own key or own call, no 1271 selectors, nonce 4 shows batches ran, ETH 0; no duplicate."
  claims: "6cc91d34f9dc6b6336fde0845fae33a90bac17b77b520915fccc92bceddc5583"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 7, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "200a7a5b8b7814e2a96b7567f5eb7beceb5dd05663e56a60d67fe81f19e8ed7e"
related: []
---

## What happens

This account runs batch-call logic through an EIP-7702 delegation and holds no ETH. A signed batch runs only if the signature recovers to the account itself; an unsigned batch needs a call from the account itself. As real code, its own signatures would stop counting; the delegation keeps working.

## Evidence

- The account's [code](https://etherscan.io/address/0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f#code) is an EIP-7702 delegation to unverified logic.
- The [logic's bytecode](https://etherscan.io/address/0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4#code) compares the recovered signer with the account's own address and reverts with "Invalid signature".

## Reviewer notes

### Mechanism

The account 0x1c2b1d69 holds a 23-byte EIP-7702 delegation to 0x9831fd65 (6,102 bytes, unverified, no DELEGATECALL). Its dispatcher has execute((address,uint256,bytes)[],bytes) (0x6171d1c9), execute((address,uint256,bytes)[]) (0x3f707e6b), nonce() (0xaffed0e0) and token-receiver hooks. The signed execute hashes the stored nonce (slot 0) with the calls, applies the Ethereum Signed Message prefix, recovers through the ecrecover precompile with all remaining gas (DUP6 GAS STATICCALL), and requires the recovered address to equal ADDRESS, else reverts "Invalid signature". The unsigned execute requires CALLER == ADDRESS, else reverts "Invalid authority". Both run the batch and increment the nonce, which reads 4 at the block. No stored key, no ERC-1271 selector and no other function moves value. Under EIP-8151 the delegation still recovers. If the account took this logic as real code, recovery of its own address would return nothing, and the unsigned path needs a call that only the account itself can start.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 accounts delegate to this code.
- Ruled out: a fixed gas amount for the recovery: the precompile gets all remaining gas (855afa), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an ERC-1271 or stored-key path: neither isValidSignature selector is in the logic, and the only comparisons are with ADDRESS.
- Ruled out: an implementation-only address: this is a user account with its own nonce counter at 4 and a live delegation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 8 -> 7, every account on the delegate at block 26,438,999 (#3670).

---
id: contract-3ce63336-7702-own-key-only
format: 2
title: Account's ETH locks if it takes its own-key-only logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account moves to real code; as an EIP-7702 delegation its own signature still
  counts.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ce63336f0618e9b02f8b6dd4fa4ea4efbc94892'
  code: decompiled
  code_url: code/0x0537d1d478087b82b4ee40562b57acefd88301012b217aa2307f7e8bc830aa5c.sol
  copies: 5143
  family: '0xe6ed550bb7714505c556c567adb69e8adfecf91cc7b08ff29bd244b5b8432dd9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the ETH out with a signed sweep or a self-call, before moving this
  account to real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x3ce63336f0618e9b02f8b6dd4fa4ea4efbc94892'
  is: delegation
  target: '0xcdb939085a639aaca33ea0a897f28071df23f7f7'
  says: the account holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: own
  bytecode: '0xcdb939085a639aaca33ea0a897f28071df23f7f7'
  has: 6001600160a01b038116301461031f5760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e6174757265
  says: the recovered address must equal the account's own address, else it reverts 'Invalid signature'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: precompile
  bytecode: '0xcdb939085a639aaca33ea0a897f28071df23f7f7'
  has: 60019060a0016020604051602081039080840390855afa
  says: the precompile at address 1 is called with all remaining gas
  for:
  - notes
- id: send-all
  bytecode: '0xcdb939085a639aaca33ea0a897f28071df23f7f7'
  has: 4780156103cc575f886001600160a01b0316826040515f6040518083038185875af1
  says: after the check it sends the whole ETH balance to the signed recipient
  for:
  - action
  - evidence-1
  - what
- id: exec-gate
  bytecode: '0xcdb939085a639aaca33ea0a897f28071df23f7f7'
  has: 3330146100d25760405162461bcd60e51b815260206004820152600e60248201526d139bdd08185d5d1a1bdc9a5e995960921b
  says: the batch of calls runs only when the caller is the account itself, else 'Not authorized'
  for:
  - action
  - evidence-2
  - what
- id: no1271
  selector: '0xcdb939085a639aaca33ea0a897f28071df23f7f7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no isValidSignature
  for:
  - evidence-2
  - what
- id: junk-sig
  call: '0x3ce63336f0618e9b02f8b6dd4fa4ea4efbc94892'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xd96b6eb2000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a signature that does not recover the account is refused
  for:
  - evidence-1
- id: stranger-exec
  call: '0x3ce63336f0618e9b02f8b6dd4fa4ea4efbc94892'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not authorized
  says: another caller cannot run the account's batch
  for:
  - evidence-2
  - what
- id: self-exec
  call: '0x3ce63336f0618e9b02f8b6dd4fa4ea4efbc94892'
  from: '0x3ce63336f0618e9b02f8b6dd4fa4ea4efbc94892'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000a1aacf4dd46300000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: a call by the account itself sends all its ETH elsewhere
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3ce63336f0618e9b02f8b6dd4fa4ea4efbc94892'
  is: 177754994496611
  says: the account holds 0.000178 ETH
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3ce63336, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account whose unverified delegate sweeps its ETH only on its own key''s signature
    or a self-call, with no ERC-1271: a migration notice, INFORMATIONAL under PQ-20 (was LOW), funds-locked if it
    took real code. Read from bytecode, so it stays a candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegation, own-address ECDSA gate on the sweep, self-call-only batch, no isValidSignature and 0.000178 ETH all confirmed by checks; bytecode has only 3 selectors, no delegatecall"
  claims: "e3eac6ab040fbdf43ad8988d1cb5623169ad90009ec6fb1e19fecbb0e94f73cc"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate's code sends the account's whole ETH balance only when ECDSA returns the account's own address. All 10 checks re-ran ok on the node at block 26,438,999."
  claims: "2e893c668ab8515130ff4099a3b38b0c937a8e833d0adfddc135b06fb6ff86da"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (10 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "54ce38e62e19f5a1f751318c47f500665d6b0e25b44c2c1d247cf4cc7abd31ad"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5,143, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "08a45581b322a72c20cfc4e0427a53698a58b0c3421eede32efeb2bfa3b1992b"
related: []
---

## What happens

This account's EIP-7702 logic sends all its ETH to an address its own key signs for, and runs batched calls only when the account calls itself. As a delegation this keeps working. As real code, its key's signatures stop counting and nothing else is asked, so its 0.00018 ETH is locked.

## Evidence

- [The delegate's code](https://etherscan.io/address/0xcdb939085a639aaca33ea0a897f28071df23f7f7#code) sends the account's whole ETH balance only when ECDSA returns the account's own address.
- [The delegate's code](https://etherscan.io/address/0xcdb939085a639aaca33ea0a897f28071df23f7f7#code) has no isValidSignature and runs batched calls only when the caller is the account itself.
- [The account](https://etherscan.io/address/0x3ce63336f0618e9b02f8b6dd4fa4ea4efbc94892) holds an EIP-7702 delegation to that code and 0.00018 ETH.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to 0xcdb939085a639aaca33ea0a897f28071df23f7f7 (2,097 bytes, unverified). It has three functions and an empty fallback that stops. 0xd96b6eb2 (to, signature): hashes the stored nonce (slot 0) with `to`, wraps it as an eth_sign message, recovers it with the precompile given all gas (OpenZeppelin ECDSA, low-s check), requires the result to equal ADDRESS ('Invalid signature'), increments the nonce, sends the whole ETH balance to `to` with all gas and emits Swept. Anyone may submit the signature. 0x3f707e6b: a batch of (target, value, data) calls, allowed only when CALLER equals ADDRESS ('Not authorized'). 0xaffed0e0 reads the nonce. There is no stored key, no owner and no isValidSignature. If the account took this logic as real code, EIP-8151 would return no address for its key, so the sweep would always revert, and an account with real code sends no transactions, so the self-call batch would be unreachable: its ETH would stay.

### Checks

- Header facts: this address alone, at block 26,438,999; 5,143 accounts delegate to this code.
- Ruled out: a fixed gas amount: the precompile staticcall forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 or second-key path: the code has no isValidSignature selector, no storage besides the nonce and no delegatecall.
- Ruled out: an admin or owner route out: the code has no owner check and no other function that moves value.
- Ruled out: copy rows: 5,147 other accounts delegate to the same code; each is its own account and they get no copy rows here.
- Ruled out: today's use: the account has nonce 3 and no calls in the 90 days before the block; the notice applies to it as filed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 5,148 -> 5,143, every account on the delegate at block 26,438,999 (#3670).

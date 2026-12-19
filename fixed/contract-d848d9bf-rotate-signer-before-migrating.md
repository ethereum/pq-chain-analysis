---
id: contract-d848d9bf-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the stored signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb'
  code: bytecode
  code_url: https://etherscan.io/address/0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb426586896a1aa62672c37e2044d274ed69674dc'
value:
  usd: 6
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb'
  has: 6100dc6102b93660046110eb565b61067056
  says: selector 0xd3fbc61b dispatches to the claim function at 0x0670
  for:
  - what
- id: set
  bytecode: '0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb'
  has: 5b6001546001600160a01b03166106b85760405162461bcd60e51b815260206004820152600d60248201526c24b73b30b634b229b4b3b732b960991b604482015260640161036c565b
  says: the claim reverts with InvalidSigner while the stored signer (slot 1) is zero
  for:
  - what
- id: recov
  bytecode: '0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb'
  has: 610e54565b6001546001600160a01b039081169116146107905760405162461bcd60e51b81526020600482015260166024820152753932bbb0b9321d1034b73b30b634b21039b4b3b732b960511b604482015260640161036c56
  says: 'the recovered address must equal the signer in slot 1, else reward: invalid signer'
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb'
  slot: '0x1'
  is: '0x0000000000000000000000003026ef92a89fcc364d17040011bb71412a59292c'
  says: the stored signer at the block is 0x3026ef92
  for:
  - evidence-1
  - what
- id: signereoa
  code: '0x3026ef92a89fcc364d17040011bb71412a59292c'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: no1271
  selector: '0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - what
- id: setsigner
  bytecode: '0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb'
  has: 5b60005460408051808201909152600681526530313830303160d01b6020820152906001600160a01b031633146104ab5760405162461bcd60e51b815260040161036c9190611061565b50600180546001600160a01b0319166001600160a01b0392909216919091179055
  says: the function at 0x0462 requires the owner in slot 0 as caller and writes the new signer to slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsel
  bytecode: '0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb'
  has: 6100dc610177366004611007565b61046256
  says: the entry of selector 0x6c19e783, setSigner(address), runs the function at 0x0462
  for:
  - notes
- id: owner
  call: '0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb'
  fn: owner()(address)
  is: '0xb426586896a1aa62672c37e2044d274ed69674dc'
  says: the owner at the block is 0xb4265868
  for:
  - evidence-2
  - justification
  - what
- id: ownerok
  call: '0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xb426586896a1aa62672c37e2044d274ed69674dc'
  is: 0x
  says: the owner can call setSigner at the block
  for:
  - action
  - evidence-2
  - justification
- id: notowner
  call: '0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3026ef92a89fcc364d17040011bb71412a59292c'
  reverts_with: 018001
  says: an account other than the owner cannot call setSigner (error 018001)
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d848d9bf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: reward claims need the signer in slot 1, which the live owner can
    replace with setSigner. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode reverts 'reward: invalid signer' unless the recovered address equals slot 1 (recov), no ERC-1271; setSigner (0x0462) is owner-only and the ownerok/notowner calls confirm it at the block"
  claims: "97f116c2fb5b53da6ae4829515ba9c288eadae6cd873e7c4d4f6cb198bb26367"
related: []
---

## What happens

This contract pays a caller's reward claim only when the claim carries a signature from the one signer key it stores. If that key's account moves to real code, every claim fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb#code) recovers the claim's signer and reverts with "reward: invalid signer" unless it equals the stored signer.
- On the same [page](https://etherscan.io/address/0xd848d9bfa2790c2e401e3cc9e8a4ad289f68cccb#code), setSigner lets the owner, account 0xb4265868, replace the signer.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. Selector 0xd3fbc61b (uint256 id, uint256 amount, bytes signature) runs 0x0670: it reverts with InvalidSigner when slot 1 (the signer) is zero; returns without effect unless the amount exceeds what the caller already claimed for that id (mapping at slot 5); hashes slot 3, the caller, the id and the amount, recovers the signer with ecrecover (precompile 0x01 at 0x0eae, all gas forwarded) and requires it to equal slot 1, else 'reward: invalid signer'; then stores the new claimed total and pays the difference in ETH or in the token configured for the id (mapping at slot 4). setSigner(address) (0x6c19e783, body at 0x0462) requires the caller to be the owner in slot 0 (error 018001) and writes slot 1. Owner-only functions at 0x058d and 0x0612 send ETH or tokens out without any signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: selector 0x1626ba7e is absent and the recovered address is compared directly with slot 1.
- Ruled out: a gas fault that breaks by itself: the precompile call forwards all gas (GAS before STATICCALL at 0x0eae).
- Ruled out: an unset key: slot 1 holds 0x3026ef92a89fcc364d17040011bb71412a59292c at the block, an account with no code.
- Ruled out: a dead owner: the owner 0xb426586896a1aa62672c37e2044d274ed69674dc has no code and a call of setSigner from it succeeds at the block.

### Questions

- Who holds the signer key 0x3026ef92a89fcc364d17040011bb71412a59292c, and who earns the rewards? Neither the code nor the chain reads at the block show it, and no use of the claim function is on record in the study's tables.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

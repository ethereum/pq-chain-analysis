---
id: contract-b8515971-rotate-signer-before-migrating
format: 2
title: Abstractions NFT claims stop if the signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  code: bytecode
  code_url: https://etherscan.io/address/0xb851597106f13504e5c1d4f0bdf132ce52cc344f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x690614d13a1d256d08d44b9e64e548d84ac8fe33'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with setSigner before the account that holds it takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  fn: name()(string)
  is: Abstractions
  says: the collection is called Abstractions
  for:
  - what
- id: claim
  selector: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  fn: claim(uint256,uint256,bytes)
  says: the code has a function with the selector 0x5eddd157 that takes a token id, a deadline and a signature
  for:
  - what
- id: recover
  bytecode: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the code gives all its gas to a static call to address 1, the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  has: 6007549091506001600160a01b0380831691161461134057604051638baa579f60e01b815260040160405180910390fd
  says: after the recovery the result is compared with storage slot 7 and a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  fn: signer()(address)
  is: '0xedaa4c0e0056ed6a17a755493c283296fe8202bb'
  says: the stored signer is this address
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xedaa4c0e0056ed6a17a755493c283296fe8202bb'
  is: empty
  says: the signer's account holds no code at the block
  for:
  - evidence-2
  - what
- id: setter
  bytecode: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  has: 610aff6110de565b6001600160a01b038116610b265760405163d92e233d60e01b815260040160405180910390fd5b6007546040516001600160a01b038084169216907f2d025324f0a785e8c12d0a0d91a9caa49df4ef20ff87e0df7213a1d4f3157beb905f90a3600780546001600160a01b0319166001600160a01b0392909216919091179055565b
  says: a function runs the owner guard, rejects the zero address, logs the update and writes a new value into slot
    7, the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-selector
  selector: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  fn: setSigner(address)
  says: that function has the selector of setSigner(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  bytecode: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  has: 6006546001600160a01b03163314610a2b5760405163118cdaa760e01b81523360048201
  says: the owner guard compares the caller with the address in slot 6 and reverts otherwise
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  fn: owner()(address)
  is: '0x690614d13a1d256d08d44b9e64e548d84ac8fe33'
  says: the owner in slot 6 is this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  fn: totalSupply()(uint256)
  is: 1
  says: one token exists
  for:
  - evidence-3
- id: tx
  tx: '0x8995deaa32fe1f47e586d76290c7b0d1a117dd5ed5e6af0fa9d922dc36a13c51'
  to: '0xb851597106f13504e5c1d4f0bdf132ce52cc344f'
  ok: true
  says: a call with selector 0x5eddd157 to this contract succeeded
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b8515971, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified NFT claim contract named Abstractions (name() read): claim 0x5eddd157 recovers with ecrecover
    (all gas forwarded) and requires equality with the signer in slot 7, a plain account with nonce 18; owner a
    plain account with nonce 552 replaces it with setSigner; no ERC-1271 call; one token claimed; holds about 0.64
    USD: INFORMATIONAL PQ-17 notice, candidate (unverified). Refuter agreed, no objection. whose null (no check
    shows whose funds); action addressed to the owner who can call setSigner.'
related: []
---

## What happens

The Abstractions NFT contract hands out a token against a signature from one stored signer key. If the signer's account takes real code, no signature counts and claims stop; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [Contract code](https://etherscan.io/address/0xb851597106f13504e5c1d4f0bdf132ce52cc344f#code) recovers each signature with ecrecover and requires the result to equal the stored signer.
- The [owner](https://etherscan.io/address/0x690614d13a1d256d08d44b9e64e548d84ac8fe33) can replace the signer with setSigner; the signer is an account with no code today.
- [One claim](https://etherscan.io/tx/0x8995deaa32fe1f47e586d76290c7b0d1a117dd5ed5e6af0fa9d922dc36a13c51) succeeded; one token exists.

## Reviewer notes

### Mechanism

Selector 0x5eddd157 (claim(uint256,uint256,bytes) by 4byte, not verified source) takes a token id, a deadline and a signature. The only STATICCALL in the code is to precompile 1 (ecrecover, all gas, offset 0x1b84); its result is compared with storage slot 7 (the signer) at 0x130f and a mismatch reverts with 0x8baa579f. At the block an eth_call with a valid-shape signature by a random key, the price and a future deadline reverted with 0x8baa579f; an expired deadline reverted with 0xcd21db4f and too little value with 0xa458261b. setSigner(address) 0x6c19e783 runs the owner guard (slot 6, CALLER), rejects the zero address, emits the update event and writes slot 7. Judged from bytecode, disassembly and a heimdall decompile; no verified source.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the code has one STATICCALL, to precompile 1; no call to the signer or a code-size branch (disassembly).
- Ruled out: direct-path: the decompile shows no owner function that gives out a token without a signature (owner functions: price, withdraw, pause, setSigner, royalty, URIs, ownership).
- Ruled out: key-state: signer() is 0xedaa...02bb at the block, nonce 18, no code; owner is 0x6906...fe33, nonce 552, no code. The owner is not zero, so setSigner can be called.
- Ruled out: breaks-by-itself: the recovery call forwards all gas (GAS before STATICCALL), so the higher price does not fail it.
- Ruled out: unused: no call in the last 90 days (dossier); one token has been claimed in total; the contract holds 0.000354 ETH (about 0.6 USD).

### Questions

- Who holds the signer key (it is a different address from the owner) is not shown by any check; the action is addressed to the owner, who alone can call setSigner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.

---
id: contract-c9a87d3d-rotate-signer-before-migrating
format: 2
title: Paymaster stops sponsoring if its signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  code: bytecode
  code_url: https://etherscan.io/address/0xc9a87d3df7e0ba741372558b13fc45770810af39#code
  copies: 2
  family: 4ccd0c607a2d8353511a7c3f43283c88
  upgradeable: 'no'
  admin: '0x11b89263196047a04b9fab34024353668f8b3a16'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signing authority with setSigningAuthority before that key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  has: 6002546001600160a01b039182169116149
  says: the recovered address is compared for equality with the address held in storage slot 2
  for:
  - evidence-1
  - justification
  - what
- id: nonzero
  bytecode: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  has: 6002546001600160a01b03161515
  says: validation also requires the stored signing authority to be non-zero
  for:
  - evidence-1
- id: no1271
  selector: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer's ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: authority
  call: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  fn: signingAuthority()(address)
  is: '0x76f2646ecc227c12310db5ff8b0eb3bf16ad5b33'
  says: the signing authority at the block
  for:
  - evidence-2
  - what
- id: slot
  storage: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  slot: 2
  is: '0x00000000000000000000070876f2646ecc227c12310db5ff8b0eb3bf16ad5b33'
  says: slot 2 holds the signing authority and a validity window of 1,800 seconds
  for:
  - what
- id: signer-code
  code: '0x76f2646ecc227c12310db5ff8b0eb3bf16ad5b33'
  is: empty
  says: the signing authority's account holds no code at the block
  for:
  - evidence-2
- id: entrypoint
  call: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the paymaster serves the ERC-4337 EntryPoint v0.8
  for:
  - what
- id: owner
  call: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  fn: owner()(address)
  is: '0x11b89263196047a04b9fab34024353668f8b3a16'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
  - whose
- id: owner-live
  nonce: '0x11b89263196047a04b9fab34024353668f8b3a16'
  min: 67
  says: the owner is an account that has sent transactions
  for:
  - evidence-3
  - justification
- id: setter-owner
  call: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  data: '0xb7737ac1000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x11b89263196047a04b9fab34024353668f8b3a16'
  is: 0x
  says: the owner can set a new signing authority
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-other
  call: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  data: '0xb7737ac1000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-3
  - justification
  - what
- id: withdraw-other
  call: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  data: '0x205c2878000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x118cdaa7'
  says: only the owner can withdraw the paymaster's EntryPoint deposit
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  is: 0
  says: the address itself holds no ETH
  for:
  - whose
- id: tx
  tx: '0x4cdaa80267930646c89c551090e616cff46f28a369572fdfb384ff834f8c9326'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a handleOps transaction to the EntryPoint at block 26,238,286 succeeded
  for:
  - evidence-2
- id: used
  logs: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  topic: '0xfb27d050adf5ce9c929b92fb958352403d1503d6123cef3c29b2bc539dbc633d'
  from: 26238286
  to: 26238286
  min: 1
  says: in that block the paymaster emitted the event it emits only when a signature passes
  for:
  - evidence-2
- id: router
  bytecode: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  has: 361b9ddb37c457d1e56cd83cd669d134d9c4680d
  says: the code holds the account router it asks about each sender
  for:
  - what
- id: router-paused
  call: '0x361b9ddb37c457d1e56cd83cd669d134d9c4680d'
  fn: paused()(bool)
  is: true
  says: the router is paused at the block, so no sender is allowed
  for:
  - what
- id: router-owner
  call: '0x361b9ddb37c457d1e56cd83cd669d134d9c4680d'
  fn: owner()(address)
  is: '0x11b89263196047a04b9fab34024353668f8b3a16'
  says: the router's owner is the paymaster's owner, who can resume it
  for:
  - what
- id: validate-sel
  bytecode: '0xc9a87d3df7e0ba741372558b13fc45770810af39'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-c9a87d3d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: sponsorship is paused at the block (router 0x361b...680d paused, isAccountAllowed false
    for every sender); the card should say the paymaster is dormant and that the owner can restart it with the router''s
    setPaused(false) (the card was edited after this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; paymaster sponsors only with its stored ECDSA key, which the live
    owner can replace (setSigningAuthority). Bytecode, candidate. Reader corrected what-1 per the refuter''s one
    objection: the account router in its code is paused, so the path is dormant; the same owner can resume it (checks
    router, router-paused, router-owner).'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovery vs signing authority, no 1271; owner-only setSigningAuthority; state stated: router paused (dormant), same owner resumes it"
  claims: "940a6478376e7637e310fa6bda7310eda1a4e0c7c85d1559a40b283b56537276"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "ad4259016a0927432191f4e2b8d457596abf322a49bde668372263dd9dac5571"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unfixed removed is right: live owner 0x11b89263 (67 txs) replaces the key via setter 0xb7737ac1; setter-owner passes, setter-other reverts 0x118cdaa7 (Ownable); text and action agree"
  claims: "4afc219d52bd330e29e57269cbeac9a355bbed0afab4bea049c2a9c83d806fa2"
related: []
---

## What happens

This paymaster sponsors ERC-4337 operations its stored key signed with ECDSA. It is dormant: its router is paused; their owner can resume it. If that key's account takes real code, sponsorship stops until the owner sets a new key; no vouch can be set in the bundler's validation.

## Evidence

- The [unverified code](https://etherscan.io/address/0xc9a87d3df7e0ba741372558b13fc45770810af39#code) recovers the signer with ECDSA and compares it with the stored signing authority; it never asks the signer's code.
- The signing authority is set and its account holds no code; this [sponsored operation](https://etherscan.io/tx/0x4cdaa80267930646c89c551090e616cff46f28a369572fdfb384ff834f8c9326) passed the check.
- The [owner](https://etherscan.io/address/0x11b89263196047a04b9fab34024353668f8b3a16) can replace the signing authority with setSigningAuthority; any other caller is refused.

## Reviewer notes

### Mechanism

Unverified code; read from the disassembly, with a decompiler's output as a lead. validatePaymasterUserOp (0x52b7512c) requires the caller to be the EntryPoint v0.8 (0x4337084d...), reads validUntil, validAfter, a task id and a 65-byte signature from paymasterAndData, and builds a list of conditions: the sender has code, the router 0x361b9ddb... answers isAccountAllowed(sender), the time range is no wider than validityWindow (the high bits of slot 2, 1,800 seconds at the block, owner-settable up to 3,600), the task id is unused, the signing authority (low 160 bits of slot 2) is non-zero, and the address ecrecover returns equals it. ecrecover is a STATICCALL to address 1 with all remaining gas (bytes 60015afa), so no gas amount is fixed. When every condition holds it marks the task used and emits an event (topic 0xfb27d050...); otherwise it returns validation data with the failure bit set, so the EntryPoint refuses the operation. setSigningAuthority (0xb7737ac1) is owner-only and refuses the zero address; an owner-only function 0x42ad8157 clears the key (decompiler lead). The owner is an EOA with 67 transactions that also submitted the sponsored handleOps transaction cited. The path is live: the key is set, the window non-zero, and an operation was sponsored at block 26,238,286. The paymaster's money is its EntryPoint deposit, which only the owner can withdraw (withdrawTo reverts OwnableUnauthorizedAccount for others); the address itself holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the only external calls in validation are the router's isAccountAllowed and the ecrecover precompile; selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL), so the change's higher price breaks nothing by itself.
- Ruled out: the family's replay 0x9b458e42... runs on the other copy 0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981 with another signer, not on this address, so it is not cited; it succeeds under EIP-8151 alone and with a delegated signer, and fails with real code at the signer.
- Ruled out: a direct path: no function sponsors an operation without the signature; the owner can only replace or clear the key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered under the census ruling of #5704 (2026-12-23 ruling 1): a live owner replaces the signer by a direct call behind a plain owner check; `unfixed: no-vouch` removed.

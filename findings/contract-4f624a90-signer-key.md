---
id: contract-4f624a90-signer-key
format: 2
title: "Attestation check accepts one notary's forgeable ECDSA signature"
status: confirmed
severity: LOW
justification: "A forged attestation moves nothing here; the owner can replace the notary by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb#code
  proxy_of: "0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7e00d33b5c571ca2b2879309c4846ddd80f4128e"
value:
  usd: 155
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the contract to check a post-quantum notary signature."
evidence_level: bytecode
checks:
- id: "impl"
  storage: "0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000a50f05bb8ae6ac6958885e7d57aeb28a48fe325d"
  says: "the proxy's implementation slot names 0xa50f05bb..., the code that runs"
  for: [notes]
- id: "verify-fn"
  selector: "0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d"
  fn: "verify(bytes,bytes)()"
  says: "the implementation dispatches verify(bytes,bytes), the function that checks a signed attestation"
  for: [evidence-1]
- id: "eip191"
  bytecode: "0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d"
  has: "19457468657265756d205369676e6564204d6573736167653a0a3332"
  says: "the signature is over the EIP-191 signed-message hash of the attestation"
  for: [evidence-1]
- id: "allgas"
  bytecode: "0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d"
  has: "82805260015afa"
  says: "the ecrecover precompile is called with all gas, so no fixed limit breaks under the change"
  for: [what, evidence-1, action]
- id: "notary-base"
  bytecode: "0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d"
  has: "7e0f45e5fb68069046082b9a29aa418cbadf43bb1025c0e2debddab14853f801"
  says: "the notary set is the mapping at that storage base, read after the recovery"
  for: [evidence-1]
- id: "notary-gate"
  call: "0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"
  fn: "verify(bytes,bytes)()"
  args: ["0x", "0xa663519ecbaa976cb9bf15ae05b74e2125070ef9cc86fef35eb90a61627a8c7725d17f17cb01679ae20d55b1253cba074a245ccbfc6ffe446f2329c054d62fd21c"]
  override: {"0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb": {"stateDiff": {"0x7e0f45e5fb68069046082b9a29aa418cbadf43bb1025c0e2debddab14853f800": "0x0000000000000000000000000000000000000000000000000000000000000000"}}}
  reverts_with: "0xb29d807f00000000000000000000000095d979574540dda52964223b104f4466a8901779"
  says: "with the fee set to zero, the signer 0x95d9... is refused with its own address: not a notary"
  for: [what, evidence-1]
- id: "notary-pass"
  call: "0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"
  fn: "verify(bytes,bytes)()"
  args: ["0x", "0xa663519ecbaa976cb9bf15ae05b74e2125070ef9cc86fef35eb90a61627a8c7725d17f17cb01679ae20d55b1253cba074a245ccbfc6ffe446f2329c054d62fd21c"]
  override: {"0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb": {"stateDiff": {"0x7e0f45e5fb68069046082b9a29aa418cbadf43bb1025c0e2debddab14853f800": "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0258ccac17ffe60c69e928446c0a4a5f42f1be1e8c1f3b60790b7d178aca9994": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  reverts_with: "0xcdda5c84"
  says: "with the same call and that signer's own notary slot set, the notary error is gone: the lookup is that mapping"
  for: [what, evidence-1]
- id: "notary-set"
  storage: "0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"
  slot: "0xde21d3a506c138330996f26f805d18da7e65273bf5602d1ebea12879447ed158"
  is: 1
  says: "0xcb5bf326... is a notary in this contract at the block"
  for: [what]
- id: "owner"
  call: "0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"
  fn: "owner()(address)"
  is: "0x7e00d33b5c571ca2b2879309c4846ddd80f4128e"
  says: "the owner that writes the notary set"
  for: [evidence-2]
- id: "set-owner"
  call: "0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"
  fn: "setNotary(address,bool)()"
  args: ["0x95d979574540dda52964223b104f4466a8901779", true]
  from: "0x7e00d33b5c571ca2b2879309c4846ddd80f4128e"
  is: ""
  says: "the owner can set a notary in this call, so a key can be replaced without an upgrade"
  for: [evidence-2, justification]
- id: "set-stranger"
  call: "0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"
  fn: "setNotary(address,bool)()"
  args: ["0x95d979574540dda52964223b104f4466a8901779", true]
  from: "0x95d979574540dda52964223b104f4466a8901779"
  reverts_with: "0x118cdaa7"
  says: "anyone else reverts with the owner check, so only the owner replaces a notary"
  for: [evidence-2, justification]
- id: "fee"
  call: "0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"
  fn: "fee()(uint256)"
  is: "281000000000000"
  says: "the fee a caller must send with an attestation"
  for: [what]
- id: "fee-gate"
  call: "0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"
  fn: "verify(bytes,bytes)()"
  args: ["0x", "0xa663519ecbaa976cb9bf15ae05b74e2125070ef9cc86fef35eb90a61627a8c7725d17f17cb01679ae20d55b1253cba074a245ccbfc6ffe446f2329c054d62fd21c"]
  reverts_with: "0x23b18f5f"
  says: "an attestation call without the fee reverts with WrongFee"
  for: [what]
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"]
  is: "99149000000000000"
  says: "the contract holds 0.099149 ETH"
  for: [what, justification]
- id: "sweep"
  selector: "0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d"
  fn: "sweep()"
  says: "the implementation dispatches sweep(), which the decompiled code shows paying the balance to the fee recipient"
  for: [whose, notes]
- id: "fee-to"
  call: "0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb"
  fn: "feeRecipient()(address)"
  is: "0x757b1a49b38b31c1be0456bbd77ae7c9c9eff65d"
  says: "the fee recipient at the block"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notary-gate and notary-pass show verify refuses a non-notary signer and passes the notary check once its slot is set; fee-gate, sweep and fee-to show the ETH is fees"
  claims: "1703e3a05f0ee6ee0d000d93909e013064d61b0e9a2ea74fa4fcc0c4a883ffe1"
related:
- contract-4f624a90-rotate-signer-before-migrating
---

## What happens

This contract checks attestations: it takes a small fee and accepts a message signed with ECDSA by a notary its owner listed. A quantum attacker who derives that key can have false attestations accepted. The ETH it holds isn't exposed.

## Evidence

- [verify](https://etherscan.io/address/0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d#code) recovers the signer with ecrecover and refuses an address that is not a notary.
- The [owner](https://etherscan.io/address/0x7e00d33b5c571ca2b2879309c4846ddd80f4128e) can list another notary, who still signs with ECDSA.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0xa50f05bb. verify(bytes,bytes) requires msg.value equal to the fee, recovers the eth-signed hash with the precompile and requires the notary mapping. setNotary is the owner's. The ETH it holds is collected fees: sweep sends the whole balance to the fee recipient 0x757b1a49. Whoever relies on an accepted attestation is a case of its own. Rated LOW (exposure rubric): nothing the contract holds can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 76 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x7e00d33b5c571ca2b2879309c4846ddd80f4128e
- Sourcify and Etherscan (a Similar Match only) for 0x4f624a90ae152e524b12258ce6aa9df6ed70ddfb: not verified; Etherscan shows only a Similar Match of 0xcc7322a2f9f82251da51584b1a89915dbc02185b, a lead
- Sourcify and Etherscan for 0xa50f05bb8ae6ac6958885e7d57aeb28a48fe325d: not verified
- value at block 26,700,000: 0.10 ETH + 0 priced tokens = $155
- Ruled out: a payout on a valid attestation: verify only collects the fee.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader; whose set to operator (fees swept to the fee recipient); LOW kept.

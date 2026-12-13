---
id: contract-fcd53224-rotate-signer-before-migrating
format: 2
title: Webabies naming signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Naming stops if the signer's account takes real code; the owner Safe can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  code: bytecode
  code_url: https://etherscan.io/address/0xfcd532240424e50687398a0838c3ee9d32f48f58#code
  proxy_of: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfdd3ecb5858c90d9b6b45d3c7087d7118cb674ce'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer from the owner Safe before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: token-name
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  fn: name()(string)
  is: Webabies
  says: the token's on-chain name is Webabies
  for:
  - what
- id: recover
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 82805260015afa156152a857
  says: the implementation calls the ECDSA recovery precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-load
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 5b6023546001600160a01b03169485156119fe57
  says: the signed function loads the stored signer from slot 0x23 and reverts when it is unset
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 5b90614e69565b506116e781939293614044565b1591821592611998575b505061198657
  says: after the signature is recovered, the function reverts unless recovery succeeded and the result equals the
    stored signer
  for:
  - evidence-1
  - justification
  - what
- id: holder
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 6004355f9081525f805160206156e983398151915260205260409020546001600160a01b031633036119ec57
  says: the caller must be the owner of the token named in the call
  for:
  - what
- id: name-len
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 5b5060208511611549
  says: the name given must be at most 32 bytes long
  for:
  - what
- id: max-name
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  fn: MAX_NAME_BYTES()(uint256)
  is: 32
  says: the contract's maximum name length is 32 bytes
  for:
  - what
- id: signer
  storage: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  slot: '0x23'
  is: '0xa2a46af14922ec1755abe55689f970f67029fcb1'
  says: the stored signer is set at the block
  for:
  - what
- id: signer-code
  code: '0xa2a46af14922ec1755abe55689f970f67029fcb1'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: signer-nonce
  nonce: '0xa2a46af14922ec1755abe55689f970f67029fcb1'
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: paused
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: supply
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  fn: totalSupply()(uint256)
  is: 609
  says: 609 tokens exist, so there are holders who can call the signed function
  for:
  - what
- id: setter
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 611e2761489a565b602380546001600160a01b0319166001600160a01b039290921691821790557f4acba71db4a61a97e04092f45fc5da7f1c03a1c20722ae144da7f3400dccff425f80a200
  says: selector 0x8b6d8d36 runs an owner check and then writes the new signer into slot 0x23
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-slot
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 5b5f80516020615649833981519152546001600160a01b0316330361264f5756
  says: the check before the write compares the caller with the owner stored in the Ownable slot
  for:
  - action
- id: owner
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  fn: owner()(address)
  is: '0xfdd3ecb5858c90d9b6b45d3c7087d7118cb674ce'
  says: the owner at the block is the Safe 0xfdd3ecb5
  for:
  - action
  - evidence-2
  - what
- id: safe-threshold
  call: '0xfdd3ecb5858c90d9b6b45d3c7087d7118cb674ce'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two signatures
  for:
  - evidence-2
- id: rotate-ok
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  data: '0x8b6d8d36000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xfdd3ecb5858c90d9b6b45d3c7087d7118cb674ce'
  is: 0x
  says: a call that sets a new signer succeeds when the owner Safe sends it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-refused
  call: '0xfcd532240424e50687398a0838c3ee9d32f48f58'
  data: '0x8b6d8d36000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa2a46af14922ec1755abe55689f970f67029fcb1'
  reverts_with: '0x118cdaa7'
  says: the same call from another account is refused as unauthorized
  for:
  - action
  - evidence-2
- id: no-1271
  bytecode: '0x6efa927316f924347222d283cf2254ed5eeb63ed'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fcd53224, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice from bytecode: the Webabies naming function 0xa14dd620 accepts only an ECDSA
    signature from the stored signer, no ERC-1271 path; the owner 2-of-5 Safe can set a new signer. Live at the
    block: not paused, signer set, 609 tokens. LOW to INFORMATIONAL, candidate; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, signer-load and compare the stored signer; setter and rotate-ok show the owner Safe can replace it; step 6: live, 609 tokens"
  claims: "96cdc5294b6d021f051ab4a7fd6a9ad8f408ead33450d6388cd907f1cd6fdd7d"
related: []
---

## What happens

Webabies lets a token's holder name it (up to 32 bytes) when a stored signer signed the request. The path is open: not paused, signer set, 609 tokens minted. If the signer's account takes real code, naming stops; an EIP-7702 delegation keeps working. The owner Safe can set a new signer.

## Evidence

- The [code](https://etherscan.io/address/0x6efa927316f924347222d283cf2254ed5eeb63ed#code) recovers the naming signature with ECDSA and requires the stored signer; no ERC-1271 check exists.
- The [owner](https://etherscan.io/address/0xfdd3ecb5858c90d9b6b45d3c7087d7118cb674ce), a 2-of-5 Safe, can replace the signer; other callers are refused.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x6efa9273. Selector 0xa14dd620 (tokenId, name, uint8 < 3, deadline, signature) takes the transient reentrancy lock, requires not paused (OZ Pausable slot 0xcd5e…3300), loads slot 0x23 and reverts 0x3dee8d59 when it is zero, requires the caller to own the token (0x4ea192b9), the name length to be 1 to 32 bytes (0x430f13b3), block.timestamp <= deadline (0x716aea97) and msg.value equal to the computed fee (0x569e8c11). It hashes an EIP-712 struct (typehash 0xb69a77c6…, domain Webabies, version 1) over the tokenId, name, the uint8, the caller, a per-token nonce (slot 0x21) and the deadline, recovers with OZ tryRecover (STATICCALL to 0x01 with all gas) and reverts 0x08328e8d unless the result equals the slot 0x23 address. It then bumps the nonce and stores the name in mapping slot 0x1f. Selector 0x8b6d8d36 checks the caller against the OZ Ownable slot (0x9016…9300), writes slot 0x23 and emits 0x4acba71d. At the block the owner is a Safe 1.5.0 with threshold 2 of 5 owners; an eth_call of 0x8b6d8d36 from it succeeds and from the signer reverts 0x118cdaa7.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the implementation holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount: the recovery is PUSH1 0x01 GAS STATICCALL, so it forwards all gas.
- Ruled out: a direct path to set a name without the signature: the only write to mapping slot 0x1f in the code follows the recovery in 0xa14dd620.
- Ruled out: a closed path: paused() is false, slot 0x23 holds 0xa2a46af1 and totalSupply() is 609 at the block.
- Ruled out: the sender-gas-limits row of this address is a separate row and is not folded into this notice.
- Ruled out: the signer 0xa2a46af14922ec1755abe55689f970f67029fcb1 has no code and nonce 0 at the block: it has never sent a transaction, so it is presumed live.

### Questions

- Who holds the signer key 0xa2a46af14922ec1755abe55689f970f67029fcb1? It has never sent a transaction; the team's backend is likely but not shown.
- The implementation is not verified; the function behind selector 0xa14dd620 is read from bytecode and a decompiler, and its source name is not known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

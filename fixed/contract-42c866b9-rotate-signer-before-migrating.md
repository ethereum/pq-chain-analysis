---
id: contract-42c866b9-rotate-signer-before-migrating
format: 2
title: NFT sale's signing key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints stop if the signing key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42c866b90ee685dc375a8177a41af883f2a41ade'
  code: bytecode
  code_url: https://etherscan.io/address/0x42c866b90ee685dc375a8177a41af883f2a41ade#code
  copies: 1
  upgradeable: 'no'
  admin: '0x200cba4bacea7e7edd58b4fe03e22ad6e5d272c7'
value:
  usd: 45
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signing key with setVerifySigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: sigshop
  selector: '0x42c866b90ee685dc375a8177a41af883f2a41ade'
  fn: shop(uint256,bytes)
  says: the signed mint function is in the code
  for:
  - evidence-1
  - justification
  - what
- id: pubshop
  selector: '0x42c866b90ee685dc375a8177a41af883f2a41ade'
  fn: shop(uint256)
  says: the public mint function is in the code
  for:
  - what
- id: setter
  selector: '0x42c866b90ee685dc375a8177a41af883f2a41ade'
  fn: setVerifySigner(address)
  says: a function to replace the signing key is in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x42c866b90ee685dc375a8177a41af883f2a41ade'
  has: 5afa
  says: the code has one STATICCALL forwarding all gas, the signature recovery
  for:
  - evidence-1
  - justification
- id: signer
  call: '0x42c866b90ee685dc375a8177a41af883f2a41ade'
  fn: verifySigner()(address)
  is: '0x9441aC38201d9249AE2568b5fa4dDDD8f6850df7'
  says: the stored signing key is set
  for:
  - what
- id: signercode
  code: '0x9441ac38201d9249ae2568b5fa4dddd8f6850df7'
  is: empty
  says: the signing key's account has no code
  for:
  - notes
- id: owner
  call: '0x42c866b90ee685dc375a8177a41af883f2a41ade'
  fn: owner()(address)
  is: '0x200CBA4BACEa7E7Edd58b4Fe03e22AD6E5d272C7'
  says: the owner is set
  for:
  - action
  - justification
  - what
- id: ownernonce
  nonce: '0x200cba4bacea7e7edd58b4fe03e22ad6e5d272c7'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: public
  call: '0x42c866b90ee685dc375a8177a41af883f2a41ade'
  fn: isPublic()(bool)
  is: 'true'
  says: the public sale is on
  for:
  - what
- id: closed
  call: '0x42c866b90ee685dc375a8177a41af883f2a41ade'
  fn: isClosed()(bool)
  is: 'false'
  says: the sale is not closed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42c866b9-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: 'agree: none; minor: recovery compare not directly read in unverified code'
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, judged from a decompilation. verifySigner() returns the address packed in storage
    slot 16; setVerifySigner(address), owner-only, rewrites it. shop(uint256,bytes) is the signed mint; one STATICCALL
    to the ecrecover precompile forwards all gas (GAS before STATICCALL). shop(uint256) is the public mint, gated
    by isPublic and isClosed. The signing key 0x9441aC38201d9249AE2568b5fa4dDDD8f6850df7 has no code and has sent
    no transaction; the owner 0x200CBA4BACEa7E7Edd58b4Fe03e22AD6E5d272C7 has no code. INFORMATIONAL PQ-17 (was LOW);
    a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Selectors, verifySigner, owner, public/closed and the single ecrecover STATICCALL at the block match the card; I also confirmed setVerifySigner reverts for others and succeeds for the owner. The unresolved signed-mint comparison is listed as a question and the card stays a candidate at INFORMATIONAL PQ-17."
  claims: "7fbb6379868a6392fbf697c636893c709d91841605d19876eac0f511c1298b1f"
related: []
---

## What happens

This NFT sale has a signed mint function next to a public one, and stores one signing key that the owner can replace. The public sale is open at this block.

## Evidence

- The [contract code](https://etherscan.io/address/0x42c866b90ee685dc375a8177a41af883f2a41ade#code) has shop(uint256,bytes), setVerifySigner and one signature recovery.

## Reviewer notes

### Mechanism

Unverified code, judged from a decompilation. verifySigner() returns the address packed in storage slot 16; setVerifySigner(address), owner-only, rewrites it. shop(uint256,bytes) is the signed mint; one STATICCALL to the ecrecover precompile forwards all gas (GAS before STATICCALL). shop(uint256) is the public mint, gated by isPublic and isClosed. The signing key 0x9441aC38201d9249AE2568b5fa4dDDD8f6850df7 has no code and has sent no transaction; the owner 0x200CBA4BACEa7E7Edd58b4Fe03e22AD6E5d272C7 has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the call forwards all remaining gas.
- Ruled out: an unset signer: verifySigner() returns a nonzero address.
- Ruled out: a dead owner: owner() is an account with no code that has sent transactions.

### Questions

- Does shop(uint256,bytes) compare the recovered address with verifySigner(), and over which message (the buyer's address, the quantity)? The code is unverified and the decompiler did not resolve this function.
- Does the signed mint give anything the public mint does not (a price, a limit, skipping isPublic)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

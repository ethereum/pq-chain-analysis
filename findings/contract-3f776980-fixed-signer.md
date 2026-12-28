---
id: contract-3f776980-fixed-signer
format: 2
title: Token customization stops if the fixed signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, token holders lose the change to their token and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f7769805c2a54eb49ae41cf57f2864a24b4570a'
  code: bytecode
  code_url: https://etherscan.io/address/0x3f7769805c2a54eb49ae41cf57f2864a24b4570a#code
  copies: 1
  admin: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the owner's signing account free of real code; an EIP-7702 delegation keeps working, a code change
  needs a new contract.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0x3f7769805c2a54eb49ae41cf57f2864a24b4570a'
  has: 923a9eae85e8c61083bd984285b72edf4113ba30
  says: the signer address is a constant in the runtime code
  for:
  - evidence-1
  - justification
  - what
- id: gasall
  bytecode: '0x3f7769805c2a54eb49ae41cf57f2864a24b4570a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls precompile 1 with all remaining gas
  for:
  - evidence-1
  - justification
- id: f1
  bytecode: '0x3f7769805c2a54eb49ae41cf57f2864a24b4570a'
  has: 6337127fed
  says: the dispatcher has this signed function (PUSH4 of its selector)
  for:
  - what
- id: f2
  bytecode: '0x3f7769805c2a54eb49ae41cf57f2864a24b4570a'
  has: 634e58ef6c
  says: the dispatcher has this signed function (PUSH4 of its selector)
  for:
  - what
- id: f3
  bytecode: '0x3f7769805c2a54eb49ae41cf57f2864a24b4570a'
  has: 637138f55b
  says: the dispatcher has this signed function (PUSH4 of its selector)
  for:
  - what
- id: f4
  bytecode: '0x3f7769805c2a54eb49ae41cf57f2864a24b4570a'
  has: 6382bd57a0
  says: the dispatcher has this signed function (PUSH4 of its selector)
  for:
  - what
- id: f5
  bytecode: '0x3f7769805c2a54eb49ae41cf57f2864a24b4570a'
  has: 63c465d084
  says: the dispatcher has this signed function (PUSH4 of its selector)
  for:
  - what
- id: mint
  call: '0x3f7769805c2a54eb49ae41cf57f2864a24b4570a'
  fn: isPublicMintActive()(bool)
  is: 'true'
  says: public minting is open at the block
  for:
  - what
- id: owner
  call: '0x3f7769805c2a54eb49ae41cf57f2864a24b4570a'
  fn: owner()(address)
  is: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
  says: the owner is the same address as the fixed signer
  for:
  - action
- id: signercode
  code: '0x923a9eae85e8c61083bd984285b72edf4113ba30'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - action
  - what
- id: "who-sends"
  tx: "0x751417e5e880af3b1aa34673c3820160436cd416fbc9615fdd79f832fba102b7"
  to: "0x3f7769805c2a54eb49ae41cf57f2864a24b4570a"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-3f776980, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified NFT contract: five signed functions that change a token''s image or layers accept
    only a signer constant in the code (also owner(), plain, nonce 76), recovered with all gas; the owner-only functions
    set shared traits, a URI, a price or withdraw, none makes the same token change (decompiled), so PQ-17, not
    PQ-19. Re-rated from MEDIUM to INFORMATIONAL PQ-17; holds nothing. Stays a candidate (bytecode only). The refuter
    agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode holds signer 0x923a9eae as a constant with all-gas ecrecover and the five signed selectors; owner() is that codeless key; no other card for this address."
  claims: "5f4e5f771c22f7f21568357050b590ccd37c62551fa87d9fe6efe7499799c213"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: five signed functions recover ecrecover and require constant 0x923a9eae (bytecode), no writer; owner equals signer, no code; tx succeeded; holders lose, unfixed third-party"
  claims: "190e8b7bab41c6475bf0b39754ca67e16205c1b2c64aea0decc2f466a37fb86b"
related: []
---

## What happens

This token contract lets holders flip, reveal or update their token's layers only with a signature from one key written into its code. If that key's account takes real code, these changes stop. Token holders cannot make it vouch; a 7702 delegation still works. Minting and withdrawal do not need it.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x3f7769805c2a54eb49ae41cf57f2864a24b4570a#code) holds the signer address as a constant and recovers signatures with all remaining gas.

## Reviewer notes

### Mechanism

Unverified code, read from the decompiler. Five functions (selectors 0x37127fed, 0x4e58ef6c, 0x7138f55b, 0x82bd57a0, 0xc465d084) take a token id, an argument, a per-token nonce and a signature; they recover the signer with ECDSA (STATICCALL to precompile 1 with GAS), require it to equal the constant 0x923a9eae85e8c61083bd984285b72edf4113ba30 (custom error 0x8baa579f), require the nonce to match getTokenNonce, increment it and change the token's image or layers (events ImagePhlipped, LayersRevealed, LayersUpdated). The constant occurs once in the runtime code; no setter writes it. owner() at the block is the same address, an account with no code. Amended text: token holders need the key's signature and lose the change to their token when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas for the recovery: the precompile call takes GAS (5a fa), so the change in price does not break it.
- Ruled out: a replaceable signer: the address is a PUSH20 constant, no storage slot holds it except owner (slot 1), which the signed functions do not read in the decompiled code.
- Ruled out: a direct call by the key holder doing the same act: the owner-only functions found (2fc11cd8, 5d82cf6e, 716e43d7, b4568066) do not write the per-token layer state in the decompiled code; not proven exhaustively.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

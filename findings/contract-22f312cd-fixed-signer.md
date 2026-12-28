---
id: contract-22f312cd-fixed-signer
format: 2
title: Familiar Figures mints stop if its fixed signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22f312cd8447d93949a296fb619cbc4b1fea3ced'
  code: bytecode
  code_url: https://etherscan.io/address/0x22f312cd8447d93949a296fb619cbc4b1fea3ced#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc2a663297a52dbd6e5c5812390f20b550c720684'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signing key free of real code, or move signed mints to a new contract before that key migrates.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x22f312cd8447d93949a296fb619cbc4b1fea3ced'
  has: '6000600182868989'
  says: the recovery input is set up for the ecrecover precompile at address 1
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x22f312cd8447d93949a296fb619cbc4b1fea3ced'
  has: 5afa158015612095573d6000803e3d6000fd5b505050602060405103519050738e3806a9c98ba1100afce6dddc17223a2dc680f173ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the precompile is called with all gas and its result is compared with the constant signer 0x8e3806a9c98ba1100afce6dddc17223a2dc680f1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: message
  bytecode: '0x22f312cd8447d93949a296fb619cbc4b1fea3ced'
  has: 6661696c65642063727970746f677261706869632076616c69646174696f6e
  says: the code holds the revert message 'failed cryptographic validation'
  for:
  - evidence-2
- id: gate
  call: '0x22f312cd8447d93949a296fb619cbc4b1fea3ced'
  data: '0xf56bf7c9000000000000000000000000000000000000000000000000000000000000008011111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: failed cryptographic validation
  says: at the block the mint function is open and refuses a signature that does not recover the fixed signer
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x8e3806a9c98ba1100afce6dddc17223a2dc680f1'
  is: empty
  says: the signing key's account has no code
  for:
  - action
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0x8e3806a9c98ba1100afce6dddc17223a2dc680f1'
  is: 0
  says: the signing key's account has sent no transaction
  for:
  - evidence-3
  - what
- id: "who-sends"
  tx: "0x234de40d874483afc8fb998924c74d1a21360bad6421b6eed3736f361405c6d0"
  to: "0x22f312cd8447d93949a296fb619cbc4b1fea3ced"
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
- who: r-22f312cd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty, but the remedy is certain; the card should say: keep the signing key''s account
    free of real code (an EIP-7702 delegation keeps working), or deploy a new contract with another signer (the
    card was edited after this answer)'
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Familiar Figures Collection mint: signed mints need a signature from 0x8e3806a9..80f1,
    written into the code with no setter. PQ-17 notice, INFORMATIONAL from MEDIUM: breaks only if that key moves
    to real code; holds no ETH, minting still open. Reader correction from the refuter''s objection: the empty action
    now says to keep the key free of real code or move mints to a new contract; the question on who holds the key
    no longer blocks it. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed mint compares with the constant 0x8e3806a9..80f1; no setter; a test mint is refused at the signature check"
  claims: "82ae7456e29b76a680784f22c43a05dd9d8f9afcb69dcbbb6a87956a8397c0b0"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFT mint needs a code-constant signer; wrong signature reverts 'failed cryptographic validation'; no direct mint path; nothing behind the signature"
  claims: "021490219c7de08c02f22e67819dc97f49f446b0d913cf98821aed2233d1c0f2"
related: []
---

## What happens

This NFT collection mints a token only with a signature from one key written into its code. If that key's account takes real code, signed mints are refused. Minters cannot make it vouch; an EIP-7702 delegation keeps working. Today the key's account has no code and has sent no transaction.

## Evidence

- The [contract code](https://etherscan.io/address/0x22f312cd8447d93949a296fb619cbc4b1fea3ced#code) compares the recovered signer with the constant 0x8e3806a9c98ba1100afce6dddc17223a2dc680f1.
- A [mint call](https://etherscan.io/address/0x22f312cd8447d93949a296fb619cbc4b1fea3ced#code) with a wrong signature reaches that check and reverts with "failed cryptographic validation".
- The [signing key's account](https://etherscan.io/address/0x8e3806a9c98ba1100afce6dddc17223a2dc680f1) has no code and a transaction count of 0.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Function 0xf56bf7c9(string, bytes32, bytes32, uint8) first requires a nonzero counter (slot 0x0e for an address the owner marked in mapping slot 0x13, else slot 0x0d; 2 and 34 at the block), hashes the string with the caller, and calls the ecrecover precompile (address 1) with all remaining gas. The result must equal the constant 0x8e3806a9c98ba1100afce6dddc17223a2dc680f1 (PUSH20 at 0x20a2), else it reverts with 'failed cryptographic validation'. It then checks the price (0 for a marked address, 0.08 ETH otherwise), the token ID limits (below 33 or 1024), one token per caller, and calls the ERC-721 mint, which no other function reaches. The signer is a code constant; the contract is not a proxy, so only a new deployment changes it. A call with a wrong signature from an unmarked address reverts at this check at the block, so the mint is open. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the disassembly has one STATICCALL, at 0x2084, to the precompile; no isValidSignature selector is in the dispatcher.
- Ruled out: a direct call by the key holder doing the same act: the mint has no exception for the signer as caller, and no owner function (withdraw, renounceOwnership, transferOwnership, 0xb3785102) mints or changes the signer.
- Ruled out: a closed path: at the block a wrong-signature call passes the counter check and fails only at the signature check; totalSupply is 2.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so the higher price breaks nothing by itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

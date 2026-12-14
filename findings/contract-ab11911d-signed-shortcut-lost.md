---
id: contract-ab11911d-signed-shortcut-lost
format: 2
title: Holders of this token whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Works until a holder's account takes real code; the direct approve call keeps working, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab11911d3a3c4324e7100b1582cc48e08536908f'
  code: bytecode
  code_url: https://etherscan.io/address/0xab11911d3a3c4324e7100b1582cc48e08536908f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: bytecode
checks:
- id: code-here
  code: '0xab11911d3a3c4324e7100b1582cc48e08536908f'
  is: contract
  bytes: 3144
  says: the address runs its own 3,144 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0xab11911d3a3c4324e7100b1582cc48e08536908f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0xab11911d3a3c4324e7100b1582cc48e08536908f'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: permit-ok
  call: '0xab11911d3a3c4324e7100b1582cc48e08536908f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x255968Df2fdc9f56B5d7771fdbB48cB6c7d086E1'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0x38a927e73d3dc498a10fa36f6d39d651613ffd9d4e3d8b1f6c71079bb66473de'
  - '0x3cd1ca4f2fac3937952bebf24c54352fdba6718828ce63b5818c6cf7eab3e4e2'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0xab11911d3a3c4324e7100b1582cc48e08536908f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0x38a927e73d3dc498a10fa36f6d39d651613ffd9d4e3d8b1f6c71079bb66473de'
  - '0x3cd1ca4f2fac3937952bebf24c54352fdba6718828ce63b5818c6cf7eab3e4e2'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: INVALID_SIGNER
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xab11911d3a3c4324e7100b1582cc48e08536908f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xab11911d3a3c4324e7100b1582cc48e08536908f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xab11911d3a3c4324e7100b1582cc48e08536908f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xab11911d3a3c4324e7100b1582cc48e08536908f'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token's supply at this block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ab11911d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A token with an EIP-2612 permit: the permit builds the standard digest, recovers the signer with
    the precompile and requires it to equal the owner before writing the allowance; approve writes the caller''s
    own allowance. PQ-19, INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working,
    so nothing is locked. The refuter agreed with no objection and executed a permit with its own key and an approve.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "f480f4c8d492c232aba01b69923152062068b99041c449a3c805d9d4169a68ed"
related: []
---

## What happens

The deployed code has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted when a third party submits it; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xab11911d3a3c4324e7100b1582cc48e08536908f#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0xab11911d3a3c4324e7100b1582cc48e08536908f#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The deployed bytecode has the EIP-2612 permit entry point and a direct approve. A permit signed by a test key was accepted at block 26,438,999 when a third account submitted it, and the same signature naming another owner reverted with INVALID_SIGNER; approve from a third account returned true. The code holds neither isValidSignature selector, so the signed path is ECDSA only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount for the recovery: the scan records no constant gas for the recovery (ec_gas_const null).
- Ruled out: A stored signer compared with the recovered address: the same signature is refused when the call names another owner and accepted when it names the signer, so the comparison is with the owner argument.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: Another signed function: the code holds no delegateBySig, transferWithAuthorization or bytes-permit selector; the only signed entry point is this permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

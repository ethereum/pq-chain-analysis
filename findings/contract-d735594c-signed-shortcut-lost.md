---
id: contract-d735594c-signed-shortcut-lost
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
  address: '0xd735594c24e59406783281a8e6359fa1c564207f'
  code: bytecode
  code_url: https://etherscan.io/address/0xd735594c24e59406783281a8e6359fa1c564207f#code
  copies: 7
  family: 8a82d795021031dbdfa86409cd6f0270
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: bytecode
checks:
- id: code-here
  code: '0xd735594c24e59406783281a8e6359fa1c564207f'
  is: contract
  bytes: 5295
  says: the address runs its own 5,295 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0xd735594c24e59406783281a8e6359fa1c564207f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0xd735594c24e59406783281a8e6359fa1c564207f'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: permit-ok
  call: '0xd735594c24e59406783281a8e6359fa1c564207f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xa33A21055EFf036411e077cd084E40E9815A300A'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0xb4524896ec9bfc6dbc6ce9f2a50111ce0316787abd4c0b9655f253838c5c9d5e'
  - '0x427aac0dc951558344f93b5b2ba026a041d0c181efa1ca3133c1883a1ef02a68'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0xd735594c24e59406783281a8e6359fa1c564207f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0xb4524896ec9bfc6dbc6ce9f2a50111ce0316787abd4c0b9655f253838c5c9d5e'
  - '0x427aac0dc951558344f93b5b2ba026a041d0c181efa1ca3133c1883a1ef02a68'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: INVALID_SIGNER
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xd735594c24e59406783281a8e6359fa1c564207f'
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
  bytecode: '0xd735594c24e59406783281a8e6359fa1c564207f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd735594c24e59406783281a8e6359fa1c564207f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xd735594c24e59406783281a8e6359fa1c564207f'
  fn: totalSupply()(uint256)
  is: '40440440440440440440440440440400000000'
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
- who: r-d735594c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A token with an EIP-2612 permit and a direct approve: permit checks the deadline, uses the per-owner
    nonce and the EIP-712 digest, recovers with the precompile and requires the recovered address to be nonzero
    and equal to the owner, reverting INVALID_SIGNER otherwise; approve writes the caller''s allowance at slot 4.
    PQ-19, INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working. The refuter
    agreed with no objection and showed a permit whose recovery returns nothing reverting INVALID_SIGNER, and an
    approve from a caller with code.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime code at 0xd735594c has the EIP-2612 permit and a direct approve; the permit builds the digest from the domain separator and nonce, forwards all gas to 0x01, and reverts INVALID_SIGNER unless the recovered address is nonzero and equals the owner (a recovery returning nothing reverts); approve writes the caller's allowance at slot 4 and returns true from a caller with code; neither ERC-1271 selector is present. PQ-19 INFORMATIONAL with approve as the live alternative."
  claims: "0a039a26a763e5479db5618fb1d2d80936c83a89fb5c91b82ab21d9e2007885d"
related: []
---

## What happens

The deployed code has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted when a third party submits it; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd735594c24e59406783281a8e6359fa1c564207f#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0xd735594c24e59406783281a8e6359fa1c564207f#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The deployed bytecode has the EIP-2612 permit entry point and a direct approve. A permit signed by a test key was accepted at block 26,438,999 when a third account submitted it, and the same signature naming another owner reverted with INVALID_SIGNER; approve from a third account returned true. The code holds neither isValidSignature selector, so the signed path is ECDSA only.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: A fixed gas amount for the recovery: the scan records no constant gas for the recovery (ec_gas_const null).
- Ruled out: A stored signer compared with the recovered address: the same signature is refused when the call names another owner and accepted when it names the signer, so the comparison is with the owner argument.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: Another signed function: the code holds no delegateBySig, transferWithAuthorization or bytes-permit selector; the only signed entry point is this permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

---
id: contract-8fa0b03a-signed-shortcut-lost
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
  address: '0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96'
  code: bytecode
  code_url: https://etherscan.io/address/0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96#code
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
  code: '0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96'
  is: contract
  bytes: 9307
  says: the address runs its own 9,307 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: permit-ok
  call: '0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xb70bcAAFaC58D2B068AfD2631d88a32BBEaff5Fb'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '28'
  - '0x5bda9b9e63e4375d2c42bb1459c35704e90874a6f2fe941ae65d6da087eaff2a'
  - '0x6b2a7784f1b7b527a4b40618dfdd4acfe930fdc40e2a27c4b79559996b865de7'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '28'
  - '0x5bda9b9e63e4375d2c42bb1459c35704e90874a6f2fe941ae65d6da087eaff2a'
  - '0x6b2a7784f1b7b527a4b40618dfdd4acfe930fdc40e2a27c4b79559996b865de7'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96'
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
  bytecode: '0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96'
  fn: totalSupply()(uint256)
  is: '1000'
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
- who: r-8fa0b03a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Uniswap-V2-style pair token with an EIP-2612 permit: the permit recovers the signer with the precompile
    and requires it to be the owner before writing the allowance; approve writes the caller''s own allowance. PQ-19,
    INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working. The refuter agreed
    with no objection and executed a permit and an approve; it noted the token names itself Uniswap V2 (the header
    stays unnamed on purpose: a name that reads as a major token), that the permit is over the pair''s LP token,
    and that the current LP supply sits at the zero address while the router can still mint.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "6b351deb8b04ddbe6cd9e6a2d84b8944eb41e7dd1fb3eb68dde5f06ca60efaf5"
related: []
---

## What happens

The deployed code has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted when a third party submits it; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0x8fa0b03a35b7bc07ad56882c48d91f5aca8b3c96#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The deployed bytecode has the EIP-2612 permit entry point and a direct approve. A permit signed by a test key was accepted at block 26,438,999 when a third account submitted it, and the same signature naming another owner reverted with UniswapV2: INVALID_SIGNATURE; approve from a third account returned true. The code holds neither isValidSignature selector, so the signed path is ECDSA only.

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

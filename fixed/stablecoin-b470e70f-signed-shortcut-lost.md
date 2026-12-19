---
id: stablecoin-b470e70f-signed-shortcut-lost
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
  address: '0xb470e70f720ea0178af07fae83a44cf53e937b9f'
  name: StableCoin
  code: verified
  code_url: https://etherscan.io/address/0xb470e70f720ea0178af07fae83a44cf53e937b9f#code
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
  code: '0xb470e70f720ea0178af07fae83a44cf53e937b9f'
  is: contract
  bytes: 5955
  says: the address runs its own 5,955 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0xb470e70f720ea0178af07fae83a44cf53e937b9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0xb470e70f720ea0178af07fae83a44cf53e937b9f'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: permit-ok
  call: '0xb470e70f720ea0178af07fae83a44cf53e937b9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x674d1a0a4A0C533Aa4d1F0EB6BF8521F28D12A82'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0xe2070c424bc4dd72d840e239d697a67da40708a047f1d1cba3d4937da324603b'
  - '0x79c6a039a144902462ba7f9263740593e1a57b433f6a49709bd85176ec39d60f'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0xb470e70f720ea0178af07fae83a44cf53e937b9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0xe2070c424bc4dd72d840e239d697a67da40708a047f1d1cba3d4937da324603b'
  - '0x79c6a039a144902462ba7f9263740593e1a57b433f6a49709bd85176ec39d60f'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x4b800e46'
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xb470e70f720ea0178af07fae83a44cf53e937b9f'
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
  bytecode: '0xb470e70f720ea0178af07fae83a44cf53e937b9f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb470e70f720ea0178af07fae83a44cf53e937b9f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xb470e70f720ea0178af07fae83a44cf53e937b9f'
  fn: totalSupply()(uint256)
  is: '10501000000000'
  says: the token's supply at this block
  for:
  - notes
- id: name-src
  source: '0xb470e70f720ea0178af07fae83a44cf53e937b9f'
  file: contracts/StableCoin.sol
  line: 12
  has: contract StableCoin is ERC20, ERC20Pausable, ERC20Permit, AccessControl {
  says: the verified source names the contract StableCoin
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b470e70f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: name: the card shows ''unnamed'', but the code is verified and its source names the contract
    StableCoin (the token''s own name() is JUSDT); it should set contract.name and back it with a source or call
    check for name, since verify.check_facts fails the card as it stands. (the card was edited after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A JUSDT stablecoin with an EIP-2612 permit: the permit recovers the signer with the precompile and
    requires it to equal the owner before writing the allowance; approve writes the caller''s own allowance. PQ-19,
    INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working, so nothing is locked.
    Correction from the refuter: the code is verified and the source names the contract StableCoin, so the header
    names it and a source check backs the name; the refuter executed a permit from a third party and an approve,
    and confirmed the wrong-owner call reverts.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Header and body match the verified source and the executed calls at block 26,438,999: the contract is StableCoin, permit recovers with ecrecover and requires signer == owner before _approve, a third-party permit succeeds and the wrong owner reverts 0x4b800e46, approve writes the caller's allowance, no ERC-1271, and the one STATICCALL to 0x01 forwards all gas. PQ-19 INFORMATIONAL with approve as the live alternative."
  claims: "cad8f7dbda6634a5bf81bbe53d1c22a353c450919b1596cc695a8db62c29a886"
related: []
---

## What happens

The deployed code has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted when a third party submits it; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb470e70f720ea0178af07fae83a44cf53e937b9f#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0xb470e70f720ea0178af07fae83a44cf53e937b9f#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The deployed bytecode has the EIP-2612 permit entry point and a direct approve. A permit signed by a test key was accepted at block 26,438,999 when a third account submitted it, and the same signature naming another owner reverted with 0x4b800e46; approve from a third account returned true. The code holds neither isValidSignature selector, so the signed path is ECDSA only.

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

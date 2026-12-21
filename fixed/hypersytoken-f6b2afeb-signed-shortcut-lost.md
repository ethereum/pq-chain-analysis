---
id: hypersytoken-f6b2afeb-signed-shortcut-lost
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
  address: '0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10'
  name: HyperSYToken
  code: verified
  code_url: https://etherscan.io/address/0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10#code
  copies: 6
  family: fdea83ac1785b5262cebfaa705036eeb
  upgradeable: 'no'
  admin: '0x74845a2fed3d1a02359d351c12406d2c1b1e1567'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Execute permits or approve spenders before moving the signing account to real code; after that, approve
  directly.
evidence_level: bytecode
checks:
- id: code-here
  code: '0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10'
  is: contract
  bytes: 14367
  says: the address runs its own 14,367 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: permit-ok
  call: '0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xcb7EEa4CFa46684Ef3771D11F072b1e8F88c9200'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0x387d194245d72a5b2f6391da52e4dabbeef76bbdbe3d40c863063a139af20380'
  - '0x09c348f97b0899a183f5f1bbc6f38db13efcd0d00be4c915dda222ffe620a94e'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0x387d194245d72a5b2f6391da52e4dabbeef76bbdbe3d40c863063a139af20380'
  - '0x09c348f97b0899a183f5f1bbc6f38db13efcd0d00be4c915dda222ffe620a94e'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10'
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
  bytecode: '0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's supply at this block
  for:
  - what
- id: name-src
  source: '0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10'
  file: contracts/core/StandardizedYield/implementations/Convex/HyperSYToken.sol
  line: 8
  has: contract HyperSYToken is HyperConvexLPSY {
  says: the verified source names the contract HyperSYToken
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f6b2afeb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HyperSYToken has an EIP-2612 permit and a direct approve: a freshly signed permit is accepted from
    a third party and the same signature naming another owner reverts 0x08c379a0; approve writes the caller''s own
    allowance and returned true; the recovery forwards all gas, neither ERC-1271 selector is present, and the supply
    is zero. PQ-19, INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working. The
    header names the contract HyperSYToken from the verified source; its token name is Hyper SY Token. The refuter
    (run by the reader after sub-agent timeouts) agreed.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code at 0xf6b2afeb has the EIP-2612 permit and a direct approve; a fresh signature is accepted from a third party and the same one naming another owner reverts 0x08c379a0, approve returns true with no signature, neither ERC-1271 selector is present, the recovery forwards all gas, and totalSupply() is 0. PQ-19 INFORMATIONAL with approve as the live alternative."
  claims: "51fae06a5db7ca664efc157566573f6c20e30a5115658e5b24118e0ebac7c7d0"
related: []
---

## What happens

The deployed code has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted when a third party submits it; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working. The supply is zero at this block.

## Evidence

- [permit](https://etherscan.io/address/0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0xf6b2afeb72fd5090e110c42c5e9abc6fd1390a10#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The deployed bytecode has the EIP-2612 permit entry point and a direct approve. A permit signed by a test key was accepted at block 26,438,999 when a third account submitted it, and the same signature naming another owner reverted with ERC20Permit: invalid signature; approve from a third account returned true. The code holds neither isValidSignature selector, so the signed path is ECDSA only.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: A fixed gas amount for the recovery: the scan records no constant gas for the recovery (ec_gas_const null).
- Ruled out: A stored signer compared with the recovered address: the same signature is refused when the call names another owner and accepted when it names the signer, so the comparison is with the owner argument.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: Another signed function: the code holds no delegateBySig, transferWithAuthorization or bytes-permit selector; the only signed entry point is this permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

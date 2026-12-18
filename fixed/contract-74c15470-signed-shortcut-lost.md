---
id: contract-74c15470-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve spenders directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74c1547077972c60d3518743f4c28a341cc7df86'
  code: bytecode
  code_url: https://etherscan.io/address/0x74c1547077972c60d3518743f4c28a341cc7df86#code
  proxy_of: '0x0b6bba685623f9559a874917489b2d0043c6859a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2bf733729a4ba2359a404981d9e0a29440086fe5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x74c1547077972c60d3518743f4c28a341cc7df86'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0b6bba685623f9559a874917489b2d0043c6859a'
  says: the proxy runs the implementation 0x0b6bba68
  for:
  - evidence-2
- id: permit-sel
  selector: '0x0b6bba685623f9559a874917489b2d0043c6859a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x0b6bba685623f9559a874917489b2d0043c6859a'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash that the signed message is built from
  for:
  - evidence-1
  - what
- id: invalid-signer
  bytecode: '0x0b6bba685623f9559a874917489b2d0043c6859a'
  has: 4b800e46
  says: the code holds OpenZeppelin's ERC2612InvalidSigner error, raised when the recovered signer is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-errors
  bytecode: '0x0b6bba685623f9559a874917489b2d0043c6859a'
  has: f645eedf
  says: the code holds OpenZeppelin's ECDSAInvalidSignature error, so the signer is recovered with ECDSA
  for:
  - what
- id: no-1271
  selector: '0x0b6bba685623f9559a874917489b2d0043c6859a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a holder's code through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: approve-sel
  selector: '0x0b6bba685623f9559a874917489b2d0043c6859a'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - notes
- id: approve-call
  call: '0x74c1547077972c60d3518743f4c28a341cc7df86'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x2bf733729a4ba2359a404981d9e0a29440086fe5'
  is: true
  says: a direct approve through the proxy succeeds without a signature
  for:
  - action
  - what
- id: supply
  call: '0x74c1547077972c60d3518743f4c28a341cc7df86'
  fn: totalSupply()(uint256)
  is: 2100000000
  says: the proxy records a supply of 2,100,000,000 base units
  for:
  - evidence-2
  - what
- id: owner
  call: '0x74c1547077972c60d3518743f4c28a341cc7df86'
  fn: owner()(address)
  is: '0x2bf733729a4ba2359a404981d9e0a29440086fe5'
  says: the owner, who can upgrade the code, is set
  for:
  - notes
- id: permit-live
  call: '0x74c1547077972c60d3518743f4c28a341cc7df86'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xcA11bde05977b3631167028862bE2a173976CA11'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: 'permit runs at the block: it reaches the signer comparison and reverts with ERC2612InvalidSigner, not a
    pause or a closed path'
  for:
  - what
- id: approve-holder
  call: '0x74c1547077972c60d3518743f4c28a341cc7df86'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xcA11bde05977b3631167028862bE2a173976CA11'
  is: true
  says: an account that is not the owner and has real code approves directly, with no signature
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-74c15470, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-149, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC-1967 proxy of the unverified token 0x0b6bba68, read from bytecode: permit reverts unless the
    ECDSA signer is the owner, with no ERC-1271 path, beside a direct approve that a non-owner with code can call:
    PQ-19, INFORMATIONAL. Permit live; 2,100,000,000 base units in supply. Refuter agreed; reader added live-permit
    and holder-approve checks after card checks.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: impl-slot, permit-sel, typehash, invalid-signer, no-1271 and permit-live (ERC2612InvalidSigner at the block) show an ECDSA-only live permit; approve-holder shows a code account approves directly"
  claims: "4a7db3682f99d6b974656ba1b212098cd61327e6ba5f49cf47b0c018a2948e86"
related: []
---

## What happens

This token's permit takes only an ECDSA signature, with no ERC-1271 path; a holder whose account takes real code loses it. Approve stays open to that holder. Permit is live at the block: a call fails only on the signature.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x0b6bba685623f9559a874917489b2d0043c6859a#code) has permit with the EIP-2612 type hash and signer error, and no ERC-1271 function.
- The [proxy](https://etherscan.io/address/0x74c1547077972c60d3518743f4c28a341cc7df86#code) runs that code and records a supply of 2,100,000,000 base units.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot holds 0x0b6bba68, unverified code read here from bytecode only. The dispatcher has the EIP-2612 permit(address,address,uint256,uint256,uint8,bytes32,bytes32), nonces, DOMAIN_SEPARATOR and eip712Domain selectors; the code holds the EIP-2612 Permit type hash and the selectors of OpenZeppelin's ERC2612ExpiredSignature, ERC2612InvalidSigner and the ECDSA errors, the shape of OpenZeppelin v5 ERC20Permit, which recovers the signer with ecrecover (one STATICCALL to the precompile, all gas forwarded) and reverts unless it equals the owner argument. Neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the code, so a holder with real code has no signed path. approve(address,uint256) is in the dispatcher and an eth_call of it from the owner address returns true. The implementation is UUPS (upgradeToAndCall, proxiableUUID); owner() through the proxy is 0x2bf733729a4ba2359a404981d9e0a29440086fe5, which could install other code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated issue: the recovery forwards all gas (GAS before the STATICCALL), so no fixed gas amount; the permit is used in the same call that checks it, so nobody holds a signature that a later check voids.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b appears anywhere in the implementation's code.
- Ruled out: that the proxy holds the supply as a balance: balanceOf of the proxy itself is 0 at the block; the 2,100,000,000 base units are its recorded totalSupply, held by accounts not read here.
- Ruled out: an unused implementation: this address is the proxy that runs the code, with its own supply.

### Questions

- The implementation has unverified functions the selectors do not name (0x7a89ecfd, 0xe7ffc7ed, 0x58865b4a, 0x603cedad, 0x6b42569c, 0x01406f40; its strings speak of a paid XDN mint and a discount code). Whether any of them also reaches the ecrecover routine cannot be settled from the bytecode read here.
- Who holds the 2,100,000,000 base units, and whether anyone called the token in the 90 days to the block, needs Transfer logs or the activity table; this review read neither.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

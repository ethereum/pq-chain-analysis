---
id: gtu-a5b68ce8-signed-shortcut-lost
format: 2
title: GTU permit stops for holders whose accounts take real code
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
  address: '0xa5b68ce84f12c55acac70debb46a064624951554'
  name: GTU
  code: bytecode
  code_url: https://etherscan.io/address/0xa5b68ce84f12c55acac70debb46a064624951554#code
  proxy_of: '0xd3f475efb30e4485257c34d69801181e831b86cd'
  copies: 2
  family: be3c28fe751fa232676e9c045f982cd4
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code-here
  code: '0xa5b68ce84f12c55acac70debb46a064624951554'
  is: contract
  bytes: 170
  says: the address runs a 170-byte EIP-1967 proxy
  for:
  - notes
- id: name
  call: '0xa5b68ce84f12c55acac70debb46a064624951554'
  fn: name()(string)
  is: GTU
  says: the token names itself GTU through the proxy
  for:
  - name
- id: permit-fn
  selector: '0xd3f475efb30e4485257c34d69801181e831b86cd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0xd3f475efb30e4485257c34d69801181e831b86cd'
  fn: approve(address,uint256)
  says: the implementation has a direct approve
  for:
  - what
- id: permit-ok
  call: '0xa5b68ce84f12c55acac70debb46a064624951554'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1D8D64f460eD2d0b83EcD26b5e52D6c67b55C254'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '28'
  - '0x8da1a33e8b23753c29416b6d375d296a57133582f7b97d07cd54b30daecbb434'
  - '0x5fe141f64d1cdf5a91599147c1ea572b92b08bf9b0cc041bd5f9aa1dccee14f4'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted at the proxy when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0xa5b68ce84f12c55acac70debb46a064624951554'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '28'
  - '0x8da1a33e8b23753c29416b6d375d296a57133582f7b97d07cd54b30daecbb434'
  - '0x5fe141f64d1cdf5a91599147c1ea572b92b08bf9b0cc041bd5f9aa1dccee14f4'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x4b800e46'
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xa5b68ce84f12c55acac70debb46a064624951554'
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
  bytecode: '0xd3f475efb30e4485257c34d69801181e831b86cd'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xd3f475efb30e4485257c34d69801181e831b86cd'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xa5b68ce84f12c55acac70debb46a064624951554'
  fn: totalSupply()(uint256)
  is: '20000000000'
  says: the token has a supply through the proxy
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a5b68ce8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: header/name: the token reports the name GTU through the proxy at the block (name() = GTU, symbol()
    = GTU), so ''unnamed'' is wrong; the card should carry name GTU with a call check for [name], and the title
    should say GTU.; action: it is addressed to holders, not the contract''s team, and tells them to act before
    migrating although approve works after; it should say ''Tell holders that permit stops once their account takes
    real code; a direct approve call keeps working.'' (the card was edited after this answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GTU (the token behind the EIP-1967 proxy 0xa5b68ce8 to 0xd3f475...86cd): the implementation has an
    EIP-2612 permit and a direct approve. A permit signed by the owner was accepted at the proxy and set the allowance,
    the same signature naming another owner reverted ERC2612InvalidSigner, and approve wrote the caller''s allowance.
    PQ-19, INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working, so nothing
    is locked. The refuter disagreed on two reader-facing points: the token names itself GTU through the proxy (the
    card now states that with a name() check and a GTU title), and the action was addressed to holders rather than
    the team (now ''Tell holders that permit stops...''). Its mechanism checks all stand in refute-before-edit.json.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is complete and its claims match the checks: the signed path recovers an ECDSA signature and compares it with the value the card names, the direct call stays open, and the row is a migration notice, so INFORMATIONAL fits. Value 0 and the activity figure do not change the rating."
  claims: "0680a4a2cd570ff9bb8decfb4c2059e316e3fc83d0f764825082c3bed60edf98"
related: []
---

## What happens

GTU's implementation has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted at the proxy when a third party submits it; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa5b68ce84f12c55acac70debb46a064624951554#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0xa5b68ce84f12c55acac70debb46a064624951554#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The proxy (170 bytes, EIP-1967) delegates to 0xd3f475efb30e4485257c34d69801181e831b86cd, whose code has the EIP-2612 permit entry point and a direct approve. A permit signed by a test key was accepted at the proxy at block 26,438,999 when a third account submitted it, and the same signature naming another owner reverted ERC2612InvalidSigner; approve from a third account returned true. Neither address holds an isValidSignature selector, so the signed path is ECDSA only.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount for the recovery: the scan records no constant gas for the recovery (ec_gas_const null).
- Ruled out: A stored signer compared with the recovered address: the same signature is refused when the call names another owner and accepted when it names the signer, so the comparison is with the owner argument.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: neither the proxy nor the implementation holds the current or legacy isValidSignature selector.
- Ruled out: Another signed function: the implementation holds no delegateBySig, transferWithAuthorization or bytes-permit selector; the only signed entry point is this permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

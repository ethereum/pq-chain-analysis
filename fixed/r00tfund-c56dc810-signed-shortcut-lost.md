---
id: r00tfund-c56dc810-signed-shortcut-lost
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
  address: '0xc56dc810c708913a17abebec540629b1a273d8ad'
  name: R00tFund
  code: bytecode
  code_url: https://etherscan.io/address/0xc56dc810c708913a17abebec540629b1a273d8ad#code
  copies: 2
  family: 8f04a9acdb84d545de89b6166a4f0a32
  upgradeable: 'no'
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
  code: '0xc56dc810c708913a17abebec540629b1a273d8ad'
  is: contract
  bytes: 9267
  says: the address runs its own 9,267 bytes of token code
  for:
  - notes
- id: permit-fn
  selector: '0xc56dc810c708913a17abebec540629b1a273d8ad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the EIP-2612 permit entry point
  for:
  - what
- id: approve-fn
  selector: '0xc56dc810c708913a17abebec540629b1a273d8ad'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: permit-ok
  call: '0xc56dc810c708913a17abebec540629b1a273d8ad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xB38fB1bEcFCaF2D7FC804867b81FBC851eA70F1f'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0x9a69ae2918e74ef016449f489f261cfd84020d505269a59fb2277d0b8f2346b6'
  - '0x216a22ea08703029a8199dcad7e35b26c736f05783f7a7570c927b4d19178175'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a permit signed by the owner is accepted when a third party submits it
  for:
  - evidence-1
  - what
- id: permit-other-owner
  call: '0xc56dc810c708913a17abebec540629b1a273d8ad'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '4000000000'
  - '27'
  - '0x9a69ae2918e74ef016449f489f261cfd84020d505269a59fb2277d0b8f2346b6'
  - '0x216a22ea08703029a8199dcad7e35b26c736f05783f7a7570c927b4d19178175'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xe4d83065'
  says: the same signature named under another owner is refused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xc56dc810c708913a17abebec540629b1a273d8ad'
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
  bytecode: '0xc56dc810c708913a17abebec540629b1a273d8ad'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xc56dc810c708913a17abebec540629b1a273d8ad'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xc56dc810c708913a17abebec540629b1a273d8ad'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: the token's supply at this block
  for:
  - notes
- id: name-call
  call: '0xc56dc810c708913a17abebec540629b1a273d8ad'
  fn: name()(string)
  is: R00t.Fund
  says: the token's on-chain name() is R00t.Fund
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c56dc810, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: name: the token reports name() R00t.Fund (symbol R00T) at the block and its EIP-712 domain is
    built on that name, so the header''s ''unnamed'' is wrong; the card should carry name R00t.Fund with a call
    check for [name] (and the title may then name the token).; action: it is addressed to holders, not the contract''s
    team, and tells them to execute permits, which the team cannot do for them; it should say ''Tell holders that
    permit stops once their account takes real code; a direct approve call keeps w (the card was edited after this
    answer)'
- who: reader-91, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A token with an EIP-2612 permit and a direct approve: permit recovers with the precompile and requires
    the recovered signer to equal the owner before writing the allowance; approve writes the caller''s own allowance.
    PQ-19, INFORMATIONAL: a holder whose account takes real code loses permit, approve keeps working. Corrections
    from the refuter: the header now names the token R00tFund from its on-chain name() R00t.Fund, and the action
    addresses the team, telling holders that permit stops once their account takes real code while approve keeps
    working.'
- who: "reader-91"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The runtime code at 0xc56dc810 has the EIP-2612 permit and a direct approve; the permit compares the recovered signer with the owner argument and reverts with a custom error when the precompile returns nothing (the v=29 call shows it), a third-party permit succeeds, approve returns true with no signature, neither ERC-1271 selector is present, and the name() call returns R00t.Fund. PQ-19 INFORMATIONAL with approve as the live alternative."
  claims: "07eed8da83baac20ceea702848bd05389b029e6821529a59224c88ef4e625e97"
related: []
---

## What happens

The deployed code has an EIP-2612 permit and a direct approve. A permit signed by the owner is accepted when a third party submits it; the same signature naming another owner reverts. A holder whose account takes real code loses permit; approve keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc56dc810c708913a17abebec540629b1a273d8ad#code) accepts a signature only from the owner named in the call: a valid one succeeded and another owner's name was refused.
- [approve](https://etherscan.io/address/0xc56dc810c708913a17abebec540629b1a273d8ad#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The deployed bytecode has the EIP-2612 permit entry point and a direct approve. A permit signed by a test key was accepted at block 26,438,999 when a third account submitted it, and the same signature naming another owner reverted with 0xe4d83065; approve from a third account returned true. The code holds neither isValidSignature selector, so the signed path is ECDSA only.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A fixed gas amount for the recovery: the scan records no constant gas for the recovery (ec_gas_const null).
- Ruled out: A stored signer compared with the recovered address: the same signature is refused when the call names another owner and accepted when it names the signer, so the comparison is with the owner argument.
- Ruled out: A signature another party holds and the contract checks later: permit recovers and spends the signature in the same call, writing the allowance.
- Ruled out: An ERC-1271 path: the code holds neither the current nor the legacy isValidSignature selector.
- Ruled out: Another signed function: the code holds no delegateBySig, transferWithAuthorization or bytes-permit selector; the only signed entry point is this permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

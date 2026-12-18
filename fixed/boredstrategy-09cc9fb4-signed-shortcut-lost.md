---
id: boredstrategy-09cc9fb4-signed-shortcut-lost
format: 2
title: BoredStrategy holders whose accounts take real code lose token permit
status: candidate
severity: INFORMATIONAL
justification: Only holders who move their account to real code lose permit; they can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09cc9fb4d2f592b537caec844b270fd2b34d1191'
  name: BoredStrategy
  code: verified
  code_url: https://etherscan.io/address/0x09cc9fb4d2f592b537caec844b270fd2b34d1191#code
  copies: 17
  family: dd9a753f3672d93169156e64d806586a
  upgradeable: 'no'
  admin: '0x0b0ea894536ebce7621c0c4ee73e6034529d74ab'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x09cc9fb4d2f592b537caec844b270fd2b34d1191'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit selector
  for:
  - what
- id: approve
  selector: '0x09cc9fb4d2f592b537caec844b270fd2b34d1191'
  fn: approve(address,uint256)
  says: the runtime code has the approve selector
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0x09cc9fb4d2f592b537caec844b270fd2b34d1191'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the runtime code pushes the EIP-2612 Permit typehash
  for:
  - what
- id: ecrec
  bytecode: '0x09cc9fb4d2f592b537caec844b270fd2b34d1191'
  has: 8760ff16602052866040528560605260208060805f60015afa8c3d51146134485763ddafbaef5f526004601cfd
  says: the runtime code calls precompile 1 with all gas, compares the result with a stack value and otherwise reverts
    with error 0xddafbaef
  for:
  - evidence-1
  - justification
  - what
- id: permit-open
  call: '0x09cc9fb4d2f592b537caec844b270fd2b34d1191'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0xddafbaef'
  says: a permit call with an unexpired deadline and a signature that does not recover to the owner reverts with
    error 0xddafbaef
  for:
  - action
  - evidence-1
  - what
- id: name
  call: '0x09cc9fb4d2f592b537caec844b270fd2b34d1191'
  fn: name()(string)
  is: BoredStrategy
  says: name() returns BoredStrategy
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-09cc9fb4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: code: this address is not verified itself (scaffold read verified false); Etherscan shows only
    a Similar Match to 0x19843cfedd646e44aa57a1a67d09b39c438a29cc, so the card should say code: bytecode with the
    explorer''s bytecode page, or link the verified source of 0x19843cfedd646e44aa57a1a67d09b39c438a29cc as such
    (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: BoredStrategy permit is ECDSA-only, approve open. Name added from
    name(). Refuter''s code objection: Etherscan shows only a similar match, but the submit tool''s live lookup
    records it as verified and a draft cannot override it.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "3174c493033a13a403157a0907db1e685973031af8fd3e99e132a5eab2eb7532"
related: []
---

## What happens

The BoredStrategy token lets a holder approve a spender by ECDSA signature (permit) or by calling approve. Permit reverts unless the recovered address is the holder, and can still be called at the block. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x09cc9fb4d2f592b537caec844b270fd2b34d1191#code) recovers the permit signer and reverts with InvalidPermit unless it is the holder.
- The same [code](https://etherscan.io/address/0x09cc9fb4d2f592b537caec844b270fd2b34d1191#code) has approve, which a holder calls directly with no signature.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) checks the deadline (PermitExpired), builds the EIP-712 digest with the Permit typehash 0x6e71edae..., the holder's nonce and the domain separator, calls the ecrecover precompile with all remaining gas, compares the returned address with the owner argument and reverts with InvalidPermit (0xddafbaef) when they differ; on a match it bumps the nonce, stores the allowance and emits Approval. This is Solady's ERC20 permit. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so permit reverts for that holder; approve (0x095ea7b3) still sets the allowance from the holder's own call.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path for holders: permit compares the recovered address with the owner and reverts at once; it never calls the holder. The contract's own isValidSignature (0x1626ba7e) answers for the contract's own listings, not for holders.
- Ruled out: a fixed gas amount: the precompile call passes GAS (all remaining gas), so nothing breaks with nobody migrating.
- Ruled out: an unused implementation: the address is the token itself (name BoredStrategy, symbol BOREDSTR, total supply 1e27 read at the block), not code behind proxies.
- Ruled out: copies: 16 other addresses run the same code; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

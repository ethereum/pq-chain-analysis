---
id: token-6c806edd-signed-shortcut-lost
format: 2
title: Token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops once a holder's account takes real code, but approve grants the same allowance, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c806eddad78a5505fce27b18c6f859fc9739bec'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x2b1a49be01de2a0b9d665d8719669ea133a5f121#code
  proxy_of: '0x2b1a49be01de2a0b9d665d8719669ea133a5f121'
  copies: 1
  upgradeable: 'yes'
  admin: '0xab2543d24da4b1e599d10745434d640b8d5fcc6e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x2b1a49be01de2a0b9d665d8719669ea133a5f121'
  file: src/Inheritance.sol
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the permit signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x2b1a49be01de2a0b9d665d8719669ea133a5f121'
  file: src/Inheritance.sol
  line: 831
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x2b1a49be01de2a0b9d665d8719669ea133a5f121'
  file: src/Inheritance.sol
  lines:
  - 599
  - 602
  has: _approve(_msgSender(), spender, amount);
  says: approve grants the same allowance from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x6c806eddad78a5505fce27b18c6f859fc9739bec'
  fn: totalSupply()(uint256)
  is: '13792355282698868954707498'
  says: the token has a supply at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6c806edd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy over the Token implementation 0x2b1a49be whose permit recovers the signer and requires
    it to equal the owner, next to approve, which grants the same allowance from the caller; no ERC-1271 path exists.
    PQ-19 migration notice, severity moved from the study''s LOW to INFORMATIONAL. The refuter agreed: a valid EIP-2612
    signature over the proxy''s own domain succeeds, another signer reverts, and approve returns true through the
    proxy.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Inheritance.sol recovers with ecrecover and requires signer == owner (lines 170 and 831), approve (lines 599-602) grants the caller's allowance, and no ERC-1271 selector exists."
  claims: "6ba836811965cad7e9f3dd34860a77735c5e8d6a1b353272fec95c47170ce698"
related: []
---

## What happens

This token's permit grants an allowance from an off-chain ECDSA signature, accepted only when it recovers to the owner named in the call. A holder whose account takes real code recovers nothing, so permit stops working; approve, a direct call, still works.

## Evidence

- [Inheritance.sol](https://etherscan.io/address/0x2b1a49be01de2a0b9d665d8719669ea133a5f121#code) recovers the permit signature with ecrecover and requires it to equal the owner named in the call.
- [The same source](https://etherscan.io/address/0x2b1a49be01de2a0b9d665d8719669ea133a5f121#code) approves from the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs the Token implementation 0x2b1a49be01de2a0b9d665d8719669ea133a5f121, whose permit builds the EIP-712 digest, recovers the signer at line 170 and requires it to equal the owner at line 831. approve (lines 599-602) calls _approve(_msgSender(), spender, amount) with no signature. The token's supply at the proxy is 1.379e25 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve (lines 599-602) grants the same allowance from the caller.
- Ruled out: a closed path: the token has a supply at the block.
- Ruled out: a fault usable today: the permit only moves the owner's own allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

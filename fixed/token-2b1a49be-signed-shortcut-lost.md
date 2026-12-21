---
id: token-2b1a49be-signed-shortcut-lost
format: 2
title: Token keeps an ECDSA-only permit that anyone can open by minting here
status: confirmed
severity: INFORMATIONAL
justification: The permit accepts only an ECDSA signature, and anyone can mint here, so the path opens without a
  holder migrating.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b1a49be01de2a0b9d665d8719669ea133a5f121'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x2b1a49be01de2a0b9d665d8719669ea133a5f121#code
  copies: 2
  family: 9892fc29a55d390c2f01b6e82c7b9896
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell the token's holders to call approve directly before moving their accounts to real code; permit stops
  working for them.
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
- id: direct
  source: '0x2b1a49be01de2a0b9d665d8719669ea133a5f121'
  file: src/Inheritance.sol
  lines:
  - 599
  - 602
  has: _approve(_msgSender(), spender, amount);
  says: approve grants the same allowance from the caller
  for:
  - action
  - what
- id: init-open
  source: '0x2b1a49be01de2a0b9d665d8719669ea133a5f121'
  file: src/Reptb.sol
  lines:
  - 16
  - 24
  has: function initializeMint(
  says: anyone can set the token up at this address while the lock is unset
  for:
  - evidence-2
  - justification
  - what
- id: no-supply
  call: '0x2b1a49be01de2a0b9d665d8719669ea133a5f121'
  fn: totalSupply()(uint256)
  is: 0
  says: no supply exists here at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b1a49be-2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: the address is not closed - Token.initializeMint is public with no owner and no initializer
    modifier, its lock flag is unset here (the call succeeds at block 26,438,999, while it reverts on the proxy),
    so anyone can mint a supply at this address at any time and the finding applies to the token that then exists
    here.; disproof: the registry removes an implementation only when its initializers are disabled so it can never
    be set up at its own address; this one can, so the card should sta (the card was edited after this answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rewritten as a PQ-19 notice: the refuter showed initializeMint (Reptb.sol 16-24) is public and
    its lock unset, so anyone can set the token up here; the card states that dormancy.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires signer == owner (line 831); initializeMint (Reptb.sol 16-24) is public with its lock unset, so the card states the dormancy."
  claims: "34d05e14401336082437ea2c75d79482169c5f604cf21e52a74b130174049386"
related: []
---

## What happens

This token's permit grants an allowance from an off-chain ECDSA signature, accepted only when it recovers to the owner in the call. No supply exists here, but initializeMint is public and unlocked, so anyone can mint one; a holder whose account takes real code then loses permit, while approve works.

## Evidence

- [permit](https://etherscan.io/address/0x2b1a49be01de2a0b9d665d8719669ea133a5f121#code) recovers the signature with ECDSA and requires it to equal the owner named in the call.
- [initializeMint](https://etherscan.io/address/0x2b1a49be01de2a0b9d665d8719669ea133a5f121#code) is public and guarded only by a lock that is unset here, so the token can be set up at any time.

## Reviewer notes

### Mechanism

Inheritance.sol's permit (lines 813-833) builds the EIP-712 digest, recovers the signer through its recover helper (lines 160-173, ecrecover at 170) and requires signer == owner at line 831. approve (lines 599-602) calls _approve(_msgSender(), spender, amount) with no signature. At this address totalSupply and name are empty at the block, and Reptb.sol's initializeMint (lines 16-24) is public and guarded only by a lock that is unset, so the token can be set up here.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve (lines 599-602) grants the same allowance from the caller.
- Ruled out: a closed address: initializeMint is public and ownerless, so the token can be set up here.
- Ruled out: a live path at the block: no supply exists here, so the card states the dormancy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

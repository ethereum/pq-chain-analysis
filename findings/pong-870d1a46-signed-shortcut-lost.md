---
id: pong-870d1a46-signed-shortcut-lost
format: 2
title: Pong holders lose signed transfers once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks for a holder that moves its own account to real code; its direct transfers keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x870d1a46a9ade1d52f44bfd5fbe14f3776c8e252'
  name: Pong
  code: verified
  code_url: https://etherscan.io/address/0x870d1a46a9ade1d52f44bfd5fbe14f3776c8e252#code
  copies: 2
  family: ee1454098468eed69e356076a567a371
  upgradeable: 'no'
  admin: '0x8a1134c40193bac50a4beb416292b22a5479f68c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that signed transfers stop for accounts with real code; direct transfer and approve keep working.
evidence_level: source
checks:
- id: signed-transfer
  source: '0x870d1a46a9ade1d52f44bfd5fbe14f3776c8e252'
  file: src/PONG.sol
  line: 202
  has: _requireValidSignature(from, structHash, v, r, s);
  says: transferWithAuthorization checks the holder's signature before moving its tokens
  for:
  - what
- id: recover
  source: '0x870d1a46a9ade1d52f44bfd5fbe14f3776c8e252'
  file: src/PONG.sol
  line: 273
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: the signer is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x870d1a46a9ade1d52f44bfd5fbe14f3776c8e252'
  file: src/PONG.sol
  line: 274
  has: if (signer != expectedSigner) revert InvalidSigner(signer, expectedSigner);
  says: the recovered address must equal the holder named in the call; there is no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twin
  source: '0x870d1a46a9ade1d52f44bfd5fbe14f3776c8e252'
  file: lib/v4-core/lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 109
  - 112
  has: _transfer(owner, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x870d1a46a9ade1d52f44bfd5fbe14f3776c8e252'
  has: 1626ba7e
  absent: true
  says: the runtime code never asks an account through ERC-1271
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x870d1a46a9ade1d52f44bfd5fbe14f3776c8e252'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form some compilers emit
  for:
  - what
- id: supply
  call: '0x870d1a46a9ade1d52f44bfd5fbe14f3776c8e252'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000'
  says: 100,000 tokens are in circulation, so the signed path can move them
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-870d1a46, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Pong''s EIP-3009 transfers check ECDSA
    only against the holder named in the call; transfer and approve stay open directly. Live: no pause, with 100,000
    PONG in supply. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferWithAuthorization checks ECDSA.recover == from (src/PONG.sol 202, 273-274) beside OZ transfer (ERC20.sol 109-112); no 1271, no _update override, supply 1e23 shows path live"
  claims: "afc2259c1bd20307b31ab6e258ab334759cdc7631be4553c40688c7a97b2491f"
related: []
---

## What happens

Pong is a token whose holders can move tokens by an ECDSA-signed authorization that anyone submits; tokens are in circulation, so this path is open. A holder whose account takes real code loses it and still transfers directly; an EIP-7702 delegation keeps working.

## Evidence

- [_requireValidSignature](https://etherscan.io/address/0x870d1a46a9ade1d52f44bfd5fbe14f3776c8e252#code) recovers the signer with ECDSA and requires it to be the holder named in the call.
- [transfer](https://etherscan.io/address/0x870d1a46a9ade1d52f44bfd5fbe14f3776c8e252#code) still moves a holder's own tokens on a direct call, with no signature.

## Reviewer notes

### Mechanism

transferWithAuthorization (PONG.sol 185-206) and receiveWithAuthorization (210-233) check the time window (253-257), mark the holder's nonce used (259-266), then call _requireValidSignature (268-275): ECDSA.recover of the EIP-712 digest must equal the from argument, after which _transfer moves the tokens. cancelAuthorization (236-247) uses the same check. No pause or blocklist sits on the path: Pong overrides neither _update nor _transfer, so the path runs whenever a holder has a balance. ERC-20 transfer, approve and transferFrom (OpenZeppelin 5.0) need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: no isValidSignature in the source, and the selector is absent from the runtime code in both forms.
- Ruled out: a permit path: the contract does not import ERC20Permit; EIP-3009 is its only signed path.
- Ruled out: signature-rechecked: each authorization is checked in the same call that uses it, so migrating voids nothing another party already acted on; an unused authorization simply stops verifying.
- Ruled out: not in use: the address is its own deployment, not an implementation behind a proxy; tokens are in circulation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

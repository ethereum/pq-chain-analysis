---
id: contract-50611d65-rotate-signer-before-migrating
format: 2
title: Sale claims stop if the stored signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims check one stored ECDSA signer; the owner can replace it before that key moves to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50611d6571ffd35421abc2ffc53ed3be199c70df'
  code: bytecode
  code_url: https://etherscan.io/address/0x50611d6571ffd35421abc2ffc53ed3be199c70df#code
  proxy_of: '0x000000007db948f8fcb768d58af255ff66da0b46'
  copies: 1
  upgradeable: 'yes'
  admin: '0x45af744f68756b6d4c3f4f5471f23d1570ca9d9d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: claimsig
  call: '0x50611d6571ffd35421abc2ffc53ed3be199c70df'
  data: '0x8127bcf20000000000000000000000000000000000000000000000000000000000000001222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: claim checks a signature at the block and rejects a wrong one with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x50611d6571ffd35421abc2ffc53ed3be199c70df'
  slot: '0x1'
  is: '0x0000000000000000000000005b61dcd5f74c49c5787e7c32af39cb0945b55276'
  says: the stored signer is set
  for:
  - justification
  - what
- id: ecrec
  bytecode: '0x000000007db948f8fcb768d58af255ff66da0b46'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x000000007db948f8fcb768d58af255ff66da0b46'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: setsigner
  bytecode: '0x000000007db948f8fcb768d58af255ff66da0b46'
  has: 63046dc166
  says: the code has setSignerAddress
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x50611d6571ffd35421abc2ffc53ed3be199c70df'
  fn: owner()(address)
  is: '0x45af744f68756B6D4c3F4f5471f23D1570cA9d9D'
  says: the owner is set at the block
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-50611d65-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy runs implementation 0x7db948f8. claim(uint256,bytes32,bytes) recovers a signature through
    the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL) and compares it with the address
    in slot 1; a junk signature reverts InvalidSignature (0x8baa579f) at the block, so the path still reaches the
    check although the sale''s status is 4. setSignerAddress(address) writes slot 1 and, in the decompiled code,
    requires the caller to be the owner (OwnableUnauthorizedAccount). The owner, read through owner(), is an account
    with no code. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence, as the author found and the refuter
    agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: claim recovers with ecrecover against the signer in slot 1 and has no ERC-1271 path, and setSignerAddress is owner-gated (a non-owner caller reverts OwnableUnauthorizedAccount, the owner's call succeeds; the owner has no code). The INFORMATIONAL PQ-17 migration notice with liveness impact and a rotate-signer action follows the rules, and the card stays a candidate because its question is open."
  claims: "a52227da15f4250c8ba560982298f79445b2c2257d325c2730b00260a85b6885"
related: []
---

## What happens

This sale contract's claim function accepts a claim only with a signature that recovers to the stored signer. If the signer's account takes real code, every claim fails; an EIP-7702 delegation keeps working. The owner can set a new signer.

## Evidence

- [Bytecode](https://etherscan.io/address/0x000000007db948f8fcb768d58af255ff66da0b46#code) of the sale code calls the recovery precompile and has setSignerAddress; a junk claim reverts InvalidSignature.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x7db948f8. claim(uint256,bytes32,bytes) recovers a signature through the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL) and compares it with the address in slot 1; a junk signature reverts InvalidSignature (0x8baa579f) at the block, so the path still reaches the check although the sale's status is 4. setSignerAddress(address) writes slot 1 and, in the decompiled code, requires the caller to be the owner (OwnableUnauthorizedAccount). The owner, read through owner(), is an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount: the only precompile call forwards GAS.
- Ruled out: an unset signer: slot 1 holds a nonzero address.

### Questions

- Who holds the signer key 0x5b61dcd5f74c49c5787e7c32af39cb0945b55276, and do buyers still have claims to make? The sale's times have passed and the proxy holds 0.0505 USDT at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

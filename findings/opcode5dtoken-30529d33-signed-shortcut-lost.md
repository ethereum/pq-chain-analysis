---
id: opcode5dtoken-30529d33-signed-shortcut-lost
format: 2
title: OPCODE 0x5D permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder moves to real code; approve() by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30529d3353be1c2fd948405c65b6e719bc23c426'
  name: Opcode5DToken
  code: verified
  code_url: https://etherscan.io/address/0x30529d3353be1c2fd948405c65b6e719bc23c426#code
  copies: 3
  family: b500a2c5d7414245505546019eda6cfc
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and that they can call approve
  directly.
evidence_level: source
checks:
- id: recover
  source: '0x30529d3353be1c2fd948405c65b6e719bc23c426'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x30529d3353be1c2fd948405c65b6e719bc23c426'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 60
  - 62
  has: revert ERC2612InvalidSigner(signer, owner);
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x30529d3353be1c2fd948405c65b6e719bc23c426'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's own allowance for the spender
  for:
  - what
  - whose
- id: approve
  source: '0x30529d3353be1c2fd948405c65b6e719bc23c426'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  selector: '0x30529d3353be1c2fd948405c65b6e719bc23c426'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner with code through ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30529d33, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: OPCODE 0x5D token: OpenZeppelin permit recovers the signer with ECDSA and requires the owner, no
    ERC-1271 path; approve is the direct twin, so a holder whose account takes real code loses only permit: PQ-19,
    INFORMATIONAL. Not upgradeable, no admin. Refuter agreed on every part. The row''s 12 transactions in 90 days
    differ from the dossier''s 0; the card makes no activity claim of its own. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ permit recovers with ECDSA and requires the owner; approve sets the caller's allowance directly; no ERC-1271 selector; not upgradeable"
  claims: "0768ffcbed40f0debe4451f3650c91c1bad8c4f67d20979635eb041b5d3e0d75"
related: []
---

## What happens

The OPCODE 0x5D token lets a holder approve a spender by an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. The holder can still approve by calling approve directly, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x30529d3353be1c2fd948405c65b6e719bc23c426#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x30529d3353be1c2fd948405c65b6e719bc23c426#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Opcode5DToken is OpenZeppelin ERC20 plus ERC20Permit with a fixed supply minted in the constructor. permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover (which calls ecrecover, ECDSA.sol line 190), reverts unless signer == owner, then calls _approve(owner, spender, value). Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder's permits revert. approve (ERC20.sol, lines 120-124) sets the caller's allowance directly and stays open to that holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 42-65), and the runtime code has no isValidSignature(bytes32,bytes) selector.
- Ruled out: a rated issue: nothing is checked later on another party's behalf, and no fixed gas is given to the precompile (ECDSA.recover uses the high-level ecrecover).
- Ruled out: upgrades or an admin: the contract has no owner, proxy or upgrade function; the tool reads it as not upgradeable.
- Ruled out: copies: two other addresses run the same code; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

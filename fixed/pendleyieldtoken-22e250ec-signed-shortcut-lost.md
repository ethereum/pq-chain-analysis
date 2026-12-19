---
id: pendleyieldtoken-22e250ec-signed-shortcut-lost
format: 2
title: Pendle YT-sfrxETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A signed permit stops for an account with real code; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22e250ecaf9090ab3e31916b0411d7c19e085fde'
  name: PendleYieldToken
  code: verified
  code_url: https://etherscan.io/address/0x22e250ecaf9090ab3e31916b0411d7c19e085fde#code
  copies: 42
  family: 816013fe3c791457b4ebd44b67149511
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders to approve directly instead of signing a permit before their accounts move to real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x22e250ecaf9090ab3e31916b0411d7c19e085fde'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 53
  - 54
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x22e250ecaf9090ab3e31916b0411d7c19e085fde'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 145
  - 148
  has: _approve(owner, spender, amount);
  says: a holder sets the allowance with a direct approve call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: expired
  call: '0x22e250ecaf9090ab3e31916b0411d7c19e085fde'
  fn: isExpired()(bool)
  is: true
  says: the yield token is past its expiry at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22e250ec, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle YT-sfrxETH holders whose accounts take real code lose permit. This expired Pendle yield token
    lets a holder set an allowance by signed permit or by calling approve. The permit takes only the owner''s ECDSA
    signature. A holder whose account takes real code loses the permit but can still call approve; an EIP-7702 delegation
    keeps working. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PendleERC20Permit.sol:53-54 recovers via ECDSA.recover and requires signer==owner; no ERC-1271 path; direct approve (PendleERC20.sol:145) remains."
  claims: "b772bdb1f5eb331717e5ae6b0faff05e9e465d1fc0618c9a85843c3ac22187a6"
related: []
---

## What happens

This expired Pendle yield token lets a holder set an allowance by signed permit or by calling approve. The permit takes only the owner's ECDSA signature. A holder whose account takes real code loses the permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x22e250ecaf9090ab3e31916b0411d7c19e085fde#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x22e250ecaf9090ab3e31916b0411d7c19e085fde#code) lets the holder set the allowance with a direct call.

## Reviewer notes

### Mechanism

PendleERC20Permit.permit (lines 36-57) hashes the EIP-712 Permit struct, recovers the signer with OpenZeppelin 4.7.3 ECDSA.recover (no ERC-1271 path, no SignatureChecker) and requires it to equal the owner argument, then calls _approve. PendleERC20.approve (line 145) sets the same allowance for msg.sender. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner and approve still works. The token expired on 2024-12-26 (expiry 1735171200) but stays transferable with a supply at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 42 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 53-54).
- Ruled out: a proxy or upgrade path: the code runs at this address and the facts show it is not upgradeable.
- Ruled out: 41 other addresses run the same code; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

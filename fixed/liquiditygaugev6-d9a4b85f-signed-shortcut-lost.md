---
id: liquiditygaugev6-d9a4b85f-signed-shortcut-lost
format: 2
title: Curve gauge depositors whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A depositor loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell depositors that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1'
  file: LiquidityGaugeV6.vy
  lines:
  - 533
  - 579
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit function recovers the signature with ecrecover; it has no branch that asks the owner's account
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1'
  file: LiquidityGaugeV6.vy
  lines:
  - 513
  - 530
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-today
  call: '0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x0AA98130674810Ae6d03D4FFe1c09047170Ad8DE'
  - '0x00000000000000000000000000000000000d1e5f'
  - 1
  - 4000000000
  - 27
  - '0x60396968b562a12e1da57dd974f743500c1a25f306aca6357779fc4e8bfa83c4'
  - '0x63d69deca339cd228a031fd7c02a51bc781444e678f56dd4b6904f73fcb640b3'
  is: true
  says: a permit with a valid signature from an account without code executes at this block
  for:
  - what
- id: approve-today
  call: '0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000d1e5f'
  - 1
  from: '0x0AA98130674810Ae6d03D4FFe1c09047170Ad8DE'
  is: true
  says: a direct approve call from any account executes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: killed
  call: '0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at this block
  for:
  - what
- id: supply
  call: '0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge has minted no gauge tokens, so it holds no deposits at this block
  for:
  - what
- id: lpbalance
  call: '0xe2996284c72f59a52be59d9fc763feb38ebda42b'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1'
  is: '0'
  says: the gauge holds no LP tokens at this block
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change makes ecrecover return nothing for an account with real code and keep recovering an EIP-7702
    delegation
  for:
  - justification
  - what
- id: author
  source: '0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as the author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9a4b85f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 gauge: a depositor approves a spender by
    a direct approve call or by an owner-signed EIP-2612 permit, and permit accepts only a signature ECDSA recovers
    to the owner named in the call, with no ERC-1271 path (the docstring claims smart-wallet support but neither
    isValidSignature selector is in the 10,725 bytes) and all remaining gas forwarded to the precompile. INFORMATIONAL
    PQ-19 migration notice: nothing breaks unless a holder''s own account takes real code, approve keeps working,
    and an EIP-7702 delegation recovers permit (fix: approve directly or keep the delegation); the gauge is not
    killed but holds no deposits at the block, so the notice is for future holders. No corrections: author and refuter
    agree, and the card carries the ruling''s attempts as checks — the refuter re-ran the ERC-1271 selectors as
    absent, matched the runtime keccak to the dossier''s hash for the verified source, and re-read is_killed false,
    totalSupply 0, LP balance 0 and 0 ETH at the block.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit asserts ecrecover(digest) == _owner (lines 533-579) with no branch asking the owner's account, neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the 10,725 runtime bytes, a valid-signature permit from a codeless account executes, approve sets the caller's allowance with no signature and executes, and the gauge is not killed and holds nothing at block 26,438,999 (totalSupply 0, LP-token balance 0). The eip check is a written record of the change at a pinned commit (the one check not re-run on the node); the card's on-chain claims do not rest on it. Curve.Fi is named in the verified source. PQ-19 fits (a signed permit lost for an account with real code beside a direct approve), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "cff276f1e7c52772f3cf270296b2a0cc88ce9f841224a1d428f1056e4c73fae9"
related: []
---

## What happens

The gauge lets a depositor approve a spender with an ECDSA-signed permit or with a direct approve call. A depositor whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The gauge is not killed and holds no deposits at this block.

## Evidence

- [permit](https://etherscan.io/address/0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1#code) recovers the depositor's signature with ecrecover and requires it to equal the owner; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0xd9a4b85f90dcad8793e1c5241e3c4a08c96705e1#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 533-579) builds the EIP-2612 digest from the domain separator and the owner's nonce, asserts that ecrecover(digest, v, r, s) equals _owner (line 573), then sets allowance[_owner][_spender] and bumps the nonce. approve (lines 513-530) sets allowance[msg.sender][_spender] directly from the caller, with no signature. Under EIP-8151 the recovery returns no address when the recovered account holds real code, so the assert fails and permit reverts for an owner whose account takes real code; an account holding an EIP-7702 delegation still recovers. Nothing fails with nobody migrating: the only ecrecover in the verified source is inside permit (line 573), and the source sets no gas amount for that call. The permit docstring claims ERC-1271 support, but no branch calls the owner's account, and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code. State at block 26,438,999: the gauge is not killed, holds no deposits (totalSupply 0, LP-token balance 0, no ETH), one transaction called it in the 90 days to the block, and a permit with a valid signature from an account without code and a direct approve both execute.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for owners with code: the whole permit function (lines 533-579) recovers with ecrecover and has no other branch; neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: another signed function: the only ecrecover in the verified source is inside permit (line 573); no other function takes a signature.
- Ruled out: a failure under EIP-8151 alone: nothing calls ecrecover unless a user submits a permit, the source sets no gas amount for the recovery (line 573), and the dossier lists no replay for this code.
- Ruled out: a closed path: the gauge is not killed, and a permit with a valid signature from an account without code and a direct approve both execute at the block.
- Ruled out: an unused address: the address holds this code itself (not a proxy or an implementation), and one transaction called it in the 90 days to the block; the dossier lists no copies and no dependents.
- Ruled out: a signature another party already holds and re-checks later (a rated finding, not a notice): the signature is checked and its allowance is set in the same call; nobody else holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

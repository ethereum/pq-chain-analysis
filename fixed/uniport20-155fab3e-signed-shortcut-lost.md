---
id: uniport20-155fab3e-signed-shortcut-lost
format: 2
title: UNIPORT20 holders lose permit when their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Moving a holder's account to real code stops its permits; direct approval remains available.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x155fab3e7e5c58465ac7516184b3598f5d25a2db'
  name: UNIPORT20
  code: verified
  code_url: https://etherscan.io/address/0x155fab3e7e5c58465ac7516184b3598f5d25a2db#code
  copies: 11
  family: 3977bdb1532cbbf994083a8d219c5f14
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to switch to direct approve calls before moving their accounts to real code.
evidence_level: source
checks:
- id: deployment
  source: '0x155fab3e7e5c58465ac7516184b3598f5d25a2db'
  file: UNIPORT20.sol
  lines:
  - 23
  - 55
  has: address public immutable bridge;
  says: The constructor sets metadata, bridge and domain separator; minting requires the immutable bridge.
  for:
  - notes
- id: permit
  source: '0x155fab3e7e5c58465ac7516184b3598f5d25a2db'
  file: UNIPORT20.sol
  lines:
  - 94
  - 109
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, 'INVALID_SIGNATURE');
  says: Permit checks deadline and nonce-bound ECDSA recovery of the owner, then sets allowance without an ERC-1271
    alternative.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x155fab3e7e5c58465ac7516184b3598f5d25a2db'
  file: UNIPORT20.sol
  lines:
  - 62
  - 66
  has: allowance[msg.sender][spender] = amount;
  says: Direct approve sets the caller's allowance without signature or additional guards.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x155fab3e7e5c58465ac7516184b3598f5d25a2db'
  fn: totalSupply()(uint256)
  is: 0
  says: The token's total supply is zero at the pinned block.
  for:
  - what
- id: direct-call
  call: '0x155fab3e7e5c58465ac7516184b3598f5d25a2db'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x0000000000000000000000000000000000000002'
  is: true
  says: Direct approve succeeds in a read-only call at the pinned block.
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-155fab3e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-150, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-19: holders migrating to real code lose signed shortcuts but retain the checked
    direct alternatives. Prepare direct calls before migrating. Reader checked concrete inheritance and shared state
    setters; supporting checks were completed where needed, with no change to the public migration conclusion.'
- who: "reader-150"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit requires holder recovery; direct approve writes the same allowance, with no supply gate. Pinned checks and constructor source support the standalone token notice."
  claims: "6dbe708383b0c15faae298dcc7bffbe3c9e03d8a3bba9b539d6a11a7074fb955"
- who: "reader-150, OpenAI GPT"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit requires holder recovery; direct approve writes the same allowance, with no supply gate. Pinned checks and constructor source support the standalone token notice."
  claims: "6dbe708383b0c15faae298dcc7bffbe3c9e03d8a3bba9b539d6a11a7074fb955"
related: []
---

## What happens

UNIPORT20 sets allowances through ECDSA permits or direct approval. Under EIP-8151, holders whose accounts take real code lose permit but keep direct approve; EIP-7702 delegations remain supported. Its token supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0x155fab3e7e5c58465ac7516184b3598f5d25a2db#code) requires recovery of the owner before setting allowance.
- [approve](https://etherscan.io/address/0x155fab3e7e5c58465ac7516184b3598f5d25a2db#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

UNIPORT20.sol lines 94-109 check the deadline, hash the owner, spender, value, owner nonce and deadline with the domain separator, recover the owner, and set allowance. Lines 62-66 provide direct approval. There is no pause, sale phase, supply requirement, stored signer or external contract guard on either approval path. At the pinned block totalSupply is 0; this does not close permit or approve. Minting is separately restricted to the immutable bridge (lines 52-55).

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: ERC-1271: the full permit body uses ecrecover and has no contract-signature branch.
- Ruled out: An implementation-only address: the dossier identifies a standalone deployment, and its constructor sets its token metadata and domain separator.
- Ruled out: A permanently closed path: permit has a per-call deadline and nonce, not a global window or supply gate. Direct approve returned true in a pinned read-only call.
- Ruled out: A later recheck of an acted-on signature: permit sets allowance in the same call, beside direct approval.
- Ruled out: No replay or recovery history is supplied; no executed fork outcome or separate gas failure is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

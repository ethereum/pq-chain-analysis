---
id: astrofipair-0f871c13-signed-shortcut-lost
format: 2
title: Astrofi LP holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only after a holder moves to real code; a direct approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f871c135196cd5acfa7915f619aa570eab2fc13'
  name: AstrofiPair
  code: verified
  code_url: https://etherscan.io/address/0x0f871c135196cd5acfa7915f619aa570eab2fc13#code
  copies: 6
  family: 085752828c2bf61d1e595957f0b4fdad
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders who move their accounts to real code to approve spenders directly instead of signing permits.
evidence_level: source
checks:
- id: permit-recover
  source: '0x0f871c135196cd5acfa7915f619aa570eab2fc13'
  file: AstrofiPair.sol
  lines:
  - 192
  - 193
  has: 'require(recoveredAddress != address(0) && recoveredAddress == owner, ''Astrofi: INVALID_SIGNATURE'');'
  says: permit accepts only a signature whose ecrecover result equals the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x0f871c135196cd5acfa7915f619aa570eab2fc13'
  file: AstrofiPair.sol
  line: 194
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's own allowance for the spender
  for:
  - what
  - whose
- id: approve
  source: '0x0f871c135196cd5acfa7915f619aa570eab2fc13'
  file: AstrofiPair.sol
  lines:
  - 165
  - 166
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x0f871c135196cd5acfa7915f619aa570eab2fc13'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
- id: token0
  call: '0x0f871c135196cd5acfa7915f619aa570eab2fc13'
  fn: token0()(address)
  args: []
  is: '0x360111d897d32614619F37f151061c8D431a47f9'
  says: the pair is initialized
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0f871c13, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AstrofiPair, a Uniswap V2-style LP token with verified source: permit requires ecrecover to equal
    the owner, with no ERC-1271 path; approve stays open. LP supply is 0 at the block, but the pair is initialized
    and anyone can add liquidity, so the path stays live. A signed shortcut only: PQ-19, re-rated LOW to INFORMATIONAL.
    Fix: holders moving to real code approve directly. Author and refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (AstrofiPair.sol:183-195) requires ecrecover to equal the owner with no ERC-1271 path, and approve (165-166) sets the caller's allowance directly"
  claims: "ab02725637e8b6582f546617fd9eb0b352250f95af8719c4bc4c13bf9bf1ed8a"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover to equal the owner with no ERC-1271 path (AstrofiPair.sol:192-194) and approve works unsigned (165-166); supply 0 and pair initialized re-read ok"
  claims: "ab02725637e8b6582f546617fd9eb0b352250f95af8719c4bc4c13bf9bf1ed8a"
related: []
---

## What happens

This Astrofi pair's LP token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open. No LP tokens exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x0f871c135196cd5acfa7915f619aa570eab2fc13#code) requires the address recovered by ecrecover to equal the owner; approve sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit (AstrofiPair.sol lines 183-197) builds the EIP-712 digest, recovers it with ecrecover and requires the result to be non-zero and equal to the owner named in the call, then calls _approve(owner, spender, value). approve (lines 165-168) sets allowance[msg.sender][spender] with no signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts with INVALID_SIGNATURE for that owner, while approve from the account itself still works. totalSupply is 0 at the block, so no holder exists today; anyone can add liquidity and mint LP tokens later.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 183-197).
- Ruled out: a break with nobody migrating: the recovery gets all gas, and the dossier lists no replays for this code.
- Ruled out: a locked balance: transfer and approve need no signature (lines 165-173), so a migrated holder keeps full control.
- Ruled out: unused implementation: the pair is initialized (token0 and token1 are set) and is not behind a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: unipilotactivevault-da5ce8b7-signed-shortcut-lost
format: 2
title: Unipilot vault share holders lose permit if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for holders whose accounts take real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda5ce8b70c64b7b3742ef1ac231973e96411ea56'
  name: UnipilotActiveVault
  code: verified
  code_url: https://etherscan.io/address/0xda5ce8b70c64b7b3742ef1ac231973e96411ea56#code
  copies: 26
  family: 7abcbffd6b53c04eaeb96e09581f4d22
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of permit once your account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0xda5ce8b70c64b7b3742ef1ac231973e96411ea56'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xda5ce8b70c64b7b3742ef1ac231973e96411ea56'
  file: '@openzeppelin/contracts/drafts/ERC20Permit.sol'
  line: 58
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xda5ce8b70c64b7b3742ef1ac231973e96411ea56'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 134
  - 135
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xda5ce8b70c64b7b3742ef1ac231973e96411ea56'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da5ce8b7-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit (ERC20Permit.sol line 40) builds the EIP-712 digest, recovers the signer with ECDSA.recover
    (line 57, plain ecrecover forwarding all gas) and requires signer == owner (line 58). approve (ERC20.sol lines
    134-136) sets the allowance of msg.sender with no signature, so a holder whose account takes real code keeps
    the same act by a direct call. INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit recovers via plain ECDSA and requires signer==owner, with a direct approve beside it, no ERC-1271 path and no fixed gas: PQ-19 INFORMATIONAL fits; checks pass and the facts match the source."
  claims: "115e2318fc176ffdb4e63ac708a58c9be6261a282cf58632a054c09984c6dbb3"
related: []
---

## What happens

This vault share token accepts a permit signed with the holder's ECDSA key. A holder whose account takes real code can no longer use permit, but can still call approve directly; an EIP-7702 delegation keeps working. No shares exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0xda5ce8b70c64b7b3742ef1ac231973e96411ea56#code) recovers the signer with ECDSA and requires it to equal the owner; [approve](https://etherscan.io/address/0xda5ce8b70c64b7b3742ef1ac231973e96411ea56#code) sets the caller's allowance directly.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol line 40) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 57, plain ecrecover forwarding all gas) and requires signer == owner (line 58). approve (ERC20.sol lines 134-136) sets the allowance of msg.sender with no signature, so a holder whose account takes real code keeps the same act by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 26 addresses run this code.
- Ruled out: an ERC-1271 path: the verified source has none.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover with all gas (ECDSA.sol line 67).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

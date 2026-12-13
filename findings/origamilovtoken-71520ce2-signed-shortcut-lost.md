---
id: origamilovtoken-71520ce2-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71520ce2db377afa999bc6fdc1af896b21b2f26a'
  name: OrigamiLovToken
  code: verified
  code_url: https://etherscan.io/address/0x71520ce2db377afa999bc6fdc1af896b21b2f26a#code
  copies: 24
  family: 45ae80429a07aca4b2ef889f44128f61
  upgradeable: 'no'
  admin: '0x781b4c57100738095222bd92d37b07ed034ab696'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Holders and the apps that relay their permits should use approve from the holder's own account before it
  takes real code.
evidence_level: source
checks:
- id: permit
  source: '0x71520ce2db377afa999bc6fdc1af896b21b2f26a'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0x71520ce2db377afa999bc6fdc1af896b21b2f26a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
- id: approve
  source: '0x71520ce2db377afa999bc6fdc1af896b21b2f26a'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 139
  has: function approve(address spender, uint256 amount)
  says: approve sets the allowance from the caller with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x71520ce2db377afa999bc6fdc1af896b21b2f26a'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's total supply is 0 at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-71520ce2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-79, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token holders whose accounts take real code lose permit. A permit that recovers the holder with
    ECDSA only, with a direct approve beside it: PQ-19 INFORMATIONAL (a migration notice), was LOW. Filed as confirmed.
    Corrected after the first reviewer''s rejection (a title word or description no check read: removed, or backed
    by a name or supply check). Refuter agreed.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ECDSA.recover signer == owner (ERC20Permit.sol:64-65, ecrecover at ECDSA.sol:139); no ERC-1271 branch or pause on it; approve (ERC20.sol:136) is the direct path."
  claims: "f9c1ca8e81346296d03ba3c16c43a9c937e07f1909c6465f0e5ca0cde3dba849"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its total supply is 0 at the block.

## Evidence

- [permit](https://etherscan.io/address/0x71520ce2db377afa999bc6fdc1af896b21b2f26a#code) recovers the signer with ECDSA and requires it to equal the owner; there is no ERC-1271 branch.

## Reviewer notes

### Mechanism

ERC20Permit.permit (lines 49-68) hashes the typed data, recovers the signer with ECDSA.recover and requires it to equal owner, then calls _approve. approve (ERC20.sol 136-140) approves from the caller. The source has no isValidSignature call. Under EIP-8151 ecrecover returns nothing for an owner account with real code, so permit reverts for it while approve from that account still works.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: ERC-1271 path for owners with code: none in the source (grep for isValidSignature finds nothing).
- Ruled out: No other recovery: the scanner finds one ecrecover use.
- Ruled out: No funds claim: the card says nothing about holdings; total supply is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

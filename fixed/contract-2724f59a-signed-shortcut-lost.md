---
id: contract-2724f59a-signed-shortcut-lost
format: 2
title: USDT HMRC BLOCK holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2724f59ac69cc55b24b30fd3250505a976263d89'
  code: bytecode
  code_url: https://etherscan.io/address/0x2724f59ac69cc55b24b30fd3250505a976263d89#code
  copies: 3
  family: 1467f67e740bf43dfaa9fe265e00a512
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x2724f59ac69cc55b24b30fd3250505a976263d89'
  fn: name()(string)
  is: USDT HMRC BLOCK
  says: the token is named USDT HMRC BLOCK
  for:
  - what
- id: supply
  call: '0x2724f59ac69cc55b24b30fd3250505a976263d89'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the token has a supply at the block
  for:
  - what
- id: permit-fn
  selector: '0x2724f59ac69cc55b24b30fd3250505a976263d89'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  selector: '0x2724f59ac69cc55b24b30fd3250505a976263d89'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: typehash
  bytecode: '0x2724f59ac69cc55b24b30fd3250505a976263d89'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x2724f59ac69cc55b24b30fd3250505a976263d89'
  has: 6020604051602081039080840390855afa
  says: the recovery is a STATICCALL forwarding all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-signer
  bytecode: '0x2724f59ac69cc55b24b30fd3250505a976263d89'
  has: 4b800e46
  says: the code reverts with ERC2612InvalidSigner when the recovered signer is not the owner
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x2724f59ac69cc55b24b30fd3250505a976263d89'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2724f59ac69cc55b24b30fd3250505a976263d89'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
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
- who: r-2724f59a-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bytecode with the shape of an OpenZeppelin ERC20 with ERC20Permit: permit (0xd505accf)
    hashes the EIP-2612 Permit typehash, recovers the signer through a STATICCALL that forwards all remaining gas
    (GAS STATICCALL) to the precompile, and reverts with ERC2612InvalidSigner (0x4b800e46) when the signer is not
    the owner. approve (0x095ea7b3) sets the caller''s own allowance. Under EIP-8151 recovery returns nothing for
    an account with real code, so such a holder''s permit fails; a delegated account still recovers. INFORMATIONAL
    PQ-19 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA precompile with no ERC-1271 path, and a direct approve exists, so PQ-19 INFORMATIONAL migration-notice fits; all checks pass and bytecode confirms the claims."
  claims: "44a67ccfb4a7f8f1749616284478d24047a10c3bf52cf657b7922b9263eea1c3"
related: []
---

## What happens

The USDT HMRC BLOCK token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x2724f59ac69cc55b24b30fd3250505a976263d89#code): permit hashes the Permit type and recovers its signer with ECDSA; the code never asks the holder's account.
- [Bytecode](https://etherscan.io/address/0x2724f59ac69cc55b24b30fd3250505a976263d89#code): the code also has a direct approve(address,uint256).

## Reviewer notes

### Mechanism

Unverified bytecode with the shape of an OpenZeppelin ERC20 with ERC20Permit: permit (0xd505accf) hashes the EIP-2612 Permit typehash, recovers the signer through a STATICCALL that forwards all remaining gas (GAS STATICCALL) to the precompile, and reverts with ERC2612InvalidSigner (0x4b800e46) when the signer is not the owner. approve (0x095ea7b3) sets the caller's own allowance. Under EIP-8151 recovery returns nothing for an account with real code, so such a holder's permit fails; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery call forwards GAS, not a constant.
- Ruled out: a proxy or unused implementation: no proxy slots, no DELEGATECALL, and totalSupply() is 1e28 at the block; runs.tsv lists no proxy or delegate running it.
- Ruled out: copies: two other addresses from the same deployer run this code (runs.tsv); this card is about this address only.

### Questions

- Who holds the supply: no holder balance was read, so whose money is at stake is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

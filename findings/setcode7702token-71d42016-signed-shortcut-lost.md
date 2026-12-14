---
id: setcode7702token-71d42016-signed-shortcut-lost
format: 2
title: SETCODE 7702 token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approval stops for holders whose accounts take real code; a direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71d42016d0e2923208ac31fc9fe74bd5dc9169d3'
  name: SetCode7702Token
  code: verified
  code_url: https://etherscan.io/address/0x71d42016d0e2923208ac31fc9fe74bd5dc9169d3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Before moving an account to real code, plan to approve spenders with a direct approve call instead of permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x71d42016d0e2923208ac31fc9fe74bd5dc9169d3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-fn
  source: '0x71d42016d0e2923208ac31fc9fe74bd5dc9169d3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 42
  - 65
  has: _approve(owner, spender, value);
  says: a valid permit signature sets the allowance, with no ERC-1271 fallback
  for:
  - evidence-1
  - what
- id: approve
  source: '0x71d42016d0e2923208ac31fc9fe74bd5dc9169d3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0x71d42016d0e2923208ac31fc9fe74bd5dc9169d3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: sel-approve
  selector: '0x71d42016d0e2923208ac31fc9fe74bd5dc9169d3'
  fn: approve(address,uint256)
  says: the deployed code has the approve function
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-71d42016, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SetCode7702Token: OpenZeppelin permit is ECDSA only, beside approve for the caller. Re-rated
    from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the owner (permit-recover); approve is direct (approve); both selectors present"
  claims: "9c18ff01493cd74eed46608f9370ec300b6675bd865fc0e343c21e7c4e34b972"
related: []
---

## What happens

The SETCODE 7702 token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x71d42016d0e2923208ac31fc9fe74bd5dc9169d3#code) recovers the signer with ECDSA and requires it to equal the named owner.
- [approve](https://etherscan.io/address/0x71d42016d0e2923208ac31fc9fe74bd5dc9169d3#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

SetCode7702Token is an OpenZeppelin ERC20 with ERC20Permit and nothing else (no owner, no mint after the constructor, no upgrade). ERC20Permit.permit (lines 42-65) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 59) and reverts unless it equals the owner argument (lines 60-62), then calls _approve(owner, spender, value). There is no ERC-1271 fallback. ERC20.approve (lines 120-124) calls the same _approve for msg.sender with no signature. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve, transfer and transferFrom do not recover anything and keep working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated issue: no fixed gas is given to the precompile (OpenZeppelin ECDSA.recover uses the ecrecover builtin) and nothing locks funds, since approve is open to the holder.
- Ruled out: an ERC-1271 path for holders with code: ERC20Permit.permit has none (lines 42-65).
- Ruled out: an implementation used only by proxies: the token is a plain contract with a constructor mint, no proxy points here in the dossier, and it is called directly.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

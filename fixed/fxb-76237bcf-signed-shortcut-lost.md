---
id: fxb-76237bcf-signed-shortcut-lost
format: 2
title: FXB_20261231 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76237bcfdbe8e06fb774663add96216961df4ff3'
  name: FXB
  code: verified
  code_url: https://etherscan.io/address/0x76237bcfdbe8e06fb774663add96216961df4ff3#code
  copies: 5
  family: 78bc4bb78bc8b9a7fef542437bba5eef
  upgradeable: 'no'
value:
  usd: 5990225
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x76237bcfdbe8e06fb774663add96216961df4ff3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x76237bcfdbe8e06fb774663add96216961df4ff3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x76237bcfdbe8e06fb774663add96216961df4ff3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x76237bcfdbe8e06fb774663add96216961df4ff3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x76237bcfdbe8e06fb774663add96216961df4ff3'
  file: lib/frax-standard-solidity/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 44
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x76237bcfdbe8e06fb774663add96216961df4ff3'
  file: lib/frax-standard-solidity/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x76237bcfdbe8e06fb774663add96216961df4ff3'
  file: lib/frax-standard-solidity/lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x76237bcfdbe8e06fb774663add96216961df4ff3'
  file: lib/frax-standard-solidity/lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  line: 132
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0x76237bcfdbe8e06fb774663add96216961df4ff3'
  fn: totalSupply()(uint256)
  is: '6046780873165932571809639'
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x76237bcfdbe8e06fb774663add96216961df4ff3'
  fn: symbol()(string)
  is: FXB_20261231
  says: the token's symbol is FXB_20261231
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20Permit.sol:61-62), no isValidSignature in code; direct approve exists (ERC20.sol:132); fits PQ-19."
  claims: "2dce599adb770eeb3aa2d84e35cb884c6eff70ca2c1e4957d064a60002e3d905"
related: []
---

## What happens

The FXB_20261231 token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x76237bcfdbe8e06fb774663add96216961df4ff3#code) recovers the signer with ECDSA and requires it to equal the holder; the holder's account is never asked.
- [approve](https://etherscan.io/address/0x76237bcfdbe8e06fb774663add96216961df4ff3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol line 44) builds its digest and recovers the signer on line 61; the recovered address must equal the holder (line 62) before the allowance is set. approve (ERC20.sol line 132) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: totalSupply() is nonzero at this address (a different series from the parent's FXB_20240630).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

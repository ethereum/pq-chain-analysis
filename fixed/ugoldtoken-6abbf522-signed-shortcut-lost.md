---
id: ugoldtoken-6abbf522-signed-shortcut-lost
format: 2
title: UGOLD permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the gasless permit is lost for holders with real code; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6abbf52276856dab63c5dee566965aa1a5fae664'
  name: UGOLDToken
  code: verified
  code_url: https://etherscan.io/address/0x5a7b08c96cb4fc528ce410f79231d8c35f5dff28#code
  proxy_of: '0x5a7b08c96cb4fc528ce410f79231d8c35f5dff28'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders who move their accounts to real code to approve spenders directly, since their permit signatures
  stop counting.
evidence_level: source
checks:
- id: permit
  source: '0x5a7b08c96cb4fc528ce410f79231d8c35f5dff28'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5a7b08c96cb4fc528ce410f79231d8c35f5dff28'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call with no code check or ERC-1271 fallback
  for:
  - what
- id: approve
  source: '0x5a7b08c96cb4fc528ce410f79231d8c35f5dff28'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 158
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no1271
  selector: '0x5a7b08c96cb4fc528ce410f79231d8c35f5dff28'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: notpaused
  call: '0x6abbf52276856dab63c5dee566965aa1a5fae664'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x6abbf52276856dab63c5dee566965aa1a5fae664'
  fn: totalSupply()(uint256)
  is: '3999986099300000000000000'
  says: holders hold 3,999,986.0993 UGOLD at the block
  for:
  - what
  - whose
- id: no1271legacy
  selector: '0x5a7b08c96cb4fc528ce410f79231d8c35f5dff28'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - evidence-1
- id: executor
  call: '0x6abbf52276856dab63c5dee566965aa1a5fae664'
  fn: policyExecutor()(address)
  is: '0xb40BDA013cD80dd9845dDC26216a152fc02f35B2'
  says: policy decisions go to a separate executor contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6abbf522, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the UGOLD token proxy accepts permit only on an ECDSA
    signature from the owner, with no ERC-1271 path; approve works directly and the token is not paused. The policy
    executor 0xb40bda01 the proxy forwards decisions to was not judged here. Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "542a2b458b7cbec18cefc7959f09df151d44319fcfa6135e2ce5019bb99faebd"
related: []
---

## What happens

The UGOLD token, live and not paused, lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code loses the permit path; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x5a7b08c96cb4fc528ce410f79231d8c35f5dff28#code) recovers the signer with ECDSA and requires it to equal the owner; no ERC-1271 path.
- [approve](https://etherscan.io/address/0x5a7b08c96cb4fc528ce410f79231d8c35f5dff28#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to UGOLDToken (EIP-1967 slot names 0x5a7b08c9 at the block). permit (ERC20PermitUpgradeable, lines 57-72) hashes the EIP-712 permit, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 142), and reverts unless the signer equals owner; then _approve. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for that holder. approve (ERC20Upgradeable lines 155-159) sets the caller's allowance directly. UGOLDToken does not override permit or approve. totalSupply is 3,999,986.0993 UGOLD and paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the implementation's code.
- Ruled out: a gas limit fixed in code: ecrecover is a Solidity call that forwards all remaining gas.
- Ruled out: the policy decisions (applyDecision, applyDecisions, lines 327-337) forward the packet and signature to a separate executor contract set in storage (0xb40bda01…35b2 at the block); any recovery there belongs to that contract's own row, not this one.
- Ruled out: an unused address: the proxy is initialized, holds a supply of 3,999,986.0993 UGOLD and is not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

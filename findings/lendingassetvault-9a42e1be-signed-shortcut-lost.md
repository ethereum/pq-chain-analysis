---
id: lendingassetvault-9a42e1be-signed-shortcut-lost
format: 2
title: pvWETH holders whose accounts take real code lose permit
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
  address: '0x9a42e1bea03154c758bec4866ec5ad214d4f2191'
  name: LendingAssetVault
  code: verified
  code_url: https://etherscan.io/address/0x9a42e1bea03154c758bec4866ec5ad214d4f2191#code
  copies: 5
  family: e560d2a1891d4f5195d8d838973e0745
  upgradeable: 'no'
  admin: '0x88eafe23769a4fc2bbf52e77767c3693e6acfbd5'
value:
  usd: 4808
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x9a42e1bea03154c758bec4866ec5ad214d4f2191'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9a42e1bea03154c758bec4866ec5ad214d4f2191'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x9a42e1bea03154c758bec4866ec5ad214d4f2191'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9a42e1bea03154c758bec4866ec5ad214d4f2191'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0x9a42e1bea03154c758bec4866ec5ad214d4f2191'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 44
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x9a42e1bea03154c758bec4866ec5ad214d4f2191'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x9a42e1bea03154c758bec4866ec5ad214d4f2191'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x9a42e1bea03154c758bec4866ec5ad214d4f2191'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  line: 127
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0x9a42e1bea03154c758bec4866ec5ad214d4f2191'
  fn: totalSupply()(uint256)
  is: 2605772663284720593
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0x9a42e1bea03154c758bec4866ec5ad214d4f2191'
  fn: symbol()(string)
  is: pvWETH
  says: the token's symbol is pvWETH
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer==owner (ERC20Permit.sol:61-62), no ERC-1271 selector; direct approve (ERC20.sol:127) remains, matching PQ-19."
  claims: "233be4973f106a0cd7f25e1101f9cbb877042c31b93297f56945674333afb516"
related: []
---

## What happens

The pvWETH token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9a42e1bea03154c758bec4866ec5ad214d4f2191#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9a42e1bea03154c758bec4866ec5ad214d4f2191#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 44) recovers the signer on line 61 and requires it to equal the holder on line 62 before setting the allowance. approve (ERC20.sol, line 127) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in this deployment's code.
- Ruled out: an unused copy: totalSupply() here is nonzero at the block.
- Ruled out: same product as the parent: no, this deployment is pvWETH with its own supply and admin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

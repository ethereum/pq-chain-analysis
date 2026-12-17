---
id: iondepositor-a8439700-signed-shortcut-lost
format: 2
title: IonDepositor share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  name: IonDepositor
  code: verified
  code_url: https://etherscan.io/address/0xa84397004abe8229cc481ce91ba850ecd8204822#code
  copies: 1
  admin: '0x22f5413c075ccd56d575a54763831c4c27a37bdb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  line: 476
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  line: 490
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  line: 514
  has: if (recoveredAddress == address(0) || recoveredAddress != owner)
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 157
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
- id: supply
  call: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  fn: totalSupply()(uint256)
  is: '326565693897255352395056069'
  says: the adapter has shares outstanding at this address
  for:
  - what
- id: name
  call: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  fn: name()(string)
  is: VaultCraft IonDepositor Wrapped liquid staked Ether 2.0 Adapter
  says: the share token's name at this address
  for:
  - what
- id: paused
  call: '0xa84397004abe8229cc481ce91ba850ecd8204822'
  fn: paused()(bool)
  is: false
  says: the adapter is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a8439700, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "9368f134a9645b29d078994d007a15ca7a42e07c41c653c87ca052e414cdf891"
related: []
---

## What happens

This VaultCraft adapter's wstETH vault shares can be approved with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa84397004abe8229cc481ce91ba850ecd8204822#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xa84397004abe8229cc481ce91ba850ecd8204822#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (src/vault/adapter/abstracts/AdapterBase.sol, line 476) reverts past its deadline (line 485), recovers the signer with ecrecover over the EIP-712 digest (line 490), requires it to be nonzero and equal to the holder (line 514), then sets the allowance (line 517). The pause flag does not guard permit, and paused() is false at the block. approve (ERC20Upgradeable.sol, line 155) sets the caller's own allowance. Neither ERC-1271 selector is in the runtime code, so a holder with real code is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; an EIP-7702 delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an unused implementation: this address is initialized and in use: owner() is set, totalSupply() is 326,565,693,897,255,352,395,056,069 share units and name() reads VaultCraft IonDepositor Wrapped liquid staked Ether 2.0 Adapter.
- Ruled out: an ERC-1271 path for holders with code: neither 1626ba7e nor 20c13b0b is in the runtime code, and permit has no code-size branch (lines 476-518).
- Ruled out: another signed function: permit is the only ecrecover in the verified source.
- Ruled out: a closed path: permit checks only its deadline and the signer; the contract is not paused at the block.
- Ruled out: a rated issue: nothing here fails with nobody migrating; permit forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

---
id: plusfund-257c71ec-signed-shortcut-lost
format: 2
title: TKCASH+ holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x257c71ecdb944ec09780c97e874ed41e98e00913'
  name: PlusFund
  project: asseto
  label: 'deployed by Asseto: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9#code
  proxy_of: '0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9'
  copies: 6
  family: 6323c3e0c3ba7c2deed95716a71d0666
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0x257c71ecdb944ec09780c97e874ed41e98e00913'
  fn: symbol()(string)
  is: TKCASH+
  says: the token's symbol is TKCASH+
  for:
  - what
- id: supply
  call: '0x257c71ecdb944ec09780c97e874ed41e98e00913'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has no supply at the block
  for:
  - what
- id: permit-fn
  selector: '0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
- id: team
  source: '0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9'
  file: contracts/token/PlusFund.sol
  line: 3
  has: Copyright (c) 2025 Asseto Fintech Limited
  says: the verified source names Asseto Fintech Limited as its copyright holder
  for:
  - project
- id: not-paused
  call: '0x257c71ecdb944ec09780c97e874ed41e98e00913'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-257c71ec, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: TKCASH+ permit checks ECDSA only, no ERC-1271 path; approve is not overridden
    and stays open. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and matches the holder with no ERC-1271 call (recover, match, no-1271); approve-body sets the caller's allowance"
  claims: "af965cdf9522939ecb2899353c72012b620428a37abe63847d8223dbbde29616"
related: []
---

## What happens

The TKCASH+ token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. It is not paused, and its supply is zero: no one holds it yet. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x19e13ab58f54ff27df2254d858acbbe2e96c1fa9#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to PlusFund. permit (ERC20PermitUpgradeable.sol, line 47) builds the EIP-712 digest, recovers the signer on line 64 and requires it to equal the holder on line 65 before setting the allowance. PlusFund overrides transfer, transferFrom and balanceOf but neither approve nor permit, so the OpenZeppelin ones run: approve (ERC20Upgradeable.sol, line 143) sets the caller's own allowance with no signature. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so permit refuses its signatures; a delegated account still recovers. State at the block: not paused, totalSupply 0, nextId 0, USDT is a supported token, and the admin role is held by a TimelockController with a two-day delay.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation code, and permit has no such branch.
- Ruled out: a more derived approve or permit override: PlusFund.sol overrides transfer, transferFrom and balanceOf only; rg finds no approve or permit in the project's own files.
- Ruled out: another signed function: no other function in the source recovers a signature.
- Ruled out: a rated issue: nothing here fails with nobody migrating; permit forwards all gas to the recovery through OpenZeppelin ECDSA.
- Ruled out: a paused or retired path: paused() is false at the block, so permit and approve are open; the supply is zero, so no holder is affected today.
- Ruled out: other copies: the dossier names none of the other five addresses the study counts in this code family, and the study's family table gives all six a value of 0; I could not list them without logs. 0x498d9329 (CASH+) and 0x0e6fce64 (PGNGI+) run other PlusFund implementations (0xd700d2cd and 0xd8e75f2d in their EIP-1967 slots at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

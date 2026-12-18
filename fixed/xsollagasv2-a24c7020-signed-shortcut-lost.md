---
id: xsollagasv2-a24c7020-signed-shortcut-lost
format: 2
title: XLA holders whose accounts take real code lose permit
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
  address: '0xa24c70209c857cb5a5a0ff0758a6f50000233d2f'
  name: XsollaGasV2
  code: verified
  code_url: https://etherscan.io/address/0xf05296c01a75a499ec8bd292de8e7e8d09b0663a#code
  proxy_of: '0xf05296c01a75a499ec8bd292de8e7e8d09b0663a'
  copies: 2
  family: c54a0134b7d5700e0d9f117de66374c3
  upgradeable: 'yes'
  admin: '0x363e65bcb747507c90498a39acdc3893cf774708'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1408
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf05296c01a75a499ec8bd292de8e7e8d09b0663a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf05296c01a75a499ec8bd292de8e7e8d09b0663a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xf05296c01a75a499ec8bd292de8e7e8d09b0663a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xf05296c01a75a499ec8bd292de8e7e8d09b0663a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xf05296c01a75a499ec8bd292de8e7e8d09b0663a'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.7.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xf05296c01a75a499ec8bd292de8e7e8d09b0663a'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.7.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xf05296c01a75a499ec8bd292de8e7e8d09b0663a'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.7.0/token/ERC20/ERC20Upgradeable.sol
  line: 143
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xf05296c01a75a499ec8bd292de8e7e8d09b0663a'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.7.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xa24c70209c857cb5a5a0ff0758a6f50000233d2f'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xa24c70209c857cb5a5a0ff0758a6f50000233d2f'
  fn: symbol()(string)
  is: XLA
  says: the token's symbol is XLA
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related: []
---

## What happens

The XLA token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf05296c01a75a499ec8bd292de8e7e8d09b0663a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf05296c01a75a499ec8bd292de8e7e8d09b0663a#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (dependencies/@openzeppelin-contracts-upgradeable-5.7.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol, line 47) builds its digest and recovers the signer on line 64; the recovered address must equal the holder (line 65) before the allowance is set. approve (dependencies/@openzeppelin-contracts-upgradeable-5.7.0/token/ERC20/ERC20Upgradeable.sol, line 143) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.

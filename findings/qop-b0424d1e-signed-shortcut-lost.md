---
id: qop-b0424d1e-signed-shortcut-lost
format: 2
title: BRAD holders whose accounts take real code lose permit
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
  address: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  name: QOP
  code: verified
  code_url: https://etherscan.io/address/0xb0424d1ecee7012abd2d81556536810a836e3433#code
  copies: 7
  family: 8406f1a667222f4adeedaf4bd4d1e180
  upgradeable: 'no'
  admin: '0x7764460ca5121807fa18c1f8fc2dabb8de4da602'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 42
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/ERC20.sol'
  line: 120
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: entry-permit
  selector: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-permit-none
  source: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  file: '@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 42
  - 65
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: supply
  call: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xb0424d1ecee7012abd2d81556536810a836e3433'
  fn: symbol()(string)
  is: BRAD
  says: the token's symbol is BRAD
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires owner (ERC20Permit.sol:59-60), approve is direct (ERC20.sol:120), no ERC-1271 path; supply and symbol read at the block"
  claims: "dc74ed192c12e029ca35ce19901a8b8083d83484833db6931df626fc4a749330"
related: []
---

## What happens

The BRAD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb0424d1ecee7012abd2d81556536810a836e3433#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb0424d1ecee7012abd2d81556536810a836e3433#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts@5.7.0/token/ERC20/extensions/ERC20Permit.sol, line 42) builds its digest and recovers the signer on line 59; the recovered address must equal the holder (line 60) before the allowance is set. approve (@openzeppelin/contracts@5.7.0/token/ERC20/ERC20.sol, line 120) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000 base units.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

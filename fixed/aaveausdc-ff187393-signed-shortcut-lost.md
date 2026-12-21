---
id: aaveausdc-ff187393-signed-shortcut-lost
format: 2
title: aUSDC holders whose accounts take real code lose permit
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
  address: '0xff187393e76d7bdf35829d2e571d8d47e1b2cd57'
  name: AaveAUSDC
  code: verified
  code_url: https://etherscan.io/address/0xff187393e76d7bdf35829d2e571d8d47e1b2cd57#code
  copies: 1
  upgradeable: 'no'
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
  bytecode: '0xff187393e76d7bdf35829d2e571d8d47e1b2cd57'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xff187393e76d7bdf35829d2e571d8d47e1b2cd57'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xff187393e76d7bdf35829d2e571d8d47e1b2cd57'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xff187393e76d7bdf35829d2e571d8d47e1b2cd57'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xff187393e76d7bdf35829d2e571d8d47e1b2cd57'
  file: Finic_aUSDC.sol
  line: 304
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xff187393e76d7bdf35829d2e571d8d47e1b2cd57'
  file: Finic_aUSDC.sol
  line: 310
  has: require(ecrecover(digest, vv, r, ss) == o, "bad sig");
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xff187393e76d7bdf35829d2e571d8d47e1b2cd57'
  file: Finic_aUSDC.sol
  line: 331
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: supply
  call: '0xff187393e76d7bdf35829d2e571d8d47e1b2cd57'
  fn: totalSupply()(uint256)
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xff187393e76d7bdf35829d2e571d8d47e1b2cd57'
  fn: symbol()(string)
  is: aUSDC
  says: the token's symbol is aUSDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews: []
related: []
---

## What happens

The aUSDC token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xff187393e76d7bdf35829d2e571d8d47e1b2cd57#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xff187393e76d7bdf35829d2e571d8d47e1b2cd57#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Finic_aUSDC.sol, line 304) builds its digest and recovers the signer on line 310; the recovered address must equal the holder (line 310) before the allowance is set. approve (Finic_aUSDC.sol, line 331) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 115,792,089,237,316,195,423,570,985,008,687,907,853,269,984,665,640,564,039,457,584,007,913,129,639,935 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.

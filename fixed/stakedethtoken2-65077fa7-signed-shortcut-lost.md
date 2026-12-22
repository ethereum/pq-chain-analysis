---
id: stakedethtoken2-65077fa7-signed-shortcut-lost
format: 2
title: sETH-h holders whose accounts take real code lose permit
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
  address: '0x65077fa7df8e38e135bd4052ac243f603729892d'
  name: StakedEthToken2
  code: verified
  code_url: https://etherscan.io/address/0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe#code
  proxy_of: '0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe'
  copies: 2
  family: 9d0dfba3763b0bf193c4ccc4ba065e9c
  upgradeable: 'yes'
  admin: '0x4a09d1f7abb11b6e29c5b1ca639d092f687c3827'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe'
  file: ERC20PermitUpgradeable.sol
  line: 50
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe'
  file: ERC20PermitUpgradeable.sol
  line: 67
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe'
  file: ERC20Upgradeable.sol
  line: 124
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe'
  file: ERC20PermitUpgradeable.sol
  line: 68
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x65077fa7df8e38e135bd4052ac243f603729892d'
  fn: totalSupply()(uint256)
  is: 109143625944950861
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x65077fa7df8e38e135bd4052ac243f603729892d'
  fn: symbol()(string)
  is: sETH-h
  says: the token's symbol is sETH-h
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
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit (ERC20PermitUpgradeable.sol:67-68) needs ECDSA recovery to equal owner, with no ERC-1271 path; approve (ERC20Upgradeable.sol:124) sets the caller's allowance directly; supply is nonzero"
  claims: "aad4994bd6abbcd68c168617d8ae8f7b3ab0f6904a495b4107ff02b96325c1a3"
related: []
---

## What happens

The sETH-h token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xeea24ca5e084d83e3731e7dd400e0e56bc66eafe#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20PermitUpgradeable.sol, line 50) builds its digest and recovers the signer on line 67; the recovered address must equal the holder (line 68) before the allowance is set. approve (ERC20Upgradeable.sol, line 124) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 109,143,625,944,950,861 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

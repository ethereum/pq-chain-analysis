---
id: inugami-7b2ce550-signed-shortcut-lost
format: 2
title: INU holders whose accounts take real code lose permit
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
  address: '0x7b2ce550cc1e96976abc9097242c9d43d84a5f74'
  name: Inugami
  code: verified
  code_url: https://etherscan.io/address/0x7b2ce550cc1e96976abc9097242c9d43d84a5f74#code
  copies: 5
  family: 1baf58d218f52e31ef202e7f4d674e38
  upgradeable: 'no'
  admin: '0xbf87b4e5e300d42fd726f238ecf79f21d3c36f5a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x7b2ce550cc1e96976abc9097242c9d43d84a5f74'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7b2ce550cc1e96976abc9097242c9d43d84a5f74'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x7b2ce550cc1e96976abc9097242c9d43d84a5f74'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x7b2ce550cc1e96976abc9097242c9d43d84a5f74'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x7b2ce550cc1e96976abc9097242c9d43d84a5f74'
  file: Inugami.sol
  line: 2393
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7b2ce550cc1e96976abc9097242c9d43d84a5f74'
  file: Inugami.sol
  line: 2410
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x7b2ce550cc1e96976abc9097242c9d43d84a5f74'
  file: Inugami.sol
  line: 441
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x7b2ce550cc1e96976abc9097242c9d43d84a5f74'
  file: Inugami.sol
  line: 2411
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x7b2ce550cc1e96976abc9097242c9d43d84a5f74'
  fn: totalSupply()(uint256)
  is: 500000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x7b2ce550cc1e96976abc9097242c9d43d84a5f74'
  fn: symbol()(string)
  is: INU
  says: the token's symbol is INU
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit (Inugami.sol:2410-2411) recovers with ECDSA and requires signer == owner, with no ERC-1271 path; approve (line 441) sets the caller's allowance directly. That fits PQ-19."
  claims: "25972fea380e4ddb10ed42b20781af721af3eb45dc8cef736324714cdc390c40"
related: []
---

## What happens

The INU token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7b2ce550cc1e96976abc9097242c9d43d84a5f74#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7b2ce550cc1e96976abc9097242c9d43d84a5f74#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Inugami.sol, line 2393) builds its digest and recovers the signer on line 2410; the recovered address must equal the holder (line 2411) before the allowance is set. approve (Inugami.sol, line 441) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 500,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

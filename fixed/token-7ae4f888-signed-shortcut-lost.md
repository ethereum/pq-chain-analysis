---
id: token-7ae4f888-signed-shortcut-lost
format: 2
title: GENOME holders whose accounts take real code lose permit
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
  address: '0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2#code
  copies: 2
  family: c25bf6cace73b3561d9b22f96afe5b9b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2'
  file: lib/solady/src/tokens/ERC20.sol
  line: 303
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2'
  file: lib/solady/src/tokens/ERC20.sol
  line: 351
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2'
  file: lib/solady/src/tokens/ERC20.sol
  line: 172
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2'
  file: lib/solady/src/tokens/ERC20.sol
  line: 357
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2'
  fn: symbol()(string)
  is: GENOME
  says: the token's symbol is GENOME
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Checks confirm permit recovers with ecrecover (ERC20.sol:351) and needs the result to equal the owner (357). It has no 1271 selector, and direct approve (172) stays open, so PQ-19 fits."
  claims: "4428061b4e16ff080f709fad3f6081d9075b15729b9ce0576593da5a6b80cbbb"
related: []
---

## What happens

The GENOME token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2#code) calls the ecrecover precompile in assembly and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7ae4f8885f6cfa41a692cb9da3789cfa6a83e9f2#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solady/src/tokens/ERC20.sol, line 303) builds its digest and recovers the signer on line 351; the recovered address must equal the holder (line 357) before the allowance is set. approve (lib/solady/src/tokens/ERC20.sol, line 172) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

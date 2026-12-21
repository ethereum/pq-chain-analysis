---
id: benchmarkerc20-d6ad5e8e-signed-shortcut-lost
format: 2
title: BENCHMARK_ERC20 holders whose accounts take real code lose permit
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
  address: '0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22'
  name: BenchmarkERC20
  code: verified
  code_url: https://etherscan.io/address/0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22#code
  copies: 2
  family: 821cc2a590195a099c08bb5630a35aed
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
  bytecode: '0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22'
  file: lib/solady/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22'
  fn: totalSupply()(uint256)
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639934
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22'
  fn: symbol()(string)
  is: BENCHMARK_ERC20
  says: the token's symbol is BENCHMARK_ERC20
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: On the node, Solady permit recovers the signer with ecrecover only (line 448) and requires the owner (line 454), there is no 1271 selector, and approve (line 186) stays open: PQ-19 holds."
  claims: "69b40468a54ae4b0c71b7e88925bb0c27448706ae95c0eb3f357a9b1be1dafcf"
related: []
---

## What happens

The BENCHMARK_ERC20 token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22#code) calls the ecrecover precompile in assembly and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xd6ad5e8e1aa6af9186aa9d5835fcd745d436ea22#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (lib/solady/src/tokens/ERC20.sol, line 389) builds its digest and recovers the signer on line 448; the recovered address must equal the holder (line 454) before the allowance is set. approve (lib/solady/src/tokens/ERC20.sol, line 186) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 115,792,089,237,316,195,423,570,985,008,687,907,853,269,984,665,640,564,039,457,584,007,913,129,639,934 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

---
id: utrump-24b19bfb-signed-shortcut-lost
format: 2
title: MATATA holders whose accounts take real code lose permit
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
  address: '0x24b19bfba54af9d0622cb20ee26311535a4755fb'
  name: UTrump
  code: verified
  code_url: https://etherscan.io/address/0x24b19bfba54af9d0622cb20ee26311535a4755fb#code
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
  bytecode: '0x24b19bfba54af9d0622cb20ee26311535a4755fb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x24b19bfba54af9d0622cb20ee26311535a4755fb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x24b19bfba54af9d0622cb20ee26311535a4755fb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x24b19bfba54af9d0622cb20ee26311535a4755fb'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x24b19bfba54af9d0622cb20ee26311535a4755fb'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 393
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x24b19bfba54af9d0622cb20ee26311535a4755fb'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 452
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x24b19bfba54af9d0622cb20ee26311535a4755fb'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 190
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x24b19bfba54af9d0622cb20ee26311535a4755fb'
  file: npm/solady@0.1.26/src/tokens/ERC20.sol
  line: 458
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x24b19bfba54af9d0622cb20ee26311535a4755fb'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x24b19bfba54af9d0622cb20ee26311535a4755fb'
  fn: symbol()(string)
  is: MATATA
  says: the token's symbol is MATATA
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Solady permit recovers via ecrecover at line 452 and requires owner match at 458, there is no 1271 selector, and approve at line 190 stays open as a direct call: PQ-19 holds."
  claims: "ecb1f82dacd2fe6bb2919626e68cf4c0cbd85c2b5b8014d1950114ffdf88aadb"
related: []
---

## What happens

The MATATA token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x24b19bfba54af9d0622cb20ee26311535a4755fb#code) calls the ecrecover precompile in assembly and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x24b19bfba54af9d0622cb20ee26311535a4755fb#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (npm/solady@0.1.26/src/tokens/ERC20.sol, line 393) builds its digest and recovers the signer on line 452; the recovered address must equal the holder (line 458) before the allowance is set. approve (npm/solady@0.1.26/src/tokens/ERC20.sol, line 190) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 10,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

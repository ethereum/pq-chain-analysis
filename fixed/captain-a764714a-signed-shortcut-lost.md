---
id: captain-a764714a-signed-shortcut-lost
format: 2
title: CPN holders whose accounts take real code lose permit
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
  address: '0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc'
  name: Captain
  code: verified
  code_url: https://etherscan.io/address/0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc#code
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
  bytecode: '0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc'
  file: Captain.sol
  line: 332
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc'
  file: Captain.sol
  line: 379
  has: pop(staticcall(gas(), 1, 0, 0x80, 0x20, 0x20))
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc'
  file: Captain.sol
  line: 150
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc'
  file: Captain.sol
  line: 385
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc'
  fn: totalSupply()(uint256)
  is: 696969696969000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc'
  fn: symbol()(string)
  is: CPN
  says: the token's symbol is CPN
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

The CPN token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc#code) calls the ecrecover precompile in assembly and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xa764714ad837b4cf7d2dd7670733c6e3aad7c6bc#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Captain.sol, line 332) builds its digest and recovers the signer on line 379; the recovered address must equal the holder (line 385) before the allowance is set. approve (Captain.sol, line 150) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 696,969,696,969,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.

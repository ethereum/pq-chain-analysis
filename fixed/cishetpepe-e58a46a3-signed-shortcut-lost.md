---
id: cishetpepe-e58a46a3-signed-shortcut-lost
format: 2
title: CISHETPEPE holders whose accounts take real code lose permit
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
  address: '0xe58a46a39f23616860cd8dc1a52ee8697a259095'
  name: CisHetPepe
  code: verified
  code_url: https://etherscan.io/address/0xe58a46a39f23616860cd8dc1a52ee8697a259095#code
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
  bytecode: '0xe58a46a39f23616860cd8dc1a52ee8697a259095'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe58a46a39f23616860cd8dc1a52ee8697a259095'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xe58a46a39f23616860cd8dc1a52ee8697a259095'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe58a46a39f23616860cd8dc1a52ee8697a259095'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xe58a46a39f23616860cd8dc1a52ee8697a259095'
  file: CisHetPepe.sol
  line: 384
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe58a46a39f23616860cd8dc1a52ee8697a259095'
  file: CisHetPepe.sol
  line: 432
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all the gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xe58a46a39f23616860cd8dc1a52ee8697a259095'
  file: CisHetPepe.sol
  line: 253
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xe58a46a39f23616860cd8dc1a52ee8697a259095'
  file: CisHetPepe.sol
  line: 438
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xe58a46a39f23616860cd8dc1a52ee8697a259095'
  fn: totalSupply()(uint256)
  is: 100056292219164373280
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xe58a46a39f23616860cd8dc1a52ee8697a259095'
  fn: symbol()(string)
  is: CISHETPEPE
  says: the token's symbol is CISHETPEPE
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit recovers with ecrecover at line 432 and requires the owner at line 438, with no ERC-1271 path; approve at line 253 sets the caller's allowance directly, so PQ-19 holds."
  claims: "2e2305ecefd0eec39a336467056c379811be98fb13138c3d866d8aed79895226"
related: []
---

## What happens

The CISHETPEPE token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xe58a46a39f23616860cd8dc1a52ee8697a259095#code) calls the ecrecover precompile in assembly and reverts unless the result is the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe58a46a39f23616860cd8dc1a52ee8697a259095#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CisHetPepe.sol, line 384) builds its digest and recovers the signer on line 432; the recovered address must equal the holder (line 438) before the allowance is set. approve (CisHetPepe.sol, line 253) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 100,056,292,219,164,373,280 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

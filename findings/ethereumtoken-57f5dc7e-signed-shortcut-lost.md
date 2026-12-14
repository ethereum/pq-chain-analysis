---
id: ethereumtoken-57f5dc7e-signed-shortcut-lost
format: 2
title: ETH holders whose accounts take real code lose permit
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
  address: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  name: EthereumToken
  code: verified
  code_url: https://etherscan.io/address/0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe#code
  copies: 2
  family: 08804a9bc3857d6609e5eb072003f42e
  upgradeable: 'no'
  admin: '0x73abff40c69a4e36f90fde51c98bf8b3371634ec'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  file: EthereumToken.sol
  line: 208
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  file: EthereumToken.sol
  line: 234
  has: address recovered = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  file: EthereumToken.sol
  line: 76
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  file: EthereumToken.sol
  line: 235
  has: require(recovered == owner_, "Invalid signature");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: entry-permit
  selector: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-permit-none
  source: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  file: EthereumToken.sol
  lines:
  - 208
  - 237
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: supply
  call: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  fn: totalSupply()(uint256)
  is: 696969696000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe'
  fn: symbol()(string)
  is: ETH
  says: the token's symbol is ETH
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
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: EthereumToken.sol:208\u2013237 confirms the live ECDSA-only permit path; lines 76\u201378 preserve direct approve, matching PQ-19, and brief.md lists no duplicate."
  claims: "58ab22d21079f332548b79bcb59f1e592d677f7375c67a3799618b17aa4cf521"
related: []
---

## What happens

The ETH token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x57f5dc7e29b31e13a01c0ae6066ef5d5f7beefbe#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (EthereumToken.sol, line 208) builds its digest and recovers the signer on line 234; the recovered address must equal the holder (line 235) before the allowance is set. approve (EthereumToken.sol, line 76) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 696,969,696,000,000,000,000,000,000 base units.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

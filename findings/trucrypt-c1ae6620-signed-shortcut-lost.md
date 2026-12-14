---
id: trucrypt-c1ae6620-signed-shortcut-lost
format: 2
title: TCT holders whose accounts take real code lose permit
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
  address: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  name: Trucrypt
  code: verified
  code_url: https://etherscan.io/address/0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0ee320fb12c66e1a7a97115b373322e775c94200'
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
  bytecode: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  file: contracts/openzeppelin/ERC20Permit.sol
  line: 44
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  file: contracts/openzeppelin/ERC20Permit.sol
  line: 70
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  file: contracts/openzeppelin/ERC20.sol
  line: 123
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  file: contracts/openzeppelin/ERC20Permit.sol
  line: 71
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: entry-permit
  selector: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-permit-none
  source: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  file: contracts/openzeppelin/ERC20Permit.sol
  lines:
  - 44
  - 76
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: supply
  call: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7'
  fn: symbol()(string)
  is: TCT
  says: the token's symbol is TCT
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
  note: "tools/verify_card.py, codex: ERC20Permit.sol:70\u201375 requires ECDSA recovery matching the holder; ERC20.sol:123\u2013130 preserves direct approval. Checks establish a live permit path, no ERC-1271 fallback and no duplicate."
  claims: "2324bb98ecd4ce4b14d0505ce8ba303b80725c5d1ad1110e545c458fccb8de03"
related: []
---

## What happens

The TCT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc1ae6620c0c8a435a3ce5407c1aaf678e8afa8b7#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/openzeppelin/ERC20Permit.sol, line 44) builds its digest and recovers the signer on line 70; the recovered address must equal the holder (line 71) before the allowance is set. approve (contracts/openzeppelin/ERC20.sol, line 123) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 10,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

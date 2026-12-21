---
id: artenis-fcf3e5f0-signed-shortcut-lost
format: 2
title: ATS holders whose accounts take real code lose permit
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
  address: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  name: Artenis
  code: verified
  code_url: https://etherscan.io/address/0xfcf3e5f0370c716372d71481a209dba5d1410c9c#code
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
  bytecode: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  file: Artenis.sol
  line: 4083
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  file: Artenis.sol
  line: 4100
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  file: Artenis.sol
  line: 427
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  file: Artenis.sol
  line: 4101
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: entry-permit
  selector: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-permit-none
  source: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  file: Artenis.sol
  lines:
  - 4083
  - 4106
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: supply
  call: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  fn: totalSupply()(uint256)
  is: 750000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xfcf3e5f0370c716372d71481a209dba5d1410c9c'
  fn: symbol()(string)
  is: ATS
  says: the token's symbol is ATS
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
  note: "tools/verify_card.py, codex: Artenis.sol:4083\u20134106 confirms live ECDSA-only permit; approve at line 427 preserves direct approval, matching PQ-19. Pinned checks support deployment and no duplicates are listed."
  claims: "f378add0f36c8c0a093e304cc5a7ed55b632fea8f0cdbbb52985b6bc9bec594a"
related: []
---

## What happens

The ATS token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xfcf3e5f0370c716372d71481a209dba5d1410c9c#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfcf3e5f0370c716372d71481a209dba5d1410c9c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Artenis.sol, line 4083) builds its digest and recovers the signer on line 4100; the recovered address must equal the holder (line 4101) before the allowance is set. approve (Artenis.sol, line 427) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 750,000,000,000,000,000,000,000 base units.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

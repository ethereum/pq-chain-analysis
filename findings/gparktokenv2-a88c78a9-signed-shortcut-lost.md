---
id: gparktokenv2-a88c78a9-signed-shortcut-lost
format: 2
title: GPARK holders whose accounts take real code lose permit and signed delegation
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
  address: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  name: GParkTokenV2
  code: verified
  code_url: https://etherscan.io/address/0xa88c78a9b635c9724103baa7745c2a32e9b9f1da#code
  copies: 1
  admin: '0x4c7635ec1f6870cbbd58c13e3aeb4e43b7ee7183'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; a direct approve and
  delegate call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  file: ERC20Permit.sol
  line: 44
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  file: ERC20.sol
  line: 126
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
- id: match
  source: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  file: ERC20Permit.sol
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: entry-permit
  selector: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-permit-none
  source: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  file: ERC20Permit.sol
  lines:
  - 44
  - 67
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: bysig-fn
  selector: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  file: Votes.sol
  line: 143
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  file: Votes.sol
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  file: Votes.sol
  line: 161
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  file: Votes.sol
  line: 135
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-3
- id: entry-vote
  selector: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig, the function the signed path enters through
  for:
  - notes
- id: guard-vote-none
  source: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  file: Votes.sol
  lines:
  - 143
  - 162
  has: function delegateBySig
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: supply
  call: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  fn: totalSupply()(uint256)
  is: 21000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xa88c78a9b635c9724103baa7745c2a32e9b9f1da'
  fn: symbol()(string)
  is: GPARK
  says: the token's symbol is GPARK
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
  note: "tools/verify_card.py, codex: Verified source and pinned checks confirm live ECDSA-only permit and delegateBySig beside direct approve and delegate, fitting PQ-19; no duplicate is listed."
  claims: "7f7ca3457e69f9b8daf236b2552d27889bf784d63953a5374ce92d8c39b9cbac"
related: []
---

## What happens

The GPARK token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xa88c78a9b635c9724103baa7745c2a32e9b9f1da#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xa88c78a9b635c9724103baa7745c2a32e9b9f1da#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0xa88c78a9b635c9724103baa7745c2a32e9b9f1da#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 44) builds its digest and recovers the signer on line 61; the recovered address must equal the holder (line 62) before the allowance is set. approve (ERC20.sol, line 126) sets the caller's own allowance. delegateBySig (Votes.sol, line 143) recovers the signer on line 154 and delegates that signer's votes on line 161. delegate (Votes.sol, line 135) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 21,000,000,000,000,000,000,000,000 base units.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery. The signed path through delegateBySig is open at the block: no guard on stored state stands between it and the recovery.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

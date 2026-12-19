---
id: pair-d472fb1a-signed-shortcut-lost
format: 2
title: sAMM-NOTUSDC/NOTUSDt holders whose accounts take real code lose permit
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
  address: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  name: Pair
  code: verified
  code_url: https://etherscan.io/address/0xd472fb1a19391ebf8d9af47e4f293fb39651c599#code
  copies: 6
  family: e7995a681e77414ec6ee3566f6ee1ba7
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
  bytecode: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  file: contracts/Pair.sol
  line: 519
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  file: contracts/Pair.sol
  line: 537
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  file: contracts/Pair.sol
  line: 512
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  file: contracts/Pair.sol
  line: 538
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, 'ISIG');
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: entry-permit
  selector: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-permit-none
  source: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  file: contracts/Pair.sol
  lines:
  - 519
  - 542
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: supply
  call: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  fn: totalSupply()(uint256)
  is: 100000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xd472fb1a19391ebf8d9af47e4f293fb39651c599'
  fn: symbol()(string)
  is: sAMM-NOTUSDC/NOTUSDt
  says: the token's symbol is sAMM-NOTUSDC/NOTUSDt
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
  note: "tools/verify_card.py, codex: Pair.sol:512\u2013542 confirms ECDSA-only permit and surviving direct approve; pinned checks establish deployment and supply, no global guard closes permit, and no duplicate is filed."
  claims: "f588f433bd47da72a5fa1a2fd8f80d807ad609cfa9579f6d74e6c8897124ac1e"
related: []
---

## What happens

The sAMM-NOTUSDC/NOTUSDt token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd472fb1a19391ebf8d9af47e4f293fb39651c599#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xd472fb1a19391ebf8d9af47e4f293fb39651c599#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (contracts/Pair.sol, line 519) builds its digest and recovers the signer on line 537; the recovered address must equal the holder (line 538) before the allowance is set. approve (contracts/Pair.sol, line 512) sets the caller's own allowance. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 100,000,000,000,000,000,000 base units.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

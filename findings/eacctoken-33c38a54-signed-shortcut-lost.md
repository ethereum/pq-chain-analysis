---
id: eacctoken-33c38a54-signed-shortcut-lost
format: 2
title: EACC holders whose accounts take real code lose permit and signed delegation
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
  address: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  name: EACCToken
  code: verified
  code_url: https://etherscan.io/address/0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f#code
  copies: 1
  admin: '0x8115f3dbb2df930cc07b8d910c3bb06b5b9bf573'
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
  bytecode: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 132
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
- id: match
  source: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: entry-permit
  selector: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit, the function the signed path enters through
  for:
  - notes
- id: guard-permit-none
  source: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 44
  - 67
  has: function permit
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: bysig-fn
  selector: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 142
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 153
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 160
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 134
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-3
- id: entry-vote
  selector: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig, the function the signed path enters through
  for:
  - notes
- id: guard-vote-none
  source: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 142
  - 161
  has: function delegateBySig
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: supply
  call: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  fn: totalSupply()(uint256)
  is: 6969696969000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f'
  fn: symbol()(string)
  is: EACC
  says: the token's symbol is EACC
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
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish live ECDSA permit and delegateBySig paths with direct approve/delegate alternatives, matching PQ-19; no duplicate is filed."
  claims: "a120e83e00672fa005db39c2cc24a2406db99a742f9bfb49e0088d97a3505582"
related: []
---

## What happens

The EACC token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x33c38a54e3a02b1cb7133a157d72dac4bfadd88f#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol, line 44) builds its digest and recovers the signer on line 61; the recovered address must equal the holder (line 62) before the allowance is set. approve (@openzeppelin/contracts/token/ERC20/ERC20.sol, line 132) sets the caller's own allowance. delegateBySig (@openzeppelin/contracts/governance/utils/Votes.sol, line 142) recovers the signer on line 153 and delegates that signer's votes on line 160. delegate (@openzeppelin/contracts/governance/utils/Votes.sol, line 134) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 6,969,696,969,000,000,000,000,000,000 base units.
- Ruled out: The signed path through permit is open at the block: no guard on stored state stands between it and the recovery. The signed path through delegateBySig is open at the block: no guard on stored state stands between it and the recovery.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

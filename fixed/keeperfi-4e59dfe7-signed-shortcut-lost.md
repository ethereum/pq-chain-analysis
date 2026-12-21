---
id: keeperfi-4e59dfe7-signed-shortcut-lost
format: 2
title: KFI holders whose accounts take real code lose permit and signed delegation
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
  address: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  name: KeeperFi
  code: verified
  code_url: https://etherscan.io/address/0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a#code
  copies: 1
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
  bytecode: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  file: KeeperFi.sol
  line: 900
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  file: KeeperFi.sol
  line: 903
  has: address signatory = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  file: KeeperFi.sol
  line: 892
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
- id: match
  source: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  file: KeeperFi.sol
  line: 905
  has: 'require(signatory == owner, "permit: unauthorized");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: bysig-fn
  selector: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  file: KeeperFi.sol
  line: 296
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  file: KeeperFi.sol
  line: 299
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  file: KeeperFi.sol
  line: 303
  has: _delegate(signatory, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  file: KeeperFi.sol
  line: 292
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-3
- id: supply
  call: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  fn: totalSupply()(uint256)
  is: 2000075600000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a'
  fn: symbol()(string)
  is: KFI
  says: the token's symbol is KFI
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit (KeeperFi.sol:903-905) and delegateBySig (299-303) use only ecrecover with no 1271 path, and approve (892) and delegate (292) do the same acts directly, so PQ-19 fits."
  claims: "8643db1b91094c7358f59c7a9b11f04ee0dd6c3f95756d50703293b9df92db59"
related: []
---

## What happens

The KFI token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0x4e59dfe7c5d34c498cfe18f0b6db10941d6e1a8a#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (KeeperFi.sol, line 900) builds its digest and recovers the signer on line 903; the recovered address must equal the holder (line 905) before the allowance is set. approve (KeeperFi.sol, line 892) sets the caller's own allowance. delegateBySig (KeeperFi.sol, line 296) recovers the signer on line 299 and delegates that signer's votes on line 303. delegate (KeeperFi.sol, line 292) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 2,000,075,600,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

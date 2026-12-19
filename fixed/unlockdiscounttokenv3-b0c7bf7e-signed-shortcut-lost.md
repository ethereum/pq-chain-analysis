---
id: unlockdiscounttokenv3-b0c7bf7e-signed-shortcut-lost
format: 2
title: UDT holders whose accounts take real code lose permit and signed delegation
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
  address: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  name: UnlockDiscountTokenV3
  code: verified
  code_url: https://etherscan.io/address/0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6#code
  copies: 1
  upgradeable: 'no'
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
  bytecode: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  file: contracts/ERC20Patched.sol
  line: 1008
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  file: contracts/ERC20Patched.sol
  line: 1023
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  file: contracts/ERC20Patched.sol
  line: 427
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-3
- id: match
  source: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  file: contracts/ERC20Patched.sol
  line: 1024
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: bysig-fn
  selector: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-body
  source: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  file: contracts/ERC20Patched.sol
  line: 1495
  has: delegateBySig
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  file: contracts/ERC20Patched.sol
  line: 1504
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  file: contracts/ERC20Patched.sol
  line: 1511
  has: return _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  file: contracts/ERC20Patched.sol
  line: 1488
  has: delegate
  says: delegate is a direct call of the holder
  for:
  - action
  - evidence-3
- id: supply
  call: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  fn: totalSupply()(uint256)
  is: 33333333333333
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6'
  fn: symbol()(string)
  is: UDT
  says: the token's symbol is UDT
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: permit and delegateBySig recover with ECDSA only (ERC20Patched.sol:1023-1024, 1504-1511); direct approve (427) and delegate (1488) cover the same acts; no 1271 selector is in the code"
  claims: "836cb2ff760fb566135c56c0e7255ecc0cb64a975c9cdd00ab5d2b9dc0f952a9"
related: []
---

## What happens

The UDT token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0xb0c7bf7e8cc54670b462c5f668d56c897c1604d6#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

permit (contracts/ERC20Patched.sol, line 1008) builds its digest and recovers the signer on line 1023; the recovered address must equal the holder (line 1024) before the allowance is set. approve (contracts/ERC20Patched.sol, line 427) sets the caller's own allowance. delegateBySig (contracts/ERC20Patched.sol, line 1495) recovers the signer on line 1504 and delegates that signer's votes on line 1511. delegate (contracts/ERC20Patched.sol, line 1488) delegates the caller's own votes. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit and delegateBySig has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and delegateBySig and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 33,333,333,333,333 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.

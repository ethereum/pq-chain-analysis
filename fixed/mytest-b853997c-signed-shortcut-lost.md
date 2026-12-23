---
id: mytest-b853997c-signed-shortcut-lost
format: 2
title: TEST holders whose accounts take real code lose permit and signed delegation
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
  address: '0xb853997c72243eba81412b953d47f07809355ac0'
  name: MyTest
  code: verified
  code_url: https://etherscan.io/address/0xb853997c72243eba81412b953d47f07809355ac0#code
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
  bytecode: '0xb853997c72243eba81412b953d47f07809355ac0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0xb853997c72243eba81412b953d47f07809355ac0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-fn
  selector: '0xb853997c72243eba81412b953d47f07809355ac0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb853997c72243eba81412b953d47f07809355ac0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-fn
  selector: '0xb853997c72243eba81412b953d47f07809355ac0'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xb853997c72243eba81412b953d47f07809355ac0'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-3
  - justification
  - what
- id: permit-body
  source: '0xb853997c72243eba81412b953d47f07809355ac0'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0xb853997c72243eba81412b953d47f07809355ac0'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb853997c72243eba81412b953d47f07809355ac0'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xb853997c72243eba81412b953d47f07809355ac0'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - justification
- id: bysig-body
  source: '0xb853997c72243eba81412b953d47f07809355ac0'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 167
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0xb853997c72243eba81412b953d47f07809355ac0'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-acts
  source: '0xb853997c72243eba81412b953d47f07809355ac0'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  line: 183
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0xb853997c72243eba81412b953d47f07809355ac0'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 160
  - 161
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-3
  - justification
- id: zero-revert
  source: '0xb853997c72243eba81412b953d47f07809355ac0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is turned into an invalid-signature error
  for:
  - what
- id: supply
  call: '0xb853997c72243eba81412b953d47f07809355ac0'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0xb853997c72243eba81412b953d47f07809355ac0'
  fn: symbol()(string)
  is: TEST
  says: the token's symbol is TEST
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
- who: r-b853997c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MyTest (TEST) at 0xb853997c is a verified OpenZeppelin ERC20 with Burnable, Permit and Votes.
    It is not a proxy and cannot be upgraded. permit and delegateBySig recover the signer with ECDSA.recover. permit
    requires the recovered address to equal the holder. delegateBySig delegates the votes of the recovered signer.
    A zero recovery reverts with InvalidSignature. The code has no ERC-1271 path; neither selector is in the bytecode.
    Direct approve and delegate calls need no signature and stay open. Both signed paths are live at block 26438999:
    no stored guard stands before the recovery, and totalSupply is 1e27 base units. Rating: INFORMATIONAL migration
    notice, PQ-19 signed-shortcut-lost. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm live ECDSA-only permit and delegateBySig paths beside direct approve and delegate, fitting PQ-19; no duplicate is filed."
  claims: "5064ff85e9765cc33f05980cda2fae5d901478b143c17117b8f6455ccb7aaea7"
related: []
---

## What happens

The TEST token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb853997c72243eba81412b953d47f07809355ac0#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xb853997c72243eba81412b953d47f07809355ac0#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve and delegate](https://etherscan.io/address/0xb853997c72243eba81412b953d47f07809355ac0#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

MyTest is OpenZeppelin ERC20, ERC20Burnable, ERC20Permit and ERC20Votes with no added signed function. permit (ERC20Permit.sol, line 49) checks the deadline, builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 64, requires it to equal the holder on line 65 and sets the allowance on line 67. approve (ERC20.sol, lines 136-138) sets the caller's own allowance. delegateBySig (ERC20Votes.sol, line 167) recovers the signer on line 176 and delegates that signer's votes on line 183. delegate (ERC20Votes.sol, lines 160-161) delegates the caller's own votes. Under EIP-8151 the recovery returns no address for an account with real code; ECDSA.tryRecover turns a zero recovery into InvalidSignature (ECDSA.sol, lines 139-141) and recover reverts, so both signed calls revert for such a holder. Neither isValidSignature selector is in the code. No guard on stored state stands between either entry and the recovery: the only check before it is the caller-supplied deadline or expiry.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the runtime code, and permit and delegateBySig have no such branch.
- Ruled out: another signed function: the token contract (MyTest.sol) adds only decimals and the required overrides; the only recoveries are in permit and delegateBySig.
- Ruled out: a closed or unused path: totalSupply() at this address is 1,000,000,000 tokens of 18 decimals, and permit and delegateBySig have no pause or stored guard.
- Ruled out: a break with nobody migrating: the recovery is Solidity's ecrecover, which forwards all gas, and the signature is checked in the same call that acts on it.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

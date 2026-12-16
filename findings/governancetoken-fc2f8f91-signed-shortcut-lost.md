---
id: governancetoken-fc2f8f91-signed-shortcut-lost
format: 2
title: RDO holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; the direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  name: GovernanceToken
  code: verified
  code_url: https://etherscan.io/address/0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115#code
  copies: 3
  family: 92b49ad1c0a195790c88a14438614775
  upgradeable: 'no'
  admin: '0x2c57a902a88348e86c4835493d9bcd695d77ec97'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; approve and delegate
  keep working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - evidence-1
- id: permit-body
  source: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: permit-recover
  source: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer
  for:
  - evidence-1
  - justification
  - what
- id: delegatebysig-body
  source: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 143
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - what
- id: dbs-recover
  source: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 154
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 127
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a direct call
  for:
  - action
- id: approve-owner
  source: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 128
  has: address owner = _msgSender();
  says: approve sets the caller's allowance
  for:
  - evidence-2
  - justification
  - what
- id: delegate-body
  source: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 135
  has: function delegate(address delegatee) public virtual {
  says: delegate is a direct call
  for:
  - action
- id: delegate-owner
  source: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 136
  has: address account = _msgSender();
  says: delegate acts for the caller
  for:
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - notes
- id: symbol
  call: '0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115'
  fn: symbol()(string)
  is: RDO
  says: the token's symbol is RDO
  for:
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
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
- who: r-fc2f8f91, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GovernanceToken Reddio RDO, used at its own address: permit (ERC20Permit.sol 44) recovers the
    signer with ECDSA.recover (61), and delegateBySig (Votes.sol 143) recovers it with ECDSA.recover (154); approve
    (ERC20.sol 127) sets the allowance of _msgSender() (128) and delegate (Votes.sol 135) delegates for _msgSender()
    (136), so a holder whose account takes real code loses only the signed ways. No ERC-1271 selector in the runtime
    code. symbol() is RDO and totalSupply is 1e28 at block 26438999; not a proxy. INFORMATIONAL PQ-19 notice, not
    LOW. Draft written by the reader from the verified source; the refuter agreed with no objection, and the card
    check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol 44) recovers with ECDSA.recover at 61, delegateBySig (Votes.sol 143) at 154; approve (ERC20.sol 127) and delegate (Votes.sol 135) act for _msgSender(); no ERC-1271 selector; symbol RDO"
  claims: "fd32b12b73f07abe4f4d490e24c266aa8924f11017b1c0fd6ac40103dc73c792"
related: []
---

## What happens

The RDO governance token lets a holder approve a spender by permit and set a delegate by delegateBySig, both ECDSA-signed, or by direct calls. A holder whose account takes real code loses permit and delegateBySig; approve and delegate still work, and an EIP-7702 delegation keeps the signed ways.

## Evidence

- [permit](https://etherscan.io/address/0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115#code) and delegateBySig recover the signer with ECDSA; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xfc2f8f91b26f1f2c67fff2f8d67713b24e143115#code) and delegate act for the caller without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, line 44) recovers the signer with ECDSA.recover on line 61 before the allowance is set. delegateBySig (Votes.sol, line 143) recovers the signer with ECDSA.recover on line 154 and delegates for the signer. approve (ERC20.sol, line 127) sets the allowance of _msgSender() (128), and delegate (Votes.sol, line 135) delegates for _msgSender() (136). Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the code.
- Ruled out: a proxy or unused implementation: not a proxy, and totalSupply is 1e28 at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

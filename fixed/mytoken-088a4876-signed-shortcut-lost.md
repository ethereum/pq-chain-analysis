---
id: mytoken-088a4876-signed-shortcut-lost
format: 2
title: MyToken holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval; it can still approve by calling the token itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x088a4876d76e22905f7d9816d18f2ece533d4c1b'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0x088a4876d76e22905f7d9816d18f2ece533d4c1b#code
  copies: 2
  family: 74bb453b4e0e388cd6912321e30fe2e6
  upgradeable: 'no'
  admin: '0x4d6fa402a8d652e5433aa4d7cdb039547e6ae0df'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x088a4876d76e22905f7d9816d18f2ece533d4c1b'
  file: MyToken.sol
  line: 3852
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x088a4876d76e22905f7d9816d18f2ece533d4c1b'
  file: MyToken.sol
  lines:
  - 3853
  - 3857
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner named in the call, then sets the allowance
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0x088a4876d76e22905f7d9816d18f2ece533d4c1b'
  file: MyToken.sol
  lines:
  - 433
  - 436
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x088a4876d76e22905f7d9816d18f2ece533d4c1b'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: paused
  call: '0x088a4876d76e22905f7d9816d18f2ece533d4c1b'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: mint-role
  source: '0x088a4876d76e22905f7d9816d18f2ece533d4c1b'
  file: MyToken.sol
  line: 6169
  has: _setRoleAdmin(FUND_MANAGER_ROLE, DEFAULT_ADMIN_ROLE);
  says: the default admin grants and revokes the fund manager role
  for:
  - what
- id: mint
  source: '0x088a4876d76e22905f7d9816d18f2ece533d4c1b'
  file: MyToken.sol
  lines:
  - 6270
  - 6284
  has: _mint(request.account, request.amount);
  says: approveRequest, open to fund managers, mints a pending mint request
  for:
  - what
- id: admin
  call: '0x088a4876d76e22905f7d9816d18f2ece533d4c1b'
  fn: owner()(address)
  args: []
  is: '0x4d6fa402a8d652e5433aa4d7cdb039547e6ae0df'
  says: the default admin at the block
  for:
  - what
- id: admin-eoa
  code: '0x4d6fa402a8d652e5433aa4d7cdb039547e6ae0df'
  is: empty
  says: the default admin is an account without code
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
- who: r-088a4876, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MyToken: permit accepts only an ECDSA signature recovering to the named owner, beside a direct approve
    that no role or pause blocks: PQ-19, INFORMATIONAL. Zero supply at the block, but its admin, an account without
    code, can grant the fund manager role that mints, so dormant rather than closed. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only and requires signer == owner (MyToken.sol:3852-3857) while approve (433-436) sets the same allowance directly; supply 0, not paused, admin live EOA read at the block"
  claims: "fc83005e5de5ce157ee888a6f4dc30efadb664ba2383c2f3294665e02efd0e04"
related: []
---

## What happens

MyToken lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block no tokens exist and the token is not paused; the admin can let a fund manager mint.

## Evidence

- [permit](https://etherscan.io/address/0x088a4876d76e22905f7d9816d18f2ece533d4c1b#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [totalSupply](https://etherscan.io/address/0x088a4876d76e22905f7d9816d18f2ece533d4c1b#readContract) is 0 at block 26,438,999: nobody holds the token yet.

## Reviewer notes

### Mechanism

permit (ERC20Permit, lines 3835-3858) builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 3852, which calls ecrecover at line 1059) and reverts with ERC2612InvalidSigner unless the recovered address equals the owner argument; then it sets the allowance. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (lines 433-436) sets the same allowance for msg.sender with no signature, so the act stays open by a direct call. State at block 26,438,999: totalSupply 0, not paused, owner()/defaultAdmin is an account without code. Supply can appear: mintRequest is open to anyone and approveRequest (onlyRole FUND_MANAGER_ROLE, lines 6270-6284) mints; the FUND_MANAGER_ROLE admin is DEFAULT_ADMIN_ROLE (line 6169), which the owner holds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 3835-3858), but approve gives the same allowance by a direct call.
- Ruled out: a path closed for good: supply is 0 at the block, yet the admin is a live account without code and the fund manager role it administers mints through approveRequest.
- Ruled out: other recoveries: the only signature check in MyToken is permit; the IdentityRegistry it calls is another contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

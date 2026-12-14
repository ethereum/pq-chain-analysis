---
id: kfgtoken-f8c3612c-signed-shortcut-lost
format: 2
title: 'KFG token: permit would stop for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; it still approves directly unless it or the
  spender is blacklisted.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  name: KFGToken
  code: verified
  code_url: https://etherscan.io/address/0xf8c3612c32d27a159209a4bbd62e3386d866339b#code
  copies: 2
  family: fc5ca1f755943486d1dfad249914bb06
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell KFG holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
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
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a zero result of ecrecover is reported as an invalid signature
  for:
  - justification
  - what
- id: throw
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 151
  - 154
  has: _throwError(error);
  says: recover reverts on an invalid signature
  for:
  - justification
  - what
- id: approve
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 140
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: kfg-approve
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  file: contracts/KFGToken.sol
  lines:
  - 135
  - 137
  has: return super.approve(spender, amount);
  says: KFGToken's approve passes to the ERC-20 approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: kfg-permit
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  file: contracts/KFGToken.sol
  lines:
  - 143
  - 145
  has: super.permit(owner, spender, value, deadline, v, r, s);
  says: KFGToken's permit passes to the ERC20Permit permit while not paused
  for:
  - notes
- id: sender
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  file: '@openzeppelin/contracts/utils/Context.sol'
  line: 18
  has: return msg.sender;
  says: 'the caller is msg.sender: a direct call acts for its sender'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  file: contracts/KFGToken.sol
  line: 175
  has: function mint(address to, uint256 amount) external onlyAdminOrCompliance { _mint(to, amount); }
  says: the admin or compliance role can mint
  for:
  - what
- id: pause-fns
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  file: contracts/KFGToken.sol
  lines:
  - 255
  - 261
  has: function unpause() external onlyAdminOrCompliance {
  says: the admin or compliance role can pause and unpause
  for:
  - notes
- id: paused
  call: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: supply
  call: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  fn: totalSupply()(uint256)
  is: '98000000000000000000000000'
  says: 98,000,000 KFG exist
  for:
  - evidence-2
  - what
  - whose
- id: admin-bal
  call: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x98f8207d873c91cfb68b9619d8c80eb971c1268b'
  is: '98000000000000000000000000'
  says: the admin holds all 98,000,000 KFG
  for:
  - evidence-2
  - what
  - whose
- id: admin-role
  call: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x98f8207d873c91cfb68b9619d8c80eb971c1268b'
  is: 'true'
  says: 0x98f8...268b holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
  - what
  - whose
- id: compliance-role
  call: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x442a94f1a1fac79af32856af2a64f63648cfa2ef3b98610a5bb7cbec4cee6985'
  - '0x98f8207d873c91cfb68b9619d8c80eb971c1268b'
  is: 'true'
  says: 0x98f8...268b holds COMPLIANCE_ROLE
  for:
  - evidence-2
  - what
- id: admin-code
  code: '0x98f8207d873c91cfb68b9619d8c80eb971c1268b'
  is: empty
  says: the admin is an account without code
  for:
  - evidence-2
  - what
- id: admin-nonce
  nonce: '0x98f8207d873c91cfb68b9619d8c80eb971c1268b'
  is: 28
  says: the admin has sent 28 transactions
  for:
  - notes
- id: approve-gates
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  file: contracts/KFGToken.sol
  line: 135
  has: whenNotPaused notBlacklisted(_msgSender()) notBlacklisted(spender)
  says: approve requires the token unpaused and neither the caller nor the spender blacklisted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: blacklist-mod
  source: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  file: contracts/KFGToken.sol
  line: 69
  has: 'require(!permanentlyBlacklisted[account], "KFG: blacklisted");'
  says: notBlacklisted reverts for an account in permanentlyBlacklisted
  for:
  - evidence-1
  - justification
  - what
- id: admin-blacklist
  call: '0xf8c3612c32d27a159209a4bbd62e3386d866339b'
  fn: permanentlyBlacklisted(address)(bool)
  args:
  - '0x98f8207d873c91cfb68b9619d8c80eb971c1268b'
  is: 'false'
  says: the admin is not blacklisted
  for:
  - evidence-2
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
- who: r-f8c3612c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KFGToken 0xf8c3612c: OZ ERC20Permit permit recovers the signer with ECDSA.recover and requires
    it to equal the named owner, with no ERC-1271 branch. Under EIP-8151 a zero recovery makes recover revert, so
    an owner with real code loses permit but keeps approve (msg.sender). The token is not paused at block 26438999.
    The 98,000,000 KFG supply is all held by 0x98f8...268b, which has no code, nonce 28, and holds DEFAULT_ADMIN_ROLE
    and COMPLIANCE_ROLE; it deployed the token at block 23071954. Either role can mint and pause. Live. INFORMATIONAL
    PQ-19 migration notice, whose=operator. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish live ECDSA-only permit, surviving direct approve with blacklist guards, and the stated supply and admin facts; no duplicate exists."
  claims: "8de1cac5e8da62eb64d019a94bd391962357629f0f4ec0b13a6af1ef558b974e"
related: []
---

## What happens

KFG: an ERC-20 of 98 million tokens, all held by a non-blacklisted admin account without code that can mint more. Permit takes only the holder's ECDSA signature: a holder whose account takes real code loses it and keeps approve unless it or the spender is blacklisted. EIP-7702 delegation keeps it.

## Evidence

- [permit](https://etherscan.io/address/0xf8c3612c32d27a159209a4bbd62e3386d866339b#code) accepts a signature only when ECDSA recovers the named owner; approve sets the caller's allowance with no signature when neither the caller nor the spender is blacklisted.
- [The admin](https://etherscan.io/address/0x98f8207d873c91cfb68b9619d8c80eb971c1268b) holds all 98,000,000 KFG, the default admin role and the compliance role, and is not blacklisted.

## Reviewer notes

### Mechanism

KFGToken.permit (lines 143-145) is open while the token is not paused and calls OpenZeppelin's ERC20Permit.permit (lines 49-68): it checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 64) and requires it to equal the owner named in the call (line 65), then sets the allowance. ECDSA.tryRecover calls the built-in ecrecover with all gas (line 139) and reports an invalid signature when it returns zero (lines 140-141); recover then reverts (lines 151-154). Under EIP-8151 ecrecover returns zero for an owner with real code, so permit reverts with ECDSA: invalid signature. There is no ERC-1271 branch. approve (KFGToken lines 135-137, ERC20 lines 136-140) sets the allowance of _msgSender(), which Context returns as msg.sender (line 18), while the token is not paused and neither the caller nor the spender is in permanentlyBlacklisted (line 135, modifier line 69). State at the block: paused() is false; totalSupply is 98,000,000 KFG, all held by 0x98f8207d873c91cfb68b9619d8c80eb971c1268b, an account without code that is not blacklisted and holds DEFAULT_ADMIN_ROLE and COMPLIANCE_ROLE; either role may mint (line 175) and pause or unpause (lines 255-261).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (ERC20Permit lines 49-68).
- Ruled out: a rated issue: the recovery forwards all gas, and a permit is spent when submitted, so no other party holds a signature the token checks later.
- Ruled out: a relayed path: the token has no trusted forwarder; _msgSender is msg.sender (Context line 18).
- Ruled out: a closed path: paused() is false at the block, and the admin holding both roles is an account without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

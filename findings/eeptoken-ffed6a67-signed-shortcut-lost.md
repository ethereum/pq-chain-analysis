---
id: eeptoken-ffed6a67-signed-shortcut-lost
format: 2
title: EEP permit and delegateBySig stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed ways stop, for holders who move to real code; approve and delegate still work and
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  name: EEPToken
  code: verified
  code_url: https://etherscan.io/address/0xffed6a67c0164e7196f115e6256c131ccdad31a9#code
  copies: 3
  family: c63cc9ba1b7cfa468a92d30d8d1794e0
  admin: '0x3dd694599c06ce701191750b72d6f9a762b826ff'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve and delegate by direct call, not by signature, from any holder account that moves to real code,
  the owner's included.
evidence_level: source
checks:
- id: permit-recover
  source: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deleg-recover
  source: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 155
  - 162
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 190
  - 193
  has: if (signer == address(0)) {
  says: a zero recovery becomes InvalidSignature
  for:
  - justification
  - what
- id: throw
  source: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 273
  - 277
  has: revert ECDSAInvalidSignature();
  says: InvalidSignature reverts
  for:
  - what
- id: approve
  source: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-no-hook
  source: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 273
  - 284
  has: _allowances[owner][spender] = value;
  says: _approve writes the allowance without the transfer hook that checks trading
  for:
  - justification
- id: delegate
  source: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 136
  - 139
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: symbol
  call: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  fn: symbol()(string)
  is: EEP
  says: the token's symbol is EEP
  for:
  - what
- id: supply
  call: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 tokens exist
  for:
  - what
  - whose
- id: owner
  call: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  fn: owner()(address)
  is: '0x3dd694599c06ce701191750b72d6f9a762b826ff'
  says: the owner is 0x3dd6...26ff
  for:
  - what
  - whose
- id: owner-balance
  call: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3dd694599c06ce701191750b72d6f9a762b826ff'
  is: '1000000000000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x3dd694599c06ce701191750b72d6f9a762b826ff'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: trading
  call: '0xffed6a67c0164e7196f115e6256c131ccdad31a9'
  fn: tradingEnabled()(bool)
  is: 'false'
  says: trading is not enabled at the block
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
- who: r-ffed6a67, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EEPToken (EEP) at 0xffed6a67: permit (OZ 5.5 ERC20Permit) and delegateBySig (Votes) recover the
    signer with ECDSA.recover, which reverts on a zero recovery, and have no ERC-1271 path; approve and delegate
    do the same acts by direct call, and _approve skips the trading hook so permit is open. At block 26,438,999
    tradingEnabled is false, totalSupply is 1e27 and owner 0x3dd6...26ff (no code) holds all of it; the owner can
    open trading with enableTrading. Rated INFORMATIONAL, signed-shortcut-lost (PQ-19), whose=operator, impact liveness.
    The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks confirm live ECDSA permit/delegateBySig paths with surviving direct approve/delegate calls, fitting PQ-19; no duplicate is filed."
  claims: "1e63f26816271acf5274d6b64a4a48af9f723ad86c781c60f82837c1c5546d7d"
related: []
---

## What happens

The EEP token lets holders approve by an ECDSA-signed permit or by approve, and delegate by delegateBySig or by delegate. A holder whose account takes real code loses both signed ways; an EIP-7702 delegation keeps working. Trading is not open; the owner, a plain account, holds the whole supply.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0xffed6a67c0164e7196f115e6256c131ccdad31a9#code) recover the signer with ECDSA; approve and delegate act for the caller with no signature.

## Reviewer notes

### Mechanism

permit (OpenZeppelin 5.5 ERC20Permit, lines 42-65) checks the deadline, builds the EIP-712 digest, calls ECDSA.recover and requires the result to equal owner before _approve. delegateBySig (Votes, lines 144-163) recovers the signer with ECDSA.recover, spends its nonce and delegates the signer's votes. Under EIP-8151 ecrecover returns zero for an account with real code; tryRecover maps a zero recovery to InvalidSignature (ECDSA lines 190-193) and recover reverts with ECDSAInvalidSignature (lines 202-206, 277). Neither path asks the account through ERC-1271. approve (ERC20 lines 120-124) and delegate (Votes lines 136-139) do the same acts for msg.sender with no signature. _approve writes the allowance without running _update, so the trading gate in EEPToken._update does not block approvals: permit is open at the block. tradingEnabled is false and the owner holds totalSupply; the owner can open trading with enableTrading.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig have none, and the code holds no isValidSignature selector.
- Ruled out: a rated issue: ECDSA.recover calls ecrecover with all remaining gas, and a permit or delegation is spent when submitted, so nothing breaks with nobody migrating.
- Ruled out: a closed path: permit and delegateBySig have no pause or trading guard, and _approve does not run the transfer hook.
- Ruled out: an unused implementation: the token is not a proxy and minted its supply in its constructor; the owner holds that supply at this address.
- Ruled out: users' money: the owner's balance equals totalSupply at the block, so no other account holds the token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

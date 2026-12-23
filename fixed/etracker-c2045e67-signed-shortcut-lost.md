---
id: etracker-c2045e67-signed-shortcut-lost
format: 2
title: oTFY holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc2045e678422e061bfe12c6e36e3de6da7b03d37'
  name: ETracker
  code: verified
  code_url: https://etherscan.io/address/0xba3bac0e1fa55c8c2577d0686ce57fe376508c34#code
  proxy_of: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0xc2045e678422e061bfe12c6e36e3de6da7b03d37'
  fn: symbol()(string)
  is: oTFY
  says: the token's symbol at this proxy is oTFY
  for:
  - what
- id: supply
  call: '0xc2045e678422e061bfe12c6e36e3de6da7b03d37'
  fn: totalSupply()(uint256)
  is: '3173027058112000000000001'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: paused
  call: '0xc2045e678422e061bfe12c6e36e3de6da7b03d37'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: pauser
  call: '0xc2045e678422e061bfe12c6e36e3de6da7b03d37'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0xeee5080cbfe6807c1c212591d79241bb796facfe'
  is: 'true'
  says: 0xeee5080c holds PAUSER_ROLE, which may call pause()
  for:
  - what
- id: self-balance
  call: '0xc2045e678422e061bfe12c6e36e3de6da7b03d37'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc2045e678422e061bfe12c6e36e3de6da7b03d37'
  is: '1000000000000000001'
  says: the proxy holds 1.000000000000000001 of its own token
  for:
  - notes
- id: top-holder
  call: '0xc2045e678422e061bfe12c6e36e3de6da7b03d37'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7fbf07271beb4e88a162ee76793720ac2204847d'
  is: '2923025058112000000000000'
  says: one account holds 2,923,025.058112 oTFY, most of the supply
  for:
  - notes
- id: no-1271
  bytecode: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: permit-body
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: deadline
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 56
  has: if (block.timestamp > deadline) {
  says: permit's only time guard is the signer's own deadline
  for:
  - what
- id: recover
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-internal
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 297
  - 309
  has: $._allowances[owner][spender] = value;
  says: _approve writes the allowance directly, with no pause guard and no call to _update
  for:
  - what
- id: pause-update
  source: '0xba3bac0e1fa55c8c2577d0686ce57fe376508c34'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PausableUpgradeable.sol'
  line: 36
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: the pause applies to _update, that is to transfers, mints and burns
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c2045e67, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: oTFY (Obligate Trade Finance Yield) proxy running ETracker: permit checks only an ECDSA signature
    against the holder, with no ERC-1271 path; not paused, and pausing blocks transfers, not approvals; approve
    still works directly. Candidate INFORMATIONAL PQ-19, live. whose is open: about 92% of supply sits at 0x7fbf…847d,
    an account with no role. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (ERC20PermitUpgradeable.sol:64-65), approve stays open (ERC20Upgradeable.sol:143); path live: paused() false, pause only on _update"
  claims: "123eb6c42f0816713f2166a083fd4d3393b99f86e92cc27707d1db3d5dbf7450"
related: []
---

## What happens

The oTFY token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. Permit is live: the pauser's pause stops transfers, not approvals, and it is off. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xba3bac0e1fa55c8c2577d0686ce57fe376508c34#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xba3bac0e1fa55c8c2577d0686ce57fe376508c34#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy delegates to ETracker (OpenZeppelin ERC20Permit, AccessControl, Pausable, UUPS). permit (ERC20PermitUpgradeable.sol line 47) checks the deadline (line 56), recovers the signer with ECDSA (line 64), requires it to equal the owner (line 65) and calls _approve (line 69). approve (ERC20Upgradeable.sol line 143) sets the caller's own allowance. _approve (line 297) writes the allowance without _update, so the pause, which ERC20PausableUpgradeable puts on _update (line 36), stops transfers and transferFrom but never approvals. paused() is false at the block; pause() is held by PAUSER_ROLE, granted to 0xeee5080c at deployment. No isValidSignature selector is in the implementation's code, so a holder whose account has real code has no signed way to approve; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the implementation's code.
- Ruled out: another signed function: ETracker's own source adds no recovery; permit is the only one, through OpenZeppelin's ECDSA.
- Ruled out: an unused address: totalSupply() here is 3,173,027.058112000000000001 oTFY, and Transfer logs show holders up to the block.
- Ruled out: an effect with nobody migrating: permit forwards all gas to ecrecover through ECDSA.recover; no fixed gas amount.
- Ruled out: the proxy's own balance of 1.000000000000000001 oTFY (its only token received, per Etherscan's token lists) is not moved by permit and is not part of this notice.
- Ruled out: the sibling proxy 0xc6dec62c runs the same implementation with its own state and has its own card.

### Questions

- Whose money is it: 92% of the supply (2,923,025.058112 oTFY) sits at 0x7fbf07271beb4e88a162ee76793720ac2204847d, an account that holds no role here; whether it is Obligate's own treasury (operator or mixed) or an investor (users) needs the team or a public record.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

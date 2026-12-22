---
id: resolvstakingv2-fe4bce4b-signed-shortcut-lost
format: 2
title: Staked RESOLV holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses the signed path; approve and delegate still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe4bce4b3949c35fb17691d8b03c3cadbe2e5e23'
  name: ResolvStakingV2
  label: 'Resolv: stRESOLV Token'
  code: verified
  code_url: https://etherscan.io/address/0xd1062547981471b821755c13cafa0f13d099705a#code
  proxy_of: '0xd1062547981471b821755c13cafa0f13d099705a'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1400e080850c611920f12d19804e4d2427f85b4d'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell stRESOLV holders that permit and delegateBySig stop working once their account takes real code; approve
  and delegate still do.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xd1062547981471b821755c13cafa0f13d099705a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 68
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) {
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xd1062547981471b821755c13cafa0f13d099705a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 155
  - 157
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegatebysig
  source: '0xd1062547981471b821755c13cafa0f13d099705a'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 173
  - 183
  has: address signer = ECDSA.recover(
  says: delegateBySig checks the expiry, recovers the signer with ECDSA, checks its nonce and delegates its votes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xd1062547981471b821755c13cafa0f13d099705a'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 160
  has: address account = _msgSender(); _delegate(account, delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-gate
  source: '0xd1062547981471b821755c13cafa0f13d099705a'
  file: contracts/staking/ResolvStakingV2.sol
  lines:
  - 344
  - 346
  has: require(transferEnabled, ResolvStakingErrors.NonTransferable()); return super.transferFrom(_from, _to, _value);
  says: transferFrom, which spends an allowance, requires transferEnabled
  for:
  - evidence-3
  - what
- id: transfer-on
  call: '0xfe4bce4b3949c35fb17691d8b03c3cadbe2e5e23'
  fn: transferEnabled()(bool)
  is: true
  says: transfers are enabled at the block
  for:
  - evidence-3
  - what
- id: transfer-setter
  source: '0xd1062547981471b821755c13cafa0f13d099705a'
  file: contracts/staking/ResolvStakingV2.sol
  lines:
  - 257
  - 259
  has: function setTransferEnabled(bool _enabled) external onlyRole(DEFAULT_ADMIN_ROLE) { transferEnabled = _enabled;
  says: the default admin role switches transferEnabled
  for:
  - evidence-3
- id: admin
  call: '0xfe4bce4b3949c35fb17691d8b03c3cadbe2e5e23'
  fn: defaultAdmin()(address)
  is: '0xd6889f307be1b83bb355d5da7d4478fb0d2af547'
  says: the default admin at the block
  for:
  - evidence-3
- id: admin-safe
  call: '0xd6889f307be1b83bb355d5da7d4478fb0d2af547'
  fn: getThreshold()(uint256)
  is: 4
  says: the default admin is a Safe that needs 4 signatures
  for:
  - evidence-3
- id: deposit
  source: '0xd1062547981471b821755c13cafa0f13d099705a'
  file: contracts/staking/ResolvStakingV2.sol
  lines:
  - 297
  - 298
  has: stakeToken.safeTransferFrom(msg.sender, address(this), _amount); _mint(_receiver, _amount);
  says: deposit pulls the staker's RESOLV and mints stRESOLV to the receiver
  for:
  - what
  - whose
- id: held
  call: '0x259338656198ec7a76c729514d3cb45dfbf768a1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfe4bce4b3949c35fb17691d8b03c3cadbe2e5e23'
  is: '62953413912974298704738489'
  says: the proxy holds 62,953,413.9 RESOLV
  for:
  - what
  - whose
- id: supply
  call: '0xfe4bce4b3949c35fb17691d8b03c3cadbe2e5e23'
  fn: totalSupply()(uint256)
  is: '59351565148269616087104366'
  says: 59,351,565.1 stRESOLV are outstanding to stakers
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-fe4bce4b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: staked RESOLV''s permit and delegateBySig are ECDSA only; approve and delegate
    stay open. Live at the block: deadline/expiry and nonce only; spending a permit needs transferEnabled, true,
    settable only by the 4-of-6 Safe admin. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ecdsa and delegatebysig are ECDSA only, approve and delegate direct; step 6: live, transferEnabled true, settable by the Safe admin"
  claims: "da1937f5d8f43aba1a209611b2cacf1b98fc6ca7fe20ac77cef3a57e200ca654"
related: []
---

## What happens

Staked RESOLV holds stakers' RESOLV and lets a holder approve a spender or delegate votes by ECDSA signature. Transfers are enabled, so a permit can be spent today. A holder whose account takes real code loses both; approve and delegate by direct call still work, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xd1062547981471b821755c13cafa0f13d099705a#code) recovers the signer with ECDSA and reverts unless it is the owner; approve sets the same allowance for the caller.
- [delegateBySig](https://etherscan.io/address/0xd1062547981471b821755c13cafa0f13d099705a#code) delegates the recovered signer's votes; delegate does the same for the caller.
- [transferFrom](https://etherscan.io/address/0xd1062547981471b821755c13cafa0f13d099705a#code) requires transferEnabled, which is on; the default admin, a 4-of-6 Safe, can switch it.

## Reviewer notes

### Mechanism

The proxy runs ResolvStakingV2. permit (OpenZeppelin ERC20PermitUpgradeable, not overridden) checks the deadline, uses the owner's nonce, recovers the signer with ECDSA.recover and requires it to equal owner, then calls _approve. No flag or pause guards it. The allowance is spent through transferFrom, which ResolvStakingV2 overrides to require transferEnabled; transferEnabled is true at the block, and setTransferEnabled (DEFAULT_ADMIN_ROLE) can turn it off or on again. defaultAdmin is a Safe 1.3.0 with threshold 4, and no admin transfer is pending. delegateBySig (VotesUpgradeable, not overridden) checks the expiry, recovers the signer, checks its nonce and delegates its votes; nothing else guards it. ECDSA.recover has no ERC-1271 branch, so a holder whose account has real code fails both, while approve and delegate act for msg.sender. Stakers' RESOLV enters through deposit, which pulls RESOLV and mints stRESOLV to the receiver; the proxy holds 62,953,413.9 RESOLV, which the scaffold does not price.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed or dormant signed path: permit and delegateBySig have no flag, window or cap besides the deadline and the per-owner nonce; transferFrom's only extra guard, transferEnabled, reads true at the block (transfer-on), and its setter is held by the 4-of-6 default admin Safe (transfer-setter, admin, admin-safe).
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call ECDSA.recover and compare its result only (permit-ecdsa, delegatebysig).
- Ruled out: an override of permit or approve in ResolvStakingV2: it overrides only transfer, transferFrom, nonces and _update, so the OpenZeppelin permit and approve are the ones that run.
- Ruled out: depositWithPermit: its permit is the RESOLV token's own check, called in try/catch; when it fails, deposit still works after a direct approve of RESOLV, so this contract adds no lost path there beyond the token's.
- Ruled out: a rated issue under the change with nobody migrating: the recoveries go through ECDSA.recover, which forwards all gas to the precompile; no fixed gas amount.
- Ruled out: an unused address: the proxy holds 62,953,413.9 RESOLV and has a stRESOLV supply of 59,351,565.1 (held, supply); its implementation 0xd1062547 is not used on its own and was removed as its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

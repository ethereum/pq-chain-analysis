---
id: stakedtokenv3-a1116930-signed-shortcut-lost
format: 2
title: stkABPT holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals and delegations stop for holders with real code; approve and delegate stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa1116930326d21fb917d5a27f1e9943a9595fb47'
  name: StakedTokenV3
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0x1401bf602d95a0d52978961644b7bdd117cf6df6#code
  proxy_of: '0x1401bf602d95a0d52978961644b7bdd117cf6df6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd3cf979e676265e4f6379749dece4708b9a22476'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve and delegate by direct calls, not signatures, once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x1401bf602d95a0d52978961644b7bdd117cf6df6'
  file: lib/stk-no-cooldown/src/contracts/StakedTokenV2.sol
  line: 137
  has: require(owner == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: permit approves only when the owner equals the ECDSA-recovered address
  for:
  - evidence-1
  - justification
  - what
- id: delegatebysig
  source: '0x1401bf602d95a0d52978961644b7bdd117cf6df6'
  file: lib/stk-no-cooldown/src/contracts/StakedTokenV2.sol
  lines:
  - 205
  - 209
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig delegates the power of the ECDSA-recovered signatory
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x1401bf602d95a0d52978961644b7bdd117cf6df6'
  file: lib/stk-no-cooldown/src/lib/ERC20.sol
  lines:
  - 132
  - 135
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x1401bf602d95a0d52978961644b7bdd117cf6df6'
  file: lib/stk-no-cooldown/src/lib/GovernancePowerDelegationERC20.sol
  lines:
  - 42
  - 45
  has: _delegateByType(msg.sender, delegatee, DelegationType.VOTING_POWER);
  says: delegate delegates the caller's power with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xa1116930326d21fb917d5a27f1e9943a9595fb47'
  fn: name()(string)
  is: Staked Aave Balance Pool Token
  says: the token at this address names itself Staked Aave Balance Pool Token
  for:
  - project
  - what
- id: stake-mint
  source: '0x1401bf602d95a0d52978961644b7bdd117cf6df6'
  file: lib/stk-no-cooldown/src/contracts/StakedTokenV3.sol
  lines:
  - 442
  - 444
  has: STAKED_TOKEN.safeTransferFrom(from, address(this), amount);
  says: staking takes the user's ABPT into the contract and mints shares to the user
  for:
  - whose
- id: abpt-held
  call: '0x41a08648c3766f9f9d85598ff102a08f4ef84f84'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa1116930326d21fb917d5a27f1e9943a9595fb47'
  is: '2794425122614989927572057'
  says: the proxy holds about 2.79M ABPT staked by its holders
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
- who: r-a1116930, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-19): the stkABPT proxy (verified StakedTokenV3) accepts permit,
    delegateBySig and delegateByTypeBySig only on ECDSA signatures, with no ERC-1271 path; approve and delegate
    work directly. About 2.79M stkABPT held; the post-slashing flag does not touch these paths. Project slug ''aave''
    rests on the token''s name(). Refuter agreed; no corrections.'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e42640e1adc4766b5d0f63ae8b7994fd31457ca70733589bb0ad87831d907521"
related: []
---

## What happens

Staked Aave Balance Pool Token lets a holder approve a spender or delegate voting power with an ECDSA signature. A holder whose account takes real code can no longer sign these; direct approve and delegate keep working, and an EIP-7702 delegation still signs.

## Evidence

- [permit](https://etherscan.io/address/0x1401bf602d95a0d52978961644b7bdd117cf6df6#code) requires the owner to equal the ECDSA-recovered address; delegateBySig delegates for whoever recovers.
- [approve and delegate](https://etherscan.io/address/0x1401bf602d95a0d52978961644b7bdd117cf6df6#code) act for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs StakedTokenV3 (REVISION 4). permit (StakedTokenV2.sol lines 107-141) builds an EIP-712 digest and requires owner == ecrecover(digest, v, r, s), then calls _approve. delegateByTypeBySig (154-180) and delegateBySig (191-210) recover the signatory with ecrecover and delegate its voting and proposition power. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts with INVALID_SIGNATURE and the BySig functions revert. ERC20.approve (lines 132-136) and GovernancePowerDelegationERC20.delegate/delegateByType (lines 34-46) do the same acts for msg.sender. The proxy holds about 2.79M ABPT staked by users and has a supply of about 2.79M stkABPT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation source has no isValidSignature call.
- Ruled out: unused implementation: this is the proxy itself, initialized (REVISION 4) with a supply of about 2.79M stkABPT.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas forwarded, so nothing breaks with nobody migrating.
- Ruled out: a rechecked signature: permit and delegation signatures are used once, when submitted, and nobody relies on them later.
- Ruled out: the post-slashing state (inPostSlashingPeriod is true at the block) does not touch permit, approve or delegation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

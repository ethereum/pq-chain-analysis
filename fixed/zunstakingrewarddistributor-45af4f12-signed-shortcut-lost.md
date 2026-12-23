---
id: zunstakingrewarddistributor-45af4f12-signed-shortcut-lost
format: 2
title: vlZUN stakers whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A staker loses only the signed way, and only by moving its account to real code; a direct delegate
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45af4f12b46682b3958b297bacebde2ce2e795c3'
  name: ZUNStakingRewardDistributor
  project: zunami
  code: verified
  code_url: https://etherscan.io/address/0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842#code
  proxy_of: '0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 6479
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell stakers that delegateBySig stops once their account takes real code; a direct delegate call keeps working.
evidence_level: source
checks:
- id: name
  call: '0x45af4f12b46682b3958b297bacebde2ce2e795c3'
  fn: name()(string)
  is: Zunami Voting Token
  says: the token at this address is named Zunami Voting Token
  for:
  - project
  - what
- id: symbol
  call: '0x45af4f12b46682b3958b297bacebde2ce2e795c3'
  fn: symbol()(string)
  is: vlZUN
  says: the token's symbol is vlZUN
  for:
  - what
- id: supply
  call: '0x45af4f12b46682b3958b297bacebde2ce2e795c3'
  fn: totalSupply()(uint256)
  is: '16448477431733541225810349'
  says: about 16.45M voting tokens exist at this address
  for:
  - what
- id: zun-held
  call: '0x6b5204b0be36771253cc38e88012e02b752f0f36'
  fn: balanceOf(address)(uint256)
  args:
  - '0x45af4f12b46682b3958b297bacebde2ce2e795c3'
  is: '17177175854748219502046296'
  says: the proxy holds about 17.18M staked ZUN
  for:
  - whose
- id: deposit-pull
  source: '0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842'
  file: contracts/tokenomics/staking/ZUNStakingRewardDistributor.sol
  line: 138
  has: token.safeTransferFrom(msg.sender, address(this), _amount);
  says: the ZUN held is pulled from the stakers who deposit
  for:
  - whose
- id: no-transfer
  source: '0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842'
  file: contracts/tokenomics/staking/ZUNStakingRewardDistributor.sol
  line: 210
  has: revert NotTransferable();
  says: the voting token cannot be transferred
  for:
  - what
- id: bysig-fn
  selector: '0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has delegateBySig
  for:
  - what
- id: delegate-fn
  selector: '0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842'
  fn: delegate(address)
  says: the running code has a direct delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-recover
  source: '0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 176
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-acts
  source: '0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  line: 183
  has: _delegate(signer, delegatee);
  says: the votes delegated are the recovered signer's
  for:
  - evidence-1
  - what
- id: delegate-body
  source: '0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842'
  file: '@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol'
  lines:
  - 157
  - 159
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842'
  has: 1626ba7e
  absent: true
  says: the running code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842'
  has: 20c13b0b
  absent: true
  says: the running code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-45af4f12, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/what: the card omits the second lost signed shortcut, depositWithPermit (lines 112-126),
    whose Zunami Token ECDSA permit fails for code accounts; the notice should also tell stakers to approve then
    call deposit'
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The Zunami Voting Token proxy''s delegateBySig
    checks the signature only with ECDSA, with no ERC-1271 path, and delegate works directly; its own permit is
    left out because transfers always revert NotTransferable, so an allowance moves nothing. The refuter objected
    that depositWithPermit (ZUNStakingRewardDistributor.sol lines 112-126) also breaks for a staker with code; the
    reader did not add it: that signature is checked by the ZUN token''s own permit (0x6b5204b0), not by this contract,
    the same ruling as stakeWithPermit on the filed Premia card, so it belongs to the ZUN token''s own row. Project
    zunami rests on name() ''Zunami Voting Token''.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (VotesUpgradeable.sol:176-183) delegates the ECDSA-recovered signer's votes with no ERC-1271; delegate (157-159) stays open, not overridden"
  claims: "ccbc5df9c3c9a13be04dac536099d19f97cde436731fafd7fac25d430fbb1933"
related: []
---

## What happens

The Zunami Voting Token (vlZUN) records staked ZUN as non-transferable voting power, which a staker delegates with an ECDSA-signed message or a direct delegate call. A staker whose account takes real code can no longer use delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [delegate](https://etherscan.io/address/0xce3a40f3b0f6539ad1bb669eb80beaf54c28e842#code) delegates the caller's own votes without a signature.

## Reviewer notes

### Mechanism

The proxy runs ZUNStakingRewardDistributor (ERC20VotesUpgradeable with ERC20PermitUpgradeable). delegateBySig (VotesUpgradeable.sol, lines 165-184) recovers the signer with ECDSA.recover on line 176 and calls _delegate(signer, delegatee) on line 183. delegate (line 157) delegates the caller's votes directly. Neither isValidSignature selector is in the implementation's code, so under EIP-8151 a staker whose account has real code cannot delegate by signature; an EIP-7702 delegation still recovers. Staking itself needs no signature of this contract: deposit pulls ZUN from the caller (ZUNStakingRewardDistributor.sol line 138) and withdraw is called by the staker.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: permit as a second lost shortcut: ERC20PermitUpgradeable.permit (line 66) also recovers with ECDSA, but it only sets an allowance, and transfer and transferFrom always revert NotTransferable (ZUNStakingRewardDistributor.sol lines 206-219; a transfer call at the block reverts NotTransferable), so the allowance moves nothing.
- Ruled out: depositWithPermit calls permit on the staking token ZUN, not on this contract, and ignores a failed permit (lines 120-125); a staker can approve ZUN and call deposit instead. That signature check belongs to the ZUN token's own row.
- Ruled out: an ERC-1271 or code-size path for signers with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: an unused address: totalSupply at the block is about 16.45M vlZUN and the proxy holds about 17.18M ZUN; the implementation itself disables its initializers.
- Ruled out: a break under EIP-8151 with nobody migrating: the recovery goes through ECDSA.recover with all gas forwarded; no fixed gas amount is in the code read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

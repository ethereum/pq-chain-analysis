---
id: timelocknontransferablepoolunlocked-74adae86-signed-shortcut-lost
format: 2
title: Staked MC holders whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed vote delegation stops; delegating and withdrawing by direct call keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74adae862adcccf7a7dbf2f7b139ab56e6b0e79d'
  name: TimeLockNonTransferablePoolUnlocked
  project: merit-circle
  code: verified
  code_url: https://etherscan.io/address/0x1cf0494e03516ce466780d34c1f96269eb47edbc#code
  proxy_of: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  copies: 2
  family: 15d197859e0880d0084b60653b254e0c
  upgradeable: 'yes'
  admin: '0x56234f99393c2af40a3fe901dceef0b03d61a219'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to delegate votes by a direct delegate call before their accounts take real code.
evidence_level: source
checks:
- id: sig-delegate
  source: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  file: ERC20VotesUpgradeable.sol
  lines:
  - 152
  - 169
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - evidence-1
  - justification
  - what
- id: direct-delegate
  source: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  file: ERC20VotesUpgradeable.sol
  lines:
  - 145
  - 147
  has: _delegate(_msgSender(), delegatee);
  says: delegate lets the caller delegate its votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  file: contracts/TimeLockPoolUnlocked.sol
  line: 189
  has: Deposit memory userDeposit = depositsOf[_msgSender()][_depositId];
  says: withdraw reads the caller's own deposit, with no signature
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: withdraw-pay
  source: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  file: contracts/TimeLockPoolUnlocked.sol
  line: 203
  has: depositToken.safeTransfer(_receiver, userDeposit.amount);
  says: withdraw pays the deposit out to the receiver the depositor names
  for:
  - evidence-2
  - what
  - whose
- id: closed
  source: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  file: contracts/TimeLockPoolUnlocked.sol
  lines:
  - 167
  - 170
  has: revert ConcludeDepositError();
  says: 'deposit always reverts: new deposits are closed'
  for:
  - evidence-2
  - what
- id: mc-held
  call: '0x949d48eca67b17269629c7194f4b727d4ef9e5d6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x74adae862adcccf7a7dbf2f7b139ab56e6b0e79d'
  is: '564153371925627285852019'
  says: the pool holds 564,153 MC, its deposit token
  for:
  - what
  - whose
- id: name
  call: '0x74adae862adcccf7a7dbf2f7b139ab56e6b0e79d'
  fn: name()(string)
  is: Staked Merit Circle V2
  says: the token names itself Staked Merit Circle V2
  for:
  - project
- id: deposit-token
  call: '0x74adae862adcccf7a7dbf2f7b139ab56e6b0e79d'
  fn: depositToken()(address)
  is: '0x949d48eca67b17269629c7194f4b727d4ef9e5d6'
  says: the pool's deposit token is MC
  for:
  - what
- id: nontransferable
  source: '0x1cf0494e03516ce466780d34c1f96269eb47edbc'
  file: contracts/TimeLockNonTransferablePoolUnlocked.sol
  line: 46
  has: revert("NON_TRANSFERABLE");
  says: every share transfer reverts, so a permit allowance moves nothing
  for:
  - notes
- id: supply
  call: '0x74adae862adcccf7a7dbf2f7b139ab56e6b0e79d'
  fn: totalSupply()(uint256)
  is: '676608732123666066313777'
  says: holders hold 676,608.7 shares at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-74adae86, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Staked Merit Circle V2 pool delegateBySig is ECDSA only; delegate
    and withdraw stay open directly; permit moves nothing (shares are non-transferable). Live, 564,153 MC of depositors.
    Added by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig ecrecover only; delegate and withdraw direct; state stated: deposits closed, 564,153 MC held"
  claims: "a3e48457bad6da6907517486d0b7589788c8c14b0f293f74869f5c58445a3a42"
- who: "skylenet:T-01a265ec-def8-7538-8429-73d9581909d5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: renewal for family and two copies: the claims re-run ok at the block; the study's runner table lists exactly this pool and 0xebe3ca21 on the implementation's code"
  claims: "75062264f50f8ba460f40b57ce0b2b58985dcb25282092d3518263f1006dc952"
related: []
---

## What happens

This staking pool holds 564,153 MC that depositors withdraw by a direct call; new deposits are closed. Holders delegate votes by signature or by calling delegate. One whose account takes real code keeps only the direct call; an EIP-7702 delegation keeps signing.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x1cf0494e03516ce466780d34c1f96269eb47edbc#code) recovers the signer with ECDSA and moves its votes; delegate does the same for the caller.
- [withdraw](https://etherscan.io/address/0x1cf0494e03516ce466780d34c1f96269eb47edbc#code) pays a depositor's MC out on the caller's own call, with no signature; deposit reverts.

## Reviewer notes

### Mechanism

The proxy runs TimeLockNonTransferablePoolUnlocked (EIP-1967 slot). It inherits OpenZeppelin ERC20Votes and ERC20Permit. delegateBySig (ERC20VotesUpgradeable lines 152-169) recovers the signer of a delegation with ECDSA and calls _delegate(signer, delegatee); delegate (lines 145-147) does the same for msg.sender. permit (ERC20PermitUpgradeable lines 56-76) recovers the owner and sets an allowance, but transferFrom calls _transfer, which always reverts NON_TRANSFERABLE, so a permit allowance moves nothing. withdraw (TimeLockPoolUnlocked lines 179-207) burns the caller's shares and sends its deposit to a receiver it names, with no time check and no signature; deposit, extendLock and increaseLock revert ConcludeDepositError. Under EIP-8151 a holder whose account has real code cannot use delegateBySig or permit; delegate and withdraw stay open by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: permit as a lost path that matters: shares cannot be transferred (_transfer reverts NON_TRANSFERABLE, line 46), so an allowance has no use.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig and permit recover with ECDSA only.
- Ruled out: a locked exit: withdraw takes no signature and needs only the depositor's own call.
- Ruled out: an unused address: totalSupply is 676,608.7 sMCV2 and the pool holds 564,153 MC at the block; the implementation 0x1cf0494e is not used on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: states its family and two copies: 0xebe3ca21e37723e0be0f519724798fe8eeff83d1 runs the same implementation 0x1cf0494e, read in its EIP-1967 slot at block 26,438,999; its copy card is filed from this one (task #1894).

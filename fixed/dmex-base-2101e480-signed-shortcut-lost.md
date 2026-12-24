---
id: dmex-base-2101e480-signed-shortcut-lost
format: 2
title: DMEX users with real code get signed withdrawals only if their wallet vouches
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only if a user with real code does not vouch: the owner earns each fee, so its admin calls the
  wallet first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  name: DMEX_Base
  code: verified
  code_url: https://etherscan.io/address/0x2101e480e22c953b37b9d0fe6551c1354fe705e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 35238
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call a user's wallet to vouch before sending its signed withdrawal; users can also exit with withdraw.
evidence_level: source
checks:
- id: sig
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 374
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) != user) throw;
  says: a signed withdrawal throws unless the recovered signer is the user
  for:
  - evidence-1
  - justification
  - what
  - action
- id: admin
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 370
  has: ) onlyAdmin returns (bool success) {
  says: only an admin or the owner submits a signed withdrawal
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  lines:
  - 324
  - 334
  has: function withdraw(address token, uint256 amount) returns (bool success) {
  says: withdraw pays the caller its own available balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: send
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 331
  has: if (!msg.sender.send(amount)) throw;
  says: direct ETH withdrawals use send, a 2,300-gas transfer
  for:
  - notes
- id: balances
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 113
  has: balances[token][user]
  says: the contract keeps a balance per token and user
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  is: 19422099387996765038
  says: the contract holds 19.42 ETH
  for:
  - notes
- id: live
  call: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  fn: destroyed()(bool)
  is: false
  says: the contract is not marked destroyed
  for:
  - notes
- id: signed-send
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 383
  has: if (!user.send(safeSub(amount, feeWithdrawal))) throw;
  says: the signed withdrawal also pays ETH by a 2,300-gas send
  for:
  - notes
- id: destroy-started
  call: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  fn: destroyBlock()(uint256)
  is: 18499505
  says: the owner called destroyContract at block 18,499,505
  for:
  - notes
- id: gate-ptoken
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 426
  has: onlyAdmin returns (bool success)
  says: only an admin can send pTokenRedeemForUser
  for:
  - notes
- id: gate
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  lines:
  - 98
  - 101
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: an admin is the owner or an account the owner listed; anyone else is refused
  for:
  - what
  - justification
  - evidence-1
- id: signed-sender
  call: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  data: '0xdbb7dc950000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000132dc92a41a8c8000000000000000000000000009a6f377f517d7cede7331c31b0ea6354f94a43d70000000000000000000000000000000000000000000000000000017d79c998ac000000000000000000000000000000000000000000000000000000000000001cf9c5840d0f56b051bdc464b7636a422e6ce8e4a3fee7909902b4f70ecffdaff0449d3f0b0788ede09111c807aeb26b9510af8cf83761bef9bb32b7f52ff8baa500000000000000000000000000000000000000000000000000764ec77fb6c400'
  from: '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  at: 13725740
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the last signed withdrawal found, one block earlier, passes when its real sender sends it
  for:
  - notes
  - evidence-1
- id: signed-other
  call: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  data: '0xdbb7dc950000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000132dc92a41a8c8000000000000000000000000009a6f377f517d7cede7331c31b0ea6354f94a43d70000000000000000000000000000000000000000000000000000017d79c998ac000000000000000000000000000000000000000000000000000000000000001cf9c5840d0f56b051bdc464b7636a422e6ce8e4a3fee7909902b4f70ecffdaff0449d3f0b0788ede09111c807aeb26b9510af8cf83761bef9bb32b7f52ff8baa500000000000000000000000000000000000000000000000000764ec77fb6c400'
  from: '0x000000000000000000000000000000000000beef'
  at: 13725740
  reverts: true
  says: the same call reverts when another account sends it
  for:
  - justification
  - evidence-1
  - notes
- id: signed-tx
  tx: '0xc9dcff379398134f6e05a6373a1d650575b230f83558a6a9a2a5cd9fe9828ea9'
  to: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  ok: true
  says: the last signed withdrawal found on chain
  for:
  - notes
- id: admin-now
  call: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  fn: admins(address)(bool)
  args:
  - '0x5d24a9d06df0cdf876132cfc445a247e4533091a'
  is: true
  says: the account that sent it is still an admin at the block
  for:
  - what
  - notes
- id: fee-with
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 380
  has: addBalance(token, gasFeeAccount, feeWithdrawal);
  says: a signed withdrawal credits its fee to gasFeeAccount
  for:
  - notes
  - what
  - justification
  - action
- id: fee-account
  call: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  fn: gasFeeAccount()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: gasFeeAccount is the owner, not the sending admin
  for:
  - notes
  - what
  - justification
- id: unreserved
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 326
  has: if (availableBalanceOf(token, msg.sender) < amount) throw;
  says: withdraw pays only the balance that no open position reserves, and has no wait
  for:
  - what
  - evidence-2
- id: reserve-gate
  source: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  file: DMEX_Base.sol
  line: 214
  has: onlyFuturesContract returns (bool success)
  says: only the trading contract sets a reserve
  for:
  - notes
- id: trading
  call: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  fn: fistFuturesContract()(address)
  is: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  says: the one trading contract
  for:
  - notes
- id: close
  source: '0xab8513802ee8d1958f04d181926bc33e5030d478'
  file: DMEX_Trading.sol
  lines:
  - 1208
  - 1210
  has: closeFuturesPositionInternal(futuresContract, side, msg.sender, poolAddress, takerFee);
  says: a user closes its own position by a direct call, with no signature
  for:
  - notes
- id: exit-used
  tx: '0x2572fde4a1ac42b625af0277071953fc8451d87f66ff39627c502f5ffe364352'
  to: '0x2101e480e22c953b37b9d0fe6551c1354fe705e6'
  ok: true
  says: a user withdrew directly
  for:
  - evidence-2
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2101e480, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness: after migrating, the only ETH exit is withdraw''s 2,300-gas
    send (line 331) and the signed path needs the user''s signature (AGENTS.md rule).; action: should say withdraw (at
    least ETH) before migrating, or make sure the account''s code accepts a 2,300-gas transfer; ''once it has real code''
    is too late for ETH.; title/justification: ''keep direct ones'' / ''can still withdraw directly'' hold for tokens
    only, not for ETH to account code that needs more than 2 (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DMEX_Base (verified): withdrawForUser and pTokenRedeemForUser (admin only) pay a user only on a request
    whose ecrecover signer is that user, while withdraw and pTokenRedeem let the user move the same balance by a direct
    call. A user whose account takes real code loses only the signed path: a migration notice (PQ-19), re-rated from
    the old LOW to INFORMATIONAL. The refuter objected: ETH leaves by either path only as a 2,300-gas send (lines 331,
    383), so for a user whose code refuses such a send the ETH is locked (AGENTS.md: impact funds-locked); the action
    came too late for ETH; and the card left out that the owner called destroyContract at block 18,499,505. The reader
    agreed, set impact funds-locked and rewrote the title, justification and action (withdraw ETH before migrating),
    and noted under ruled out that destroyContract never sets destroyed, so the exchange stays open. When the signed
    path last ran stays an open question.'
- who: reader-26
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: withdrawForUser/pTokenRedeemForUser require ecrecover==user
    (line 374); withdraw/pTokenRedeem move the same balance by direct call with no signature (lines 324-334)'
  claims: 7d427d4e42552e3abece94a7b578a0ea7d33657c8453578b5ca1409aea06cf03
- who: skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the user sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas
    send; the admin-submitted signed withdrawal is vouched by the user''s wallet when the admin calls it first.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only a set party sends the signed call; its sender passes and another account reverts. Direct exit, wait cap and fee receiver are each backed by a check. Checks and header facts re-ran ok."
  claims: "d1f7c8f3b6682e4e4b3af6c88bb67d5860ce870a61b400599525fe3deba655b9"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: an admin sends withdrawForUser for the owner, which earns its fee (fee-with, fee-account), so it calls the user's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23); the user also sends withdraw itself, with no signature and no wait."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only an admin sends withdrawForUser, whose fee goes to gasFeeAccount, the owner (fee-with, fee-account); withdraw pays the unreserved balance with no signature and no wait"
  claims: "9f492daf56e8fb67888babe5c14fef4718f014936f11c787a9037e907829b535"
related: []
---

## What happens

An admin sends withdrawals on users' signatures, with a fee for the owner. For a user with real code it calls the user's wallet first, which vouches. Without that the call refuses it; withdraw still pays the caller at once all of its balance that no open position reserves.

## Evidence

- [withdrawForUser](https://etherscan.io/address/0x2101e480e22c953b37b9d0fe6551c1354fe705e6#code) can be sent only by an admin, and reverts unless the signature recovers to the user.
- [withdraw](https://etherscan.io/address/0x2101e480e22c953b37b9d0fe6551c1354fe705e6#code) pays the caller its unreserved balance with no wait; [a user did so](https://etherscan.io/tx/0x2572fde4a1ac42b625af0277071953fc8451d87f66ff39627c502f5ffe364352).

## Reviewer notes

### Mechanism

withdrawForUser (DMEX_Base.sol 361-388), batchWithdrawForUser (390-413) and pTokenRedeemForUser (416-441) are onlyAdmin (98-101) and require ecrecover to give the user (374, 430). With real code at a user's account the recovery is empty and the call reverts. An admin sends these calls for the owner, which earns their fee (below): a refused call costs it the fee, so it calls the user's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23.

The direct exit: withdraw (324-336) and pTokenRedeem (338-346) pay msg.sender from its available balance, with no wait and no signature. The reserve is the margin of open positions; only the trading contract 0xab851380 changes it (214-249), and a user closes a settled position there by its own call (DMEX_Trading.sol 1208-1211). ETH leaves by a 2,300-gas send (331) that the holder sends itself, so it is not a lock (#3455).

What the operator earns: the withdrawal fee goes to gasFeeAccount (380, 436), which is the owner 0x95445852. The sending admin 0x5d24a9d0 is another account and the contract pays it nothing; the owner it sends for loses the fee when the check fails.

Use: the last signed withdrawal found is of 2 December 2021 (block 13,725,741; a lead from XATU). Its sender is still an admin. Users still withdraw directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-vouch (the 2026-12-21 interim): the admin that sends the signed calls does it for the operator, which earns their fees and so loses by a refused call (the owner's sender rule, 2026-12-23).
- Ruled out: funds locked: withdraw needs no signature and has no wait.
- Ruled out: an ERC-1271 path: none in the source.
- Ruled out: upgradeability: no proxy, no upgrade function in the source.
- Ruled out: a shutdown: destroyContract, called at block 18,499,505, sets destroyBlock but never destroyed, so the exchange stays open (159-164, 348-350).
- The signed orders of the trading contract are checked there, not here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved back to findings/ under the 2026-12-21 interim, pending the owner's sender ruling (#209). Impact funds-locked to liveness: the holder sends its own exit (#3455), which has no wait (#4311). The open question on the last signed withdrawal is answered.
- 2026-12-23: back to fixed/ under the owner's sender rule (#4933, #4935): the operator earns the signed calls' fees, so it calls the user's wallet first; unfixed dropped.

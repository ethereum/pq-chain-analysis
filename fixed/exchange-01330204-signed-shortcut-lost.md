---
id: exchange-01330204-signed-shortcut-lost
format: 2
title: Exchange users with real code trade only through a wallet that vouches
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a user with real code does not vouch: the operator earns each fee, so it calls the wallet
  first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x013302040c3bc03b68fbde41d10b93ccf5f561b2#code
  copies: 4
  family: 4379653ad3f912cf53d8c0dfc9499bed
value:
  usd: 3699
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call a user's wallet to vouch before sending its signed trade or withdrawal; users can also exit with
  withdrawRequest and withdrawUser.
evidence_level: source
checks:
- id: sig-withdraw
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 557
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user);
  says: withdrawAdmin requires the user's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
  - action
- id: sig-transfer
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 610
  has: v, r, s) == from);
  says: transferTokens requires the sender's ECDSA signature
  for:
  - notes
  - justification
- id: sig-trade
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  lines:
  - 688
  - 689
  has: require(rightSigner == right.maker);
  says: trade requires both makers' ECDSA signatures
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 578
  has: withdrawals.push(Withdrawal(msg.sender, address(token), amount, now, false));
  says: withdrawRequest records a withdrawal for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: user-wd
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  lines:
  - 586
  - 593
  has: require(withdrawals[index].user == msg.sender);
  says: withdrawUser pays the caller its requested amount after the delay, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delay
  call: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  fn: delay()(uint256)
  is: '86400'
  says: the direct withdrawal delay is one day
  for:
  - evidence-2
  - what
- id: deposit
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  lines:
  - 832
  - 833
  has: balanceOf[token][msg.sender] = balanceOf[token][msg.sender].add(amount);
  says: deposits are credited to the depositor
  for:
  - what
  - whose
- id: total-eth
  call: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  fn: tokensTotal(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '2049542190000000000'
  says: the ETH credited to depositors equals the contract's ETH balance
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  is: '2049542190000000000'
  says: the contract holds 2.0495 ETH
  for:
  - whose
- id: eth-transfer
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 817
  has: user.transfer(amount);
  says: withdrawInternal sends ETH with a 2,300-gas transfer
  for:
  - notes
- id: user-wd-internal
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 592
  has: withdrawInternal(withdrawals[index].token
  says: withdrawUser pays through withdrawInternal
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: gate-trade
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 644
  has: checkRole(msg.sender, ROLE_TRADE);
  says: only an account with the trade role can send trade
  for:
  - what
  - justification
  - evidence-1
- id: gate-adminw
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 554
  has: external onlyRole(ROLE_WITHDRAW)
  says: only an account with the withdraw role can send withdrawAdmin
  for:
  - what
  - justification
  - evidence-1
- id: gate-transfer
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 606
  has: external onlyRole(ROLE_TRANSFER_TOKENS)
  says: only an account with the transfer role can send transferTokens
  for:
  - justification
  - notes
- id: gate
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  lines:
  - 170
  - 175
  has: require(has(role, addr));
  says: anyone without the role is refused
  for:
  - what
  - justification
  - evidence-1
- id: signed-sender
  call: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  data: '0x4683c5590000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001ceedb5d0615f4089ab777041da6ca8cc358d1463899a82abe0fc00c723421dfdb4a69a6abddc3983ee110bbe3762de7ea89a6ce82558333045edc62b783df4d3a0000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000001b7ece2a933578676a85b3c13b217f3863696a9b3ea1c45cbdd865cdf3817686ed7f33366876d8e7dddbd7e789f56377a68b8154471624e9717f40d04bc7fab21e00000000000000000000000000000000000000000000000000000000000001329ec6ae4f1b86961db1de5d15f36ec7872d5d7d74b64ef51c888972c908cfacf59b47c1afbc0ab8ac00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003b9aca0000000000000000000000000000000000000000000000000000000000007a7b7800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000ffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000016cb56707c4000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000132bf1e4714584cb3d4c18bc77989052436270570d2b64ef51c888972c908cfacf59b47c1afbc0ab8ac00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000055ae8260000000000000000000000000000000000000000000000000000000000007a7b7800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000ffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000016cb56f4bf300000000000000000000000000000000'
  from: '0x58f89f92838aebe9db7436968ad5ec4ced004a4b'
  at: 8395264
  is: 0x
  says: the last signed trade found, one block earlier, passes when its real sender sends it
  for:
  - notes
  - evidence-1
- id: signed-other
  call: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  data: '0x4683c5590000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001ceedb5d0615f4089ab777041da6ca8cc358d1463899a82abe0fc00c723421dfdb4a69a6abddc3983ee110bbe3762de7ea89a6ce82558333045edc62b783df4d3a0000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000001b7ece2a933578676a85b3c13b217f3863696a9b3ea1c45cbdd865cdf3817686ed7f33366876d8e7dddbd7e789f56377a68b8154471624e9717f40d04bc7fab21e00000000000000000000000000000000000000000000000000000000000001329ec6ae4f1b86961db1de5d15f36ec7872d5d7d74b64ef51c888972c908cfacf59b47c1afbc0ab8ac00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003b9aca0000000000000000000000000000000000000000000000000000000000007a7b7800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000ffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000016cb56707c4000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000132bf1e4714584cb3d4c18bc77989052436270570d2b64ef51c888972c908cfacf59b47c1afbc0ab8ac00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000055ae8260000000000000000000000000000000000000000000000000000000000007a7b7800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000ffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000016cb56f4bf300000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  at: 8395264
  reverts: true
  says: the same call reverts when another account sends it
  for:
  - justification
  - evidence-1
  - notes
- id: signed-tx
  tx: '0xebcb7a7b50d7ec5f0b7e7821e4ae51028ea4ced847d491ccf301e4b6eb8379c6'
  to: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  ok: true
  says: the last signed trade found on chain
  for:
  - notes
- id: role-now
  call: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  fn: hasRole(address,string)(bool)
  args:
  - '0x58f89f92838aebe9db7436968ad5ec4ced004a4b'
  - trade
  is: true
  says: the account that sent it still has the trade role at the block
  for:
  - what
  - notes
- id: fee-trade
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  lines:
  - 782
  - 785
  has: balanceOf[right.feeToken][feeAccount].add(rightFeePaid);
  says: a settled trade credits its fees to feeAccount
  for:
  - notes
  - what
  - justification
  - action
- id: fee-with
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 813
  has: balanceOf[token][feeAccount].add(fee);
  says: a signed withdrawal credits its fee there too
  for:
  - notes
  - what
  - justification
  - action
- id: fee-account
  call: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  fn: feeAccount()(address)
  is: '0x58f89f92838aebe9db7436968ad5ec4ced004a4b'
  says: feeAccount is the operator account that sends the trades, so the sender earns the fees
  for:
  - notes
  - what
  - justification
- id: wait
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 587
  has: require((withdrawals[index].createdAt.add(delay)) < now);
  says: withdrawUser waits for the delay since the request
  for:
  - what
  - evidence-2
- id: cap
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  lines:
  - 518
  - 520
  has: require(_delay < 2 weeks);
  says: the operator can set the delay to under two weeks, no more
  for:
  - what
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01330204, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: ETH leaves only by user.transfer (2,300 gas) and every other path needs the user''s signature
    or an admin role, so impact is funds-locked, not liveness; pattern: trades and internal transfers have no direct
    path and ETH''s direct exit is a 2,300-gas transfer; PQ-16 fits, not PQ-19; what-2, evidence-2, justification: should
    say the direct withdrawal sends ETH with 2,300 gas, which an account with code may not accept (the card was edited
    after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Exchange (verified, IDEX-style): withdrawAdmin, transferTokens and trade need the depositor''s ECDSA
    signature (no ERC-1271); tokens leave directly by withdrawRequest then withdrawUser after a one-day delay, but ETH
    only by user.transfer (2,300 gas, line 817). Re-rated from LOW to INFORMATIONAL PQ-19 with impact funds-locked (AGENTS.md:
    the only ETH exit is a 2,300-gas transfer). The refuter''s impact and wording objections are taken; its PQ-16 objection
    is not: the direct withdrawal is the same act, as on the filed IDEX v1, R1Exchange and Joyso cards (PQ-19, funds-locked).'
- who: reader-29
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Every check passes at the block. Withdrawals have a direct
    path with no signature (withdrawRequest and withdrawUser), so PQ-19 as an INFORMATIONAL migration notice fits, and
    funds-locked follows the 2,300-gas ETH exit rule.'
  claims: 5a98a41569d8bbb4f29981c9424fdb647bc89c8e3e3ca974c76ac24061332e19
- who: skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the depositor sends withdrawRequest and withdrawUser itself after the delay (no signature), so its code
    runs first and warms it for the 2,300-gas transfer; the operator''s signed withdrawal is vouched by the depositor''s
    wallet when the operator calls it first.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only a set party sends the signed call; its sender passes and another account reverts. Direct exit, wait cap and fee receiver are each backed by a check. Checks and header facts re-ran ok."
  claims: "a74e3ff4aed9ef42293996c42c35e0fd3884b809591d4dc39ad9dcbeb506b94a"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the operator account sends trade and withdrawAdmin and is the fee account that earns their fees (fee-trade, fee-with, fee-account), so it calls the user's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23); the user also sends withdrawRequest and withdrawUser itself, with no signature."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the operator account that sends trade and withdrawAdmin is feeAccount, which earns their fees (fee-trade, fee-with, fee-account); withdrawRequest and withdrawUser need no signature"
  claims: "a3e04385d5f5cef693f616ebc5ab8434b0c6dbf6d77292525dd6587988e959a9"
related: []
---

## What happens

An operator settles trades and quick withdrawals on users' signatures, and earns their fees. For a user with real code it calls the user's wallet first, which vouches. Without that both refuse it; withdrawRequest, then withdrawUser, still pay the caller after a wait under 2 weeks.

## Evidence

- [trade and withdrawAdmin](https://etherscan.io/address/0x013302040c3bc03b68fbde41d10b93ccf5f561b2#code) can be sent only by an operator account, and revert unless each user's signature recovers to that user.
- [withdrawRequest, then withdrawUser](https://etherscan.io/address/0x013302040c3bc03b68fbde41d10b93ccf5f561b2#code), pay the caller from its own balance after the delay, without a signature.

## Reviewer notes

### Mechanism

trade (Exchange.sol 643-692), withdrawAdmin (554-561) and transferTokens (606-616) can be sent only by an account with the matching role (170-175, 305-309, 644). They require ecrecover to give the user or order maker (557, 610, 688-689). With real code at a user's account the recovery is empty and the call reverts. The operator sends these calls and earns their fees (below): a refused call costs it the fee, so it calls the user's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23.

The direct exit: withdrawRequest (576-582) records a withdrawal for msg.sender and withdrawUser (586-593) pays it once delay has passed: 86,400 s at the block, under two weeks at most (setDelay, 518-520). A request's start time is never rewritten. ETH leaves by a 2,300-gas transfer (817) that the holder sends itself, so it is not a lock (#3455).

What the sender earns: trades (772-785), transfers (613) and signed withdrawals (813) credit fees to feeAccount. At the block it is 0x58f89f92, the same operator account that sent the last trades, so here the sender does earn on success.

Use: the last signed trade found is of 21 August 2019 (block 8,395,265; a lead from XATU). Its sender still has the roles, so trades can be sent again.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: no-vouch (the 2026-12-21 interim): the operator that sends the signed calls earns their fees, so it loses by a refused call (the owner's sender rule, 2026-12-23).
- Ruled out: funds locked: withdrawUser needs no signature, and its wait has a fixed upper limit.
- Ruled out: an ERC-1271 path: none in the three signed functions.
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover directly, which forwards all gas.
- Ruled out: a signature another party relied on: the signatures are checked in the trade itself, and a refused trade moves nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved back to findings/ under the 2026-12-21 interim, pending the owner's sender ruling (#209). Impact funds-locked to liveness: the holder sends its own exit (#3455), whose wait is capped (#4311).
- 2026-12-23: back to fixed/ under the owner's sender rule (#4933, #4935): the operator earns the signed calls' fees, so it calls the user's wallet first; unfixed dropped.

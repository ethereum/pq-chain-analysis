---
id: brokerv2-5a86fd48-signed-shortcut-lost
format: 2
title: Switcheo users with real code lose signed trades, but can still withdraw
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the admin is the operator and earns the fee, so it calls the wallet first.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  name: BrokerV2
  project: switcheo
  code: verified
  code_url: https://etherscan.io/address/0x5a86fd48addb990bf06a55fa68331e751bb19890#code
  copies: 1
  admin: '0x6bae56c7c534c38e08564c4b482a04ea53b7a29c'
value:
  usd: 118
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell users to cancel offers and withdraw before their accounts take real code; after that, use the slow
  calls.
evidence_level: source
checks:
- id: gate
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 1486
  - 1490
  has: require(adminAddresses[msg.sender], "1");
  says: onlyAdmin refuses every sender that is not a stored admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w-gate
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2309
  - 2324
  has: onlyAdmin
  says: withdraw can be sent only by an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w-sig
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2327
  - 2345
  has: _withdrawer,
  says: withdraw checks the signature against the withdrawer named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c-gate
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2068
  - 2075
  has: onlyAdmin
  says: cancel can be sent only by an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c-sig
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2094
  - 2101
  has: _addresses[0], // maker
  says: cancel checks the signature against the offer's maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: t-gate
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 1894
  - 1902
  has: onlyAdmin
  says: trade can be sent only by an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: t-sig
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 1910
  - 1914
  has: Utils.validateTrades(
  says: trade has every offer and fill checked for its signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: n-gate
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 1997
  - 2006
  has: onlyAdmin
  says: networkTrade can be sent only by an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: n-sig
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2014
  - 2019
  has: Utils.validateNetworkTrades(
  says: networkTrade has every offer checked for its signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: s-gate
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2467
  - 2477
  has: onlyAdmin
  says: createSwap can be sent only by an admin
  for:
  - action
  - evidence-1
  - justification
  - what
- id: s-sig
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2490
  - 2497
  has: _addresses[0], // swap.maker
  says: createSwap checks the signature against the swap's maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trade-users
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 1098
  - 1108
  has: _addresses[(dataA & ~(~uint256(0) << 8)) * 2], // user
  says: each offer and fill signature is checked against the user it names
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  line: 577
  has: require(_user == ecrecover(eip712Hash, _v, _r, _s)
  says: the recovered signer must be the user, and nothing else is asked
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-lib
  source: '0x93d4c213c6d6d9978fb1cb5052f8bae693fdb9a4'
  file: Utils.sol
  lines:
  - 466
  - 468
  has: require(_user == ecrecover(eip712Hash, _v, _r, _s)
  says: the deployed library this contract calls does the same check, with or without the message prefix
  for:
  - action
  - evidence-1
  - justification
  - what
- id: lib-link
  bytecode: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  has: 93d4c213c6d6d9978fb1cb5052f8bae693fdb9a4
  says: the runtime code holds the address of that library
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ann-w
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2396
  - 2412
  has: _amount <= balances[msg.sender][_assetId]
  says: announceWithdraw records a withdrawal of the caller's own balance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slow-w
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2421
  - 2445
  has: _withdraw(
  says: slowWithdraw pays an announced withdrawal to its owner, with no signature and no sender check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slow-w-wait
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  line: 2433
  has: now >= announcement.withdrawableAt
  says: slowWithdraw waits until the announced time
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ann-c
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2192
  - 2227
  has: require(_maker == msg.sender, "11");
  says: announceCancel is sent by the offer's maker itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slow-c
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2246
  - 2293
  has: _cancel(
  says: slowCancel returns an announced offer's remaining amount to its maker's balance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slow-c-wait
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  line: 2274
  has: now >= cancellableAt
  says: slowCancel waits until the announced time
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cap
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 1360
  - 1361
  has: MAX_SLOW_WITHDRAW_DELAY = 604800;
  says: neither wait can be set above 604,800 seconds, 7 days
  for:
  - notes
- id: wait-w
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  fn: slowWithdrawDelay()(uint256)
  is: '604800'
  says: the withdrawal wait is 604,800 seconds, 7 days, at the block
  for:
  - what
- id: wait-c
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  fn: slowCancelDelay()(uint256)
  is: '604800'
  says: the cancel wait is 604,800 seconds, 7 days, at the block
  for:
  - what
- id: active
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  fn: state()(uint8)
  is: '0'
  says: the contract is in its Active state (0) at the block
  for:
  - what
- id: escalated
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  fn: adminState()(uint8)
  is: '1'
  says: the admin state is Escalated (1) at the block
  for:
  - notes
- id: admin-w
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2366
  - 2389
  has: onlyEscalatedAdminState
  says: adminWithdraw lets an admin pay a user's balance to that user without a signature in the Escalated state
  for:
  - notes
- id: admin-c
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2136
  - 2150
  has: onlyEscalatedAdminState
  says: adminCancel lets an admin cancel an offer without a signature in the Escalated state
  for:
  - notes
- id: owner
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  fn: owner()(address)
  is: '0x6bae56c7c534c38e08564c4b482a04ea53b7a29c'
  says: the owner at the block
  for:
  - what
  - whose
- id: owner-admin
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  fn: isAdmin(address)(bool)
  args:
  - '0x6bae56c7c534c38e08564c4b482a04ea53b7a29c'
  is: 'true'
  says: the owner is an admin at the block
  for:
  - justification
  - what
- id: operator
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  fn: operator()(address)
  is: '0x6bae56c7c534c38e08564c4b482a04ea53b7a29c'
  says: the operator, who is credited the fees, is the owner and the only admin
  for:
  - justification
  - what
- id: trade-fee
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  line: 1918
  has: _creditFillBalances(_values, _addresses, operatorAddress);
  says: trade credits the operator the fill fees
  for:
  - justification
  - what
- id: network-fee
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  line: 2022
  has: _creditMakerFeeBalances(_values, _addresses, operatorAddress);
  says: networkTrade credits the operator the offer fees
  for:
  - justification
  - what
- id: withdraw-fee
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 3052
  - 3058
  has: REASON_WITHDRAW_FEE_RECEIVE,
  says: withdraw credits the operator the signed withdraw fee
  for:
  - justification
  - what
- id: cancel-fee
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 3013
  - 3019
  has: REASON_CANCEL_FEE_RECEIVE,
  says: cancel credits the operator the signed cancel fee
  for:
  - justification
  - what
- id: swap-fee
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 2569
  - 2575
  has: REASON_SWAP_FEE_RECEIVE,
  says: executeSwap credits the operator the swap fee
  for:
  - justification
  - what
- id: signer-not-admin
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  fn: isAdmin(address)(bool)
  args:
  - '0x116f90f225053c9ad51b88d8d640cd3a8cc0acb9'
  is: 'false'
  says: the test account is not an admin
  for:
  - what
- id: add-admin
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  lines:
  - 1570
  - 1575
  has: onlyOwner
  says: only the owner can add an admin
  for:
  - notes
- id: owner-eoa
  code: '0x6bae56c7c534c38e08564c4b482a04ea53b7a29c'
  is: empty
  says: the owner is an ordinary account without code at the block
  for:
  - notes
- id: owner-then
  nonce: '0x6bae56c7c534c38e08564c4b482a04ea53b7a29c'
  at: 8837579
  is: 49
  says: the owner's transaction count on 30 October 2019
  for:
  - what
- id: owner-now
  nonce: '0x6bae56c7c534c38e08564c4b482a04ea53b7a29c'
  is: 49
  says: 'the count is the same at the block: it has sent nothing since 30 October 2019'
  for:
  - what
- id: w-ok
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  data: '0xc98668db000000000000000000000000116f90f225053c9ad51b88d8d640cd3a8cc0acb9000000000000000000000000116f90f225053c9ad51b88d8d640cd3a8cc0acb90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a50fff000000000000000000000000000000000000000000000000000000000000001bd10770286467a5500dbf250f727007b6c1886b5483155dda468ece00cd406da85dced97afe9979d9864352aa29dd0c3f815b733497362baa33330b1a63801ddf0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6bae56c7c534c38e08564c4b482a04ea53b7a29c'
  reverts_with: 'SafeMath: subtraction overflow'
  says: a withdraw signed by an empty test account passes the signature check when an admin sends it, and stops
    only at its empty balance
  for:
  - evidence-1
  - what
- id: w-other
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  data: '0xc98668db000000000000000000000000116f90f225053c9ad51b88d8d640cd3a8cc0acb9000000000000000000000000116f90f225053c9ad51b88d8d640cd3a8cc0acb90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a50fff000000000000000000000000000000000000000000000000000000000000001bd10770286467a5500dbf250f727007b6c1886b5483155dda468ece00cd406da85dced97afe9979d9864352aa29dd0c3f815b733497362baa33330b1a63801ddf0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x116f90f225053c9ad51b88d8d640cd3a8cc0acb9'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000013100000000000000000000000000000000000000000000000000000000000000'
  says: the same signed withdraw is refused by the admin check when the signer sends it itself
  for:
  - evidence-1
  - justification
  - what
- id: w-bad
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  data: '0xc98668db000000000000000000000000116f90f225053c9ad51b88d8d640cd3a8cc0acb9000000000000000000000000116f90f225053c9ad51b88d8d640cd3a8cc0acb90000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a50fff000000000000000000000000000000000000000000000000000000000000001bd10770286467a5500dbf250f727007b6c1886b5483155dda468ece00cd406da85dced97afe9979d9864352aa29dd0c3f815b733497362baa33330b1a63801ddf0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6bae56c7c534c38e08564c4b482a04ea53b7a29c'
  reverts_with: Invalid signature
  says: with a signature that does not recover to the withdrawer, the admin's call is refused
  for:
  - evidence-1
  - what
- id: ann-ok
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  data: '0x0929162300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x6bae56c7c534c38e08564c4b482a04ea53b7a29c'
  is: 0x
  says: an account with a balance can announce a withdrawal at the block
  for:
  - evidence-2
  - what
- id: owner-bal
  call: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  fn: balances(address,address)(uint256)
  args:
  - '0x6bae56c7c534c38e08564c4b482a04ea53b7a29c'
  - '0x0000000000000000000000000000000000000000'
  is: '65511548086243262'
  says: the ETH balance booked to the owner
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  is: '65511548086243262'
  says: the contract holds exactly that much ETH
  for:
  - whose
- id: last-trade
  tx: '0xa61dc970c2bd38007480195145495a52cdf8cb82b027293a94ab3f6281634236'
  to: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  ok: true
  says: a networkTrade carrying one signed offer succeeded in September 2019
  for:
  - notes
- id: team
  source: '0x5a86fd48addb990bf06a55fa68331e751bb19890'
  file: BrokerV2.sol
  line: 1198
  has: /// @author Switcheo Network
  says: the verified source names Switcheo Network as its author
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5a86fd48, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A Switcheo BrokerV2: users sign trades, swaps, cancels and withdrawals, only an admin can send them,
    and cancel and withdraw have an unsigned path after 7 days: PQ-19, INFORMATIONAL, liveness, no-vouch for users
    who are not admins. Open but looks unused; a later Switcheo broker exists, but nothing here reverts or names
    it, so it is not a retired copy under the lead''s ruling. The refuter agreed. Mine from its suggestions: ''still
    open but looks unused'', and the notes say that the 2019 trade was the owner''s own.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. A Switcheo BrokerV2: users sign trades, swaps, cancels and withdrawals, only an admin can send them, and cancel and withdraw have an unsigned path afte"
  claims: "6876045345505cf5369fcc6fd4be784ecf8b1ddd2c6d586feb3677a924a72441"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin is the owner and operator and is credited the fee on every signed path, so it can call the user's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the admin is owner and operator and is credited a fee on every signed path, so it can call the user's wallet first; checks ok on node"
  claims: "f87b13cd0e776ebe6d656b34db6d033596da676e68fb31db863cf97f80800cd5"
related: []
---

## What happens

Only admins can send signed trades, swaps, cancels and withdrawals. The admin is the owner and operator, credited the fees on every path, so it can call the user's wallet first. A user with real code can still cancel and withdraw itself, unsigned, after 7 days. It is open but looks unused.

## Evidence

- [withdraw, cancel, trade, networkTrade and createSwap](https://etherscan.io/address/0x5a86fd48addb990bf06a55fa68331e751bb19890#code) accept only an admin as sender, and revert unless each signature recovers to its user.
- [announceWithdraw and slowWithdraw](https://etherscan.io/address/0x5a86fd48addb990bf06a55fa68331e751bb19890#code) pay a user its balance with no signature; announceCancel and slowCancel return an offer's remaining amount.

## Reviewer notes

### Mechanism

withdraw (BrokerV2.sol 2309-2356), cancel (2068-2112), trade (1894-1945), networkTrade (1997-2036) and createSwap (2467-2521) are onlyAdmin (1486-1490). Each recovers its signer by plain ecrecover in the linked Utils library (validateSignature, 553-579), compared with the user named in the call. With real code at that user the recovery is empty and the call reverts; an EIP-7702 delegation still recovers. The admin is the owner and the operator (checks owner, owner-admin, operator); each signed path credits the operator a fee (trade and networkTrade the fill and offer fees, withdraw and cancel their signed fees, and the swaps the swap fee (checks trade-fee, network-fee, withdraw-fee, cancel-fee, swap-fee)); under the owner's sender ruling the admin can call the user's wallet first, whose code vouches: covered by the amended EIP-8151. Direct siblings: announceWithdraw and slowWithdraw (2396-2447) for withdraw; announceCancel and slowCancel (2192-2296) for cancel. Both waits are 7 days, the maximum. In the Escalated state, set at the block, an admin can also cancel and withdraw for a user without a signature, to that user only (2136-2170, 2366-2389). Offers, fills and swaps have no unsigned sibling: a user with real code can no longer enter them. The state is Active and the owner is still an admin, so the signed path is open; the owner has sent nothing since October 2019.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: validateSignature only calls ecrecover; the deployed library differs from the source only in its signing-domain constant.
- Covered by the amended text: the admin is the owner and operator and is credited the fee on every signed path (checks owner, owner-admin, operator, trade-fee, network-fee, withdraw-fee, cancel-fee, swap-fee).
- Ruled out: funds locked: the holder announces and sends slowWithdraw itself, so its code runs before the 2,300-gas ETH transfer (3076).
- Ruled out: a signature another party relied on: each is checked in the call that moves the balances; a swap is executed or cancelled without a signature.
- Ruled out: a closed path or a retired copy: the state is Active and an admin's call passes the signature check; the owner's last transaction, on 30 October 2019, is a deposit into another exchange contract 0x7ee7ca6e...22d0.
- Ruled out: users' money: the ETH held equals the owner's own booked balance; other tokens were not listed, so the card makes no claim on them.
- Ruled out: other admins: only the owner can add one (1570-1576); its 49 transactions were read and none calls addAdmin, so the owner is the admin the constructor set.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the admin is the operator and is credited the fees on every signed path; covered, moves to fixed/.

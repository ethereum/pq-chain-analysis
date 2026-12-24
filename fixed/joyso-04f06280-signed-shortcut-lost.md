---
id: joyso-04f06280-signed-shortcut-lost
format: 2
title: Joyso users with real code trade only through a wallet that vouches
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
  address: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  name: Joyso
  code: verified
  code_url: https://etherscan.io/address/0x04f062809b244e37e7fdc21d9409469c989c2342#code
  copies: 2
  family: 2691ffa8a72fca5216f1479b07389497
  upgradeable: 'no'
  admin: '0x3a6386e7701bf9c0d5b983d5e0bcec78331749d9'
value:
  usd: 150192
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Call a user's wallet to vouch before sending its signed order or withdrawal; users can also exit with lockMe
  and withdraw.
evidence_level: source
checks:
- id: verify
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 690
  has: v, r, s) == sender;
  says: verify requires the recovered ECDSA address to equal the named user
  for:
  - evidence-1
  - justification
  - what
- id: adminw
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 328
  - 343
  has: verify(
  says: withdrawByAdmin_Unau requires the user's signature
  for:
  - evidence-1
  - action
  - justification
  - what
- id: match
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 381
  - 397
  has: verify(
  says: matchByAdmin_TwH36 requires the user's order signature
  for:
  - evidence-1
  - justification
  - what
- id: lockme
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 247
  - 249
  has: userLock[msg.sender] = getTime() + lockPeriod;
  says: a user locks itself by its own call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: withdraw
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 225
  - 227
  has: require(getTime() > userLock[msg.sender] && userLock[msg.sender] != 0);
  says: withdraw pays the caller after its lock with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: send
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 230
  has: msg.sender.transfer(amount);
  says: ETH leaves withdraw by transfer, which forwards 2,300 gas
  for:
  - notes
- id: adminsend
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 370
  has: user.transfer(amount);
  says: withdrawByAdmin also pays ETH by a 2,300-gas transfer
  for:
  - notes
- id: period
  call: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  fn: lockPeriod()(uint256)
  is: '2592000'
  says: the lock period is 30 days at the block
  for:
  - evidence-2
  - what
- id: cap
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 304
  has: require(periodInDays <= 30 && periodInDays >= 1);
  says: the owner can set the lock to 1 to 30 days
  for:
  - evidence-2
  - what
- id: gate-match
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 381
  has: function matchByAdmin_TwH36(uint256[] inputs) external onlyAdmin
  says: only an admin can match orders
  for:
  - what
  - justification
  - evidence-1
- id: gate-token
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 461
  has: function matchTokenOrderByAdmin_k44j(uint256[] inputs) external onlyAdmin
  says: only an admin can match token orders
  for:
  - what
  - justification
  - notes
- id: gate-adminw
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 328
  has: function withdrawByAdmin_Unau(uint256[] inputs) external onlyAdmin
  says: only an admin can send a signed withdrawal
  for:
  - what
  - justification
  - evidence-1
- id: gate
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 160
  - 163
  has: require(msg.sender == owner || isAdmin[msg.sender]);
  says: an admin is the owner or an account the owner listed; anyone else is refused
  for:
  - what
  - justification
  - evidence-1
- id: signed-sender
  call: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  data: '0x000000c700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000acbfd0add3f000000000000000000000000000000000000000000000000000000d5bb3385b00066e1d24f000000000000000000000000000000000000000000000000000004b73aede2d461bf1a6a44eac2ea9947b876260983d02fab7612f1a8970265c05c7f4c1eb2e04adf1cfcf29c79a3c189c50028d897e6c843ac89a6bcc5993c089c82'
  from: '0x828d15b44c5416161ed7c6753ecaffd4abf90d08'
  at: 20728841
  is: 0x
  says: the last signed withdrawal found, one block earlier, passes when its real sender sends it
  for:
  - notes
  - evidence-1
- id: signed-other
  call: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  data: '0x000000c700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000acbfd0add3f000000000000000000000000000000000000000000000000000000d5bb3385b00066e1d24f000000000000000000000000000000000000000000000000000004b73aede2d461bf1a6a44eac2ea9947b876260983d02fab7612f1a8970265c05c7f4c1eb2e04adf1cfcf29c79a3c189c50028d897e6c843ac89a6bcc5993c089c82'
  from: '0x000000000000000000000000000000000000beef'
  at: 20728841
  reverts: true
  says: the same call reverts when another account sends it
  for:
  - justification
  - evidence-1
  - notes
- id: signed-tx
  tx: '0x7124a746759306d81226a44e3c26d3951f224518ae08af1a23ddf851f21a2d8b'
  to: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  ok: true
  says: the last signed withdrawal found on chain
  for:
  - notes
- id: admin-now
  call: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  fn: isAdmin(address)(bool)
  args:
  - '0x828d15b44c5416161ed7c6753ecaffd4abf90d08'
  is: true
  says: the account that sent it is still an admin at the block
  for:
  - what
  - notes
- id: fee-with
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 365
  has: balances[gasToken][joysoWallet].add(gasFee);
  says: a signed withdrawal credits its fee to joysoWallet
  for:
  - notes
  - what
  - justification
  - action
- id: fee-trade
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 785
  - 790
  has: balances[base][joysoWallet] = balances[base][joysoWallet].add(baseFee);
  says: so does a matched order
  for:
  - notes
  - what
  - justification
  - action
- id: fee-collect
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  lines:
  - 282
  - 289
  has: uint256 amount = balances[token][joysoWallet];
  says: the owner collects those fees
  for:
  - notes
- id: fee-wallet
  call: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  fn: joysoWallet()(address)
  is: '0x3a6386e7701bf9c0d5b983d5e0bcec78331749d9'
  says: joysoWallet is the owner, not the sending admin
  for:
  - notes
  - what
- id: cap-setter
  source: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  file: Joyso.sol
  line: 303
  has: function changeLockPeriod(uint256 periodInDays) external onlyOwner
  says: the owner sets the lock period
  for:
  - what
  - notes
- id: exit-used
  tx: '0xa6517edf7adcb7165d4e52238c82330579e687d0698036ef12941b8d3b97a236'
  to: '0x04f062809b244e37e7fdc21d9409469c989c2342'
  ok: true
  says: a user withdrew directly
  for:
  - evidence-2
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-04f06280, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Joyso: every admin path needs the user''s signature, but the user can lockMe and withdraw after the
    30-day lock; both ETH exits use transfer (2,300 gas), so impact is funds-locked for code that refuses it. Re-rated
    MEDIUM to INFORMATIONAL, PQ-19. Refuter agreed with no objection.'
- who: skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the user sends lockMe and withdraw itself after the 30-day lock (no signature), so its code runs first
    and warms it for the 2,300-gas transfer; the admin-submitted signed withdrawal is vouched by the user''s wallet when
    the admin calls it first.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only a set party sends the signed call; its sender passes and another account reverts. Direct exit, wait cap and fee receiver are each backed by a check. Checks and header facts re-ran ok."
  claims: "40aad8a85f7ef2924493d5727a009a6573ed03ac0bf5ff753bcef83deb24bf96"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: an admin sends the signed match and withdrawal calls for the owner, which earns their fees (fee-with, fee-trade, fee-wallet), so it calls the user's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23); the user also sends lockMe and withdraw itself, with no signature."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only an admin sends the signed match and withdrawal calls, whose fees go to joysoWallet, the owner (fee-with, fee-trade, fee-wallet); lockMe and withdraw need no signature"
  claims: "712b02d2b035a91de44b692525eecd58e6d7c54ecb8597b44f7bd335ae6769f7"
related: []
---

## What happens

An admin matches orders and sends quick withdrawals on users' signatures, with fees for the owner. For a user with real code it calls the user's wallet first, which vouches. Without that both refuse it; lockMe, then withdraw, still pay the caller after a lock of 30 days at most.

## Evidence

- [matchByAdmin_TwH36 and withdrawByAdmin_Unau](https://etherscan.io/address/0x04f062809b244e37e7fdc21d9409469c989c2342#code) can be sent only by an admin, and revert unless each user's signature recovers to that user.
- [lockMe, then withdraw](https://etherscan.io/address/0x04f062809b244e37e7fdc21d9409469c989c2342#code), pay the caller from its own balance after the lock; [a user did so](https://etherscan.io/tx/0xa6517edf7adcb7165d4e52238c82330579e687d0698036ef12941b8d3b97a236).

## Reviewer notes

### Mechanism

matchByAdmin_TwH36 (Joyso.sol 381), matchTokenOrderByAdmin_k44j (461), withdrawByAdmin_Unau (328-374), cancelByAdmin (527) and migrateByAdmin_DQV (561) are onlyAdmin (160-163). Each calls verify (689-691), which requires ecrecover to give the user. With real code at a user's account the recovery is empty and the call reverts. An admin sends these calls for the owner, which earns their fees (below): a refused call costs it the fee, so it calls the user's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23.

The direct exit: lockMe (247-251) sets the caller's unlock time and withdraw (225-240) pays msg.sender after it. lockPeriod is 30 days at the block; the owner can set 1 to 30 days (303-306), and a change does not move a lock already set. No admin function writes userLock. ETH leaves by a 2,300-gas transfer (230) that the holder sends itself, so it is not a lock (#3455).

What the operator earns: fees go to joysoWallet (365, 785-790), which is the owner 0x3a6386e7 (a contract), and the owner collects them (282-297). The sending admin 0x828d15b4 is another account and the contract pays it nothing; the owner it sends for loses the fee when the check fails.

Use: the last signed withdrawal found is of 11 September 2024 (block 20,728,842; a lead from XATU). Its sender is still an admin. Users still withdraw directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no-vouch (the 2026-12-21 interim): the admin that sends the signed calls does it for the operator, which earns their fees and so loses by a refused call (the owner's sender rule, 2026-12-23).
- Ruled out: funds locked: withdraw needs no signature, and its lock has a fixed upper limit.
- Ruled out: an ERC-1271 path for users with code: verify compares ecrecover directly (line 690).
- Ruled out: a signature another party relied on: the signatures are checked in the trade itself, and a refused trade moves nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved back to findings/ under the 2026-12-21 interim, pending the owner's sender ruling (#209). Impact funds-locked to liveness: the holder sends its own exit (#3455), whose wait is capped (#4311).
- 2026-12-23: back to fixed/ under the owner's sender rule (#4933, #4935): the operator earns the signed calls' fees, so it calls the user's wallet first; unfixed dropped.

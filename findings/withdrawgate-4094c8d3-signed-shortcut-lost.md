---
id: withdrawgate-4094c8d3-signed-shortcut-lost
format: 2
title: Withdrawal receivers whose accounts take real code lose signed completion
status: confirmed
severity: INFORMATIONAL
justification: A receiver that moves to real code needs ERC-1271 for signed completion; it can still complete by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4094c8d36e40795ca25bfe9451f158d30614666a'
  name: WithdrawGate
  code: verified
  code_url: https://etherscan.io/address/0x4094c8d36e40795ca25bfe9451f158d30614666a#code
  copies: 1
  admin: '0x7e90e03654732abedf89faf87f05bcd03aceefdc'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Tell receivers that once their accounts take real code, signed completion needs ERC-1271 there; completeWithdrawal
  still works.
evidence_level: source
checks:
- id: onbehalf
  source: '0x4094c8d36e40795ca25bfe9451f158d30614666a'
  file: lib/stGOV/src/WithdrawGate.sol
  lines:
  - 179
  - 180
  has: SignatureChecker.isValidSignatureNow(_withdrawal.receiver, _hashTypedDataV4(_structHash), _signature);
  says: the signed completion checks the signature of the withdrawal's receiver
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-first
  source: '0x4094c8d36e40795ca25bfe9451f158d30614666a'
  file: lib/stGOV/lib/staker/lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 23
  has: (address recovered, ECDSA.RecoverError error, ) = ECDSA.tryRecover(hash, signature);
  says: the library recovers the signer with ECDSA first
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x4094c8d36e40795ca25bfe9451f158d30614666a'
  file: lib/stGOV/lib/staker/lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  lines:
  - 25
  - 26
  has: isValidERC1271SignatureNow(signer, hash, signature);
  says: ERC-1271 on the receiver is asked only when the ECDSA branch fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x4094c8d36e40795ca25bfe9451f158d30614666a'
  file: lib/stGOV/src/WithdrawGate.sol
  lines:
  - 157
  - 161
  has: if (msg.sender != _withdrawal.receiver) {
  says: completeWithdrawal pays the withdrawal when the receiver itself calls
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initiate
  source: '0x4094c8d36e40795ca25bfe9451f158d30614666a'
  file: lib/stGOV/src/WithdrawGate.sol
  lines:
  - 133
  - 143
  has: 'withdrawals[_identifier] = Withdrawal({receiver: _receiver, amount: _amount, eligibleTimestamp: _eligibleTimestamp});'
  says: only the LST opens a withdrawal, for a named receiver and amount
  for:
  - what
  - whose
- id: payout
  source: '0x4094c8d36e40795ca25bfe9451f158d30614666a'
  file: lib/stGOV/src/WithdrawGate.sol
  line: 200
  has: IERC20(WITHDRAWAL_TOKEN).safeTransfer(_withdrawal.receiver, _withdrawal.amount);
  says: a completed withdrawal sends the token to its receiver
  for:
  - evidence-2
  - what
  - whose
- id: first-id
  source: '0x4094c8d36e40795ca25bfe9451f158d30614666a'
  file: lib/stGOV/src/WithdrawGate.sol
  line: 100
  has: nextWithdrawalId = 1;
  says: withdrawal ids start at 1
  for:
  - what
- id: next-id
  call: '0x4094c8d36e40795ca25bfe9451f158d30614666a'
  fn: getNextWithdrawalId()(uint256)
  is: '1'
  says: 'the next id is still the starting one: no withdrawal has been opened'
  for:
  - what
- id: empty-0
  call: '0x4094c8d36e40795ca25bfe9451f158d30614666a'
  data: '0x5cc070760000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: withdrawal record 0 is empty
  for:
  - what
- id: balance
  call: '0x0b010000b7624eb9b3dfbc279673c76e9d29d5f7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4094c8d36e40795ca25bfe9451f158d30614666a'
  is: '0'
  says: the gate holds none of its withdrawal token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4094c8d3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WithdrawGate (stGOV): moved from a stored-signer notice to a signed-shortcut notice (PQ-19, INFORMATIONAL).
    There is no stored signer: the owner can only set the delay (lines 107-110). completeWithdrawalOnBehalf (168-186)
    checks each withdrawal receiver''s own signature through OpenZeppelin 5.0 SignatureChecker, which tries ECDSA
    first and asks ERC-1271 only when it fails (lines 23-26). Under EIP-8151, a receiver whose account takes real
    code keeps the relayed path only if that code answers ERC-1271; completeWithdrawal (150-162) stays as its direct
    twin. The path is dormant at the block: nextWithdrawalId is still its starting value 1, record 0 is empty, and
    the gate holds none of its withdrawal token, until the LST opens a withdrawal. Correction: the author and its
    refuter proposed removal on the ERC-1271 fallback. I rewrote the draft as this card, because LESSONS (2026-12-09,
    SignatureChecker versions) treats ECDSA-first 4.x and 5.0 as a migration notice, not as not affected. The refuter''s
    answer is kept as refute-before-edit.json, and the card was checked with verify_card (--answer, accepted).'
- who: "reader-77"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureChecker 5.0 lines 23-26 try ECDSA before ERC-1271; completeWithdrawal (157-161) is the receiver's direct twin; next id 1 and an empty record 0 show no open withdrawal"
  claims: "ac8e5b58a772820c97872fb471050bcdfa9c8669a05ecba242f80314691f7ef3"
related: []
---

## What happens

This gate pays a staking token's withdrawals to each receiver, by the receiver's own call or by its signature, which anyone may submit. A receiver whose account takes real code is then asked through ERC-1271 only. No withdrawal is open at the block.

## Evidence

- [completeWithdrawalOnBehalf](https://etherscan.io/address/0x4094c8d36e40795ca25bfe9451f158d30614666a#code) checks the receiver's signature with ECDSA first and asks ERC-1271 only when that fails.
- [completeWithdrawal](https://etherscan.io/address/0x4094c8d36e40795ca25bfe9451f158d30614666a#code) pays the same withdrawal when the receiver calls it, with no signature.

## Reviewer notes

### Mechanism

Only the LST opens a withdrawal (initiateWithdrawal, lines 132-146), recording receiver, amount and an eligible time. completeWithdrawal (lines 150-162) pays it when msg.sender is the receiver. completeWithdrawalOnBehalf (lines 168-186) lets anyone pay it out with the receiver's EIP-712 signature, checked by OpenZeppelin 5.0 SignatureChecker.isValidSignatureNow (lines 22-27): ECDSA.tryRecover first, and ERC-1271 on the receiver only when that does not return the receiver. Under EIP-8151 ecrecover returns nothing for a receiver whose account has real code, so the ECDSA branch fails and only the receiver's ERC-1271 answer counts; an account with an EIP-7702 delegation still recovers. Both paths end in _completeWithdrawal (lines 191-203), which transfers the token to the receiver. The owner can only set the delay (lines 107-110). At the block nextWithdrawalId is 1, its starting value (line 100), withdrawal 0 is empty and the gate holds none of its token: no withdrawal has been opened, and the LST can open one at any time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored signer to rotate (the old row's claim): the only signature check compares with each withdrawal's receiver (lines 179-180); the owner's only function sets the delay (lines 107-110).
- Ruled out: not affected through the ERC-1271 fallback: OpenZeppelin 5.0 tries ECDSA first (SignatureChecker line 23), so today a receiver that moved to code still passes with its old key, and after EIP-8151 it passes only if its new code answers ERC-1271.
- Ruled out: a fixed gas amount: tryRecover forwards all remaining gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

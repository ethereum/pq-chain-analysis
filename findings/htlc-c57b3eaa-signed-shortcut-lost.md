---
id: htlc-c57b3eaa-signed-shortcut-lost
format: 2
title: Swap senders lose the early refund if the receiver's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the receiver's account takes real code; the sender can still call refund after the timelock.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  name: HTLC
  code: verified
  code_url: https://etherscan.io/address/0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 99
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Send instantRefund before the receiver's account takes real code; after that, call refund once the timelock
  has passed.
evidence_level: source
checks:
- id: holds
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: project/contracts/HTLC.sol
  lines:
  - 113
  - 121
  has: payable(msg.sender)
  says: createContract records the caller as the lock's sender, with the receiver, timelock and amount
  for:
  - what
  - whose
- id: pulls
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: project/contracts/HTLC.sol
  lines:
  - 132
  - 138
  has: IERC20(asset).safeTransferFrom(
  says: createContract takes the locked tokens from the sender
  for:
  - whose
- id: sender-only
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: project/contracts/HTLC.sol
  lines:
  - 388
  - 390
  has: if (sender != msg.sender) {
  says: both signed refund functions revert unless the lock's sender makes the call
  for:
  - evidence-1
  - what
- id: both-sigs
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: project/contracts/HTLC.sol
  lines:
  - 404
  - 411
  has: address receiverSigner = ECDSA.recover(messageHash, receiverSignature);
  says: the check recovers the sender's signature, then the receiver's
  for:
  - what
- id: receiver-match
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: project/contracts/HTLC.sol
  lines:
  - 409
  - 411
  has: if (receiverSigner != receiver) {
  says: the address recovered from the receiver's signature must equal the stored receiver, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: early-pays
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: project/contracts/HTLC.sol
  lines:
  - 265
  - 288
  has: transfer(c.amount, c.asset, sender);
  says: instantRefund makes the signature check, with no timelock condition, and pays the locked amount to the sender
  for:
  - action
  - evidence-1
  - what
- id: tron
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: project/contracts/HTLC.sol
  lines:
  - 290
  - 313
  has: canInstantRefund(
  says: instantRefundTron makes the same check with another message prefix
  for:
  - notes
- id: timed-gate
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: project/contracts/HTLC.sol
  lines:
  - 242
  - 250
  has: if (timelock > block.number) {
  says: refund takes the sender's direct call once the timelock is reached and checks no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: timed-pays
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: project/contracts/HTLC.sol
  lines:
  - 236
  - 257
  has: transfer(c.amount, asset, sender);
  says: refund pays the locked amount to the sender
  for:
  - evidence-2
  - justification
  - whose
- id: claim
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: project/contracts/HTLC.sol
  lines:
  - 195
  - 212
  has: if (receiver != msg.sender) {
  says: withdraw takes the receiver's direct call with the secret, before the timelock, with no signature
  for:
  - notes
- id: open
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: project/contracts/HTLC.sol
  lines:
  - 100
  - 111
  has: ) external payable {
  says: createContract is open to any caller and has no pause or owner condition
  for:
  - what
- id: empty-reverts
  source: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  lines:
  - 146
  - 152
  has: if (signer == address(0)) {
  says: an empty recovery is an error, so the check reverts; ecrecover is called with all remaining gas
  for:
  - what
- id: no-1271
  bytecode: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector, so an account with real code is not asked another way
  for:
  - what
- id: create-runs
  call: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  data: '0x7881d69200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000952d78ba7cad605f74dd4631718f6d5a96e26ac0000000000000000000000000000000000000000000000000000000001945ba00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0x42dbe8604f973e99c40fe5ddd66e5924e592715f'
  is: 0x
  says: a new USDC lock with a future timelock is accepted at the block from an account that used this contract
    before
  for:
  - what
- id: other-refused
  call: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  data: '0x7b48b7311e6043d7071ffdd2a4c88e54034ec9358b4e714c01f0d5b00e6cbf5e39ffa83c0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0952d78ba7cad605f74dd4631718f6d5a96e26ac'
  reverts_with: '0xf1cd46b50000000000000000000000000952d78ba7cad605f74dd4631718f6d5a96e26ac'
  says: instantRefund on an open lock refuses that lock's own receiver as the caller, with SenderWrong
  for:
  - evidence-1
- id: timed-runs
  call: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  data: '0x7249fbb61e6043d7071ffdd2a4c88e54034ec9358b4e714c01f0d5b00e6cbf5e39ffa83c'
  from: '0x42dbe8604f973e99c40fe5ddd66e5924e592715f'
  is: 0x
  says: the sender's refund of an open lock past its timelock succeeds at the block without a signature
  for:
  - evidence-2
- id: lock
  call: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  fn: contracts(bytes32)(address,address,uint256,uint256,address,uint8,bytes32)
  args:
  - '0x1e6043d7071ffdd2a4c88e54034ec9358b4e714c01f0d5b00e6cbf5e39ffa83c'
  is:
  - '0x42dbe8604f973e99c40fe5ddd66e5924e592715f'
  - '0x0952d78ba7cad605f74dd4631718f6d5a96e26ac'
  - '24713729'
  - '3432467'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'one open USDC lock: pending, its timelock at block 24,713,729 passed'
  for:
  - evidence-3
- id: lock-tx
  tx: '0x7934ea3fbd1966d492d80f7fee0c3390a41db84fc64541229046adb57b227d84'
  to: '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  ok: true
  says: the transaction that made this lock succeeded
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  is: '82719021'
  says: the contract holds 82.72 USDC at the block
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572'
  is: '15883643'
  says: the contract holds 15.88 USDT at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c57b3eaa, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: HTLC, a hash time-locked swap: sender and receiver sign instantRefund and only the sender can send
    it. If the receiver''s account takes real code, the sender loses the early refund and waits for the timelock,
    after which refund needs no signature. Moved from PQ-16 to PQ-19. INFORMATIONAL, liveness, unfixed: third-party:
    the sender sends and loses, and can''t make the receiver vouch. Three escrow cards of a similar shape (escrow-9d1cdfe4,
    escrow-1ea22e00, escrow-35b165e8) are in fixed/ with no unfixed: for the lead. The refuter agreed; no correction
    by the reader.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. HTLC, a hash time-locked swap: sender and receiver sign instantRefund and only the sender can send it. If the receiver's account takes real code, the s"
  claims: "7eb936b1586647396e09ecf7775d8d17c349282b8feab22d31cf2746f90ec7b3"
related: []
---

## What happens

A sender locks funds for a swap and can take them back early with both parties' signatures. If the receiver's account takes real code, that refund fails; the sender makes the call, cannot vouch for the receiver, and waits for the timelock. New swaps can still be made.

## Evidence

- [instantRefund](https://etherscan.io/address/0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572#code) accepts a call from the lock's sender alone and requires the second signature to recover to the stored receiver; an EIP-7702 delegation still recovers.
- [refund](https://etherscan.io/address/0xc57b3eaa4662cb6960e78ac641e8bbba8f4bd572#code) pays the sender by a direct call without a signature once the timelock has passed.
- [This lock](https://etherscan.io/tx/0x7934ea3fbd1966d492d80f7fee0c3390a41db84fc64541229046adb57b227d84) of 3.43 USDC is still open and past its timelock.

## Reviewer notes

### Mechanism

createContract and createContractWithCommissions store a lock under its hashlock: sender (the caller), receiver, timelock, amount, asset. instantRefund (lines 265-288) and instantRefundTron (290-313) call canInstantRefund (379-412), which requires msg.sender to be the stored sender and the lock to be pending, hashes "refund: <hashlock>" with an Ethereum or a TRON prefix, recovers the sender's signature and then the receiver's with ECDSA.recover, and requires each to equal the stored party. The whole amount then goes to the sender; the timelock is not read. An EIP-7702 delegation still recovers. A sender with real code sends the call itself, so its own wallet can vouch in that transaction. The receiver signs, does not send, and loses nothing when its signature fails: the sender loses the early refund, can warm the receiver's address (which changes the price alone) and cannot write the vouch, which is the receiver's to give: third-party. Without signatures, refund (236-257) pays the sender from the timelock on, and withdraw (195-230) pays the receiver on the secret before it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Locked funds, or the sender's own signature as the way out (the row's old root issue): refund returns the same amount to the sender by a direct call after the timelock, so the signed path is a shortcut in time. Before the timelock no direct call by the sender replaces it.
- Ruled out: A signature relied on and checked later: it is checked in the call that uses it, and nothing in the contract records or depends on it earlier. Whether a sender ever holds a receiver's signature for long is off chain and not known.
- Ruled out: An ERC-1271 path: the recovered address is compared directly and the selector is absent from the code.
- Ruled out: A fixed gas amount: ecrecover is called with all remaining gas.
- Ruled out: A closed path: the source has no owner, pause or upgrade function, and a new lock is accepted at the block. The lock cited here is past its timelock, so its sender needs no signed refund; the early refund matters to locks before their timelock.
- Ruled out: Coverage by the amended text: it covers the sender's own signature, since the sender makes the call; it does not cover the receiver's.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.

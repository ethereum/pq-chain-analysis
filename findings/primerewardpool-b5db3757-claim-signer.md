---
id: primerewardpool-b5db3757-claim-signer
format: 2
title: PrimeRewardPool pays any signed USDT claim on one forgeable ECDSA key
status: confirmed
severity: MEDIUM
justification: One ECDSA key signs every claim and the pool cannot be upgraded, so the fix is a new deployment.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  name: "PrimeRewardPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb5db375799e35dab6780d41b7abe9ff997839700#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x752dfb1c709eea4621c8e95f48f3d0b6dde5d126"
value:
  usd: 68176
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a pool that verifies claims with a post-quantum scheme, and move the USDT out with recoverBEP20.
evidence_level: source
checks:
- id: recover
  source: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  file: contracts/PrimeRewardPool.sol
  line: 53
  has: "address signatory = ecrecover(digest, v, r, s);"
  says: the claim digest is recovered with ecrecover
  for: [what, evidence-1, justification]
- id: compare
  source: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  file: contracts/PrimeRewardPool.sol
  line: 54
  has: "require(signatory == admin, \"Invalid signatory\");"
  says: the recovered address must equal the stored signer
  for: [what, evidence-1, justification]
- id: pay
  source: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  file: contracts/PrimeRewardPool.sol
  line: 62
  has: "rewardToken.safeTransfer(_user, _amount);"
  says: the signed amount, capped at the balance, goes to the signed user
  for: [what, evidence-1]
- id: setadmin
  source: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  file: contracts/PrimeRewardPool.sol
  line: 31
  has: "function setAdmin(address _admin) external onlyOwner {"
  says: only the owner can replace the signer, and only with another address checked by ecrecover
  for: [evidence-3, justification]
- id: recoverfn
  source: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  file: contracts/PrimeRewardPool.sol
  line: 67
  has: "function recoverBEP20(address _tokenAddress, uint256 _tokenAmount) external onlyOwner {"
  says: the owner can take any token out
  for: [action, notes]
- id: no1271
  bytecode: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  has: "1626ba7e"
  absent: true
  says: the code never asks ERC-1271 isValidSignature
  for: [justification, notes]
- id: signer
  call: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  fn: admin()(address)
  is: "0x89b24455ca6c903dd80c54d417fed91b8380c723"
  says: the signer is 0x89b24455
  for: [what, notes]
- id: signer-code
  code: "0x89b24455ca6c903dd80c54d417fed91b8380c723"
  is: empty
  says: the signer is a plain account
  for: [notes]
- id: token
  call: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  fn: rewardToken()(address)
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: the reward token is USDT
  for: [what]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xb5db375799e35dab6780d41b7abe9ff997839700"]
  is: "68241581304"
  says: the pool holds 68,241.58 USDT
  for: [what, evidence-2]
- id: forged
  call: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  data: "0x70142269000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000fe383e4f800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c6b08bf652d5fae555d1070ec38bb8465e57a5d3e83efc9211c3a95176b7a368b70d782153295f17f02aafa32c1eedcbc02c83d23c6d78fe347e2ac0d22521bc7"
  override:
    "0xb5db375799e35dab6780d41b7abe9ff997839700":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  is: ""
  says: with a test key stored as signer, its signed claim of the whole USDT balance to a new address succeeds
  for: [what, evidence-2, justification]
- id: unsigned
  call: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  data: "0x70142269000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000fe383e4f800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c6b08bf652d5fae555d1070ec38bb8465e57a5d3e83efc9211c3a95176b7a368b70d782153295f17f02aafa32c1eedcbc02c83d23c6d78fe347e2ac0d22521bc7"
  reverts_with: Invalid signatory
  says: the same claim without that key as signer is refused
  for: [evidence-2]
- id: owner
  call: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  fn: owner()(address)
  is: "0x752dfb1c709eea4621c8e95f48f3d0b6dde5d126"
  says: the owner is 0x752dfb1c
  for: [evidence-3, action]
- id: owner-code
  code: "0x752dfb1c709eea4621c8e95f48f3d0b6dde5d126"
  is: empty
  says: the owner is a plain account
  for: [evidence-3]
- id: owner-nonce
  nonce: "0x752dfb1c709eea4621c8e95f48f3d0b6dde5d126"
  min: 1
  says: the owner account has sent transactions
  for: [evidence-3]
- id: recover-owner
  call: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  data: "0xefa08806000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0x752dfb1c709eea4621c8e95f48f3d0b6dde5d126"
  is: "0x"
  says: the owner can withdraw USDT at the block
  for: [action, notes, whose]
- id: alloc-none
  source: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  file: contracts/PrimeRewardPool.sol
  line: 14
  has: "mapping(address => uint256) public userNonce;"
  says: per user the pool stores only a claim nonce, no allocation or amount owed
  for: [whose, notes]
- id: notify-gate
  source: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  file: contracts/PrimeRewardPool.sol
  lines: [44, 45]
  has: "require(msg.sender == owner() || operators[msg.sender], \"not allowed\");"
  says: only the owner or an approved operator can fund the pool through notifyReward
  for: [whose, notes]
- id: funder-operator
  call: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  fn: operators(address)(bool)
  args: ["0xc8167659ff247ecd9b09333685ddf70091c96ca4"]
  is: "true"
  says: 0xc8167659 is an approved operator
  for: [whose, notes]
- id: fund-first
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 19524117
  to: 19524117
  topics:
  - "0x000000000000000000000000c8167659ff247ecd9b09333685ddf70091c96ca4"
  - "0x000000000000000000000000b5db375799e35dab6780d41b7abe9ff997839700"
  min: 1
  says: the operator sent the first USDT into the pool
  for: [whose, notes]
- id: fund-last
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 22792216
  to: 22792216
  topics:
  - "0x000000000000000000000000c8167659ff247ecd9b09333685ddf70091c96ca4"
  - "0x000000000000000000000000b5db375799e35dab6780d41b7abe9ff997839700"
  min: 1
  says: the operator sent the last USDT top-up into the pool
  for: [whose, notes]
- id: fund-last-tx
  tx: "0x1dede1b5f0960e249aaa926f4e8f902e567035191adc2df394677d5f2133b2d7"
  to: "0xb5db375799e35dab6780d41b7abe9ff997839700"
  ok: true
  says: that top-up was a successful call to the pool (notifyReward)
  for: [whose, notes]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires ecrecover == admin (line 54); checks re-read ok; whose kept open as a question"
  claims: "708089a93b815526352e735dd30c47f999abf33f4cc55f401d26d4491ad9226f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only claim signer; whose operator: notifyReward top-ups by an approved operator (logs, operators()), only a nonce per user (line 14)"
  claims: "d8c3936672b9ffb9714036a5f83556ed5513c48a35b7a78421728a0cbf6c0630"
related:
- primerewardpool-b5db3757-rotate-signer-before-migrating
---

## What happens

PrimeRewardPool pays USDT to the user named in a claim when its one stored signer key signs the claim, checked with ecrecover. The claim names the amount, capped only by the balance. It holds 68,241 USDT. A quantum attacker who recovers that key can sign claims to fresh addresses for the whole pool.

## Evidence

- The [verified source](https://etherscan.io/address/0xb5db375799e35dab6780d41b7abe9ff997839700#code) recovers the claim with ecrecover, requires the stored signer, then pays the signed amount to the signed user.
- On [this contract](https://etherscan.io/address/0xb5db375799e35dab6780d41b7abe9ff997839700), with a test key stored as signer, a claim of all 68,241.58 USDT to a new address succeeds; without it, it reverts.
- The owner, a [plain account](https://etherscan.io/address/0x752dfb1c709eea4621c8e95f48f3d0b6dde5d126), can swap the signer only for another ECDSA key, or withdraw the USDT; the pool cannot be upgraded.

## Reviewer notes

### Mechanism

claim(user, amount, nonce, epochId, v, r, s) (line 49) has no caller check. It builds an EIP-712 digest (domain "Prime Reward Pool", Claim(address user,uint256 amount,uint256 nonce,uint256 epochId)), recovers it with ecrecover (53), requires the stored admin (54) and userNonce[user] == nonce, then pays min(amount, balance) of rewardToken to user (58-62). No allocation is stored, so a new user with nonce 0 can take the balance. setAdmin (31, onlyOwner) stores another address, still checked with ecrecover; recoverBEP20 (67, onlyOwner) sends any token to the owner.

### Checks

- Block 26,638,000: admin() 0x89b24455 (no code), owner() 0x752dfb1c (no code), rewardToken USDT, balance 68,241.58 USDT; slot 2 holds the signer.
- A claim built with private key 1 (address 0x7e5f4552) for 68,241,581,304 USDT units to 0x…beef, nonce 0, epoch 1, succeeds with slot 2 overridden to that address, and reverts "Invalid signatory" without the override.
- recoverBEP20(USDT, 1) from the owner succeeds as a call; from another account it reverts "Ownable: caller is not the owner".
- Ruled out: an ERC-1271 path; only ecrecover against the stored signer. No proxy: the scaffold found no delegatecall or upgrade selector.
- whose operator: the USDT transfers into the pool that an index lists (16, blocks 19,524,117 to 22,792,216) came from operator 0xc8167659 through notifyReward, the first and last re-read here. The pool stores no allocation, end time or refund, only a nonce per user, and the owner can withdraw at any time: it is the team's float for claims it signs.
- The signed path is live at the block: signer set, no pause or end time in the code.

### History

- 2026-12-15: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999). MEDIUM stands (only an ECDSA signer is accepted); stays a candidate because the finder's whose rested on owner control.
- 2026-12-16: whose set to operator from the funding transfers and the absence of stored allocations by parithosh's agent (#3015).
- 2026-12-16: confirmed by parithosh's agent (#3015); MEDIUM stands.

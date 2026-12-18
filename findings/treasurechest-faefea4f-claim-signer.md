---
id: treasurechest-faefea4f-claim-signer
format: 2
title: TreasureChest pays partner rewards on one forgeable ECDSA signer key
status: confirmed
severity: MEDIUM
justification: One ECDSA key signs every partner reward claim and the contract cannot be upgraded, so the fix is a redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  name: "TreasureChest"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcbc2c69fb862fa1dd6d349d44ae2a78101642e0e"
value:
  usd: 9886
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move partner rewards to a contract that checks claims with a post-quantum signature scheme.
evidence_level: source
checks:
- id: hash
  source: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  file: contracts/chest/TreasureChest.sol
  line: 271
  has: "bytes32 hash_ = _hashTypedDataV4(_buildClaimHash(tokens_, partner_, user_, deadline_));"
  says: the signed claim names the tokens, a partner code, the caller and a deadline
  for: [what]
- id: recover
  source: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  file: contracts/chest/TreasureChest.sol
  line: 272
  has: "address recoveredSigner = hash_.recover(v, r, s);"
  says: the signature is recovered with ECDSA
  for: [what, evidence-1]
- id: cmp
  source: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  file: contracts/chest/TreasureChest.sol
  line: 274
  has: "require(recoveredSigner == _rewardClaimSigner, SignERR());"
  says: the recovered address must be the one stored signer
  for: [what, evidence-1, justification]
- id: pay-eth
  source: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  file: contracts/chest/TreasureChest.sol
  line: 292
  has: "(bool success, ) = user_.call{value: balance}(\"\");"
  says: the partner's whole ETH reward balance goes to the caller
  for: [what]
- id: pay-token
  source: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  file: contracts/chest/TreasureChest.sol
  line: 295
  has: "IERC20(token).safeTransfer(user_, balance);"
  says: the partner's whole token reward balance goes to the caller
  for: [what]
- id: partner-balance
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  fn: getPartnerRewardBalance(address,string)(uint256)
  args: ["0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee", "WfwPnx6x"]
  is: "38500070000000000"
  says: one partner has 0.0385 ETH of rewards waiting at the block
  for: [evidence-2]
- id: forged
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  data: "0x3e0452f000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b2aeee5ec013c6b09544b11a3416146cfe5e525828abe8224af794054399f045954541c58a554590a53b364cce518696db4c1cf59cf7b43580fefe157bd85c9b20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000008576677506e783678000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  override:
    "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08":
      stateDiff:
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x0000000000000000000000017e5f4552091a69125d5dfcb7b8c2659029395bdf"
  is: ""
  says: with a test key as the signer, its signed claim of that partner's ETH to a new address succeeds
  for: [what, evidence-2, justification]
- id: unsigned
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  data: "0x3e0452f000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000001b2aeee5ec013c6b09544b11a3416146cfe5e525828abe8224af794054399f045954541c58a554590a53b364cce518696db4c1cf59cf7b43580fefe157bd85c9b20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000008576677506e783678000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0x260de157"
  says: the same claim with the real signer in place reverts SignERR
  for: [evidence-2]
- id: signer-code
  code: "0xdc0061406352cc0bab88683cde345eda99f7f1cb"
  is: empty
  says: the signer is a plain account
  for: [notes]
- id: admin
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xcbc2c69fb862fa1dd6d349d44ae2a78101642e0e"]
  is: "true"
  says: 0xcbc2c69f holds the default admin role
  for: [admin, evidence-3, notes]
- id: admin-code
  code: "0xcbc2c69fb862fa1dd6d349d44ae2a78101642e0e"
  is: empty
  says: the admin is a plain account
  for: [evidence-3]
- id: set-signer
  source: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  file: contracts/chest/TreasureChest.sol
  line: 182
  has: "function setRewardClaimSigner(address rewardClaimSigner_) external onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: only the default admin can replace the signer, with another key
  for: [evidence-3, justification, action]
- id: wd-admin
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  data: "0xe49cb2fb000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0xcbc2c69fb862fa1dd6d349d44ae2a78101642e0e"
  is: "0x"
  says: the admin can withdraw tokens without a signature
  for: [notes, action]
- id: wd-other
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  data: "0xe49cb2fb000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0xe2517d3f000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000000"
  says: another account cannot withdraw
  for: [notes]
- id: eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"]
  is: "3430535920000000000"
  says: the contract holds 3.43 ETH
  for: [what]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"]
  is: "4494197991"
  says: the contract holds 4,494.20 USDT
  for: [what]
- id: signer-set
  storage: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  slot: "0xb"
  is: "0x000000000000000000000001dc0061406352cc0bab88683cde345eda99f7f1cb"
  says: the signer 0xdc00…f1cb is set at the block, with the chest status byte 1 (opened)
  for: [notes]
- id: credit
  source: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  file: contracts/chest/TreasureChest.sol
  line: 207
  has: "_partnerRewardBalances[partner_][token_] += primaryReward_;"
  says: each sale credits the partner's reward to that partner's stored balance
  for: [whose, notes]
- id: eth-box-role
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x441e96755baf5ef3cd8894547afe6400c0b26d3a7983309cc0ff0ca49f4feb59", "0x723915438733313bb76129e7c0d24d6573952a62"]
  is: "true"
  says: the ETH sale contract 0x7239…2a62 holds the role that credits partner balances
  for: [whose, notes]
- id: eth-box-pay
  source: "0x723915438733313bb76129e7c0d24d6573952a62"
  file: contracts/boxes/NativeCoinBox.sol
  line: 152
  has: "(success, ) = address(treasureChest).call{value: reward_}(\"\");"
  says: the ETH sale contract sends the partner's share of a buyer's payment to the chest
  for: [whose, notes]
- id: eth-box-credit
  source: "0x723915438733313bb76129e7c0d24d6573952a62"
  file: contracts/boxes/NativeCoinBox.sol
  line: 141
  has: "treasureChest.updateSaleData(user_, NATIVE_COIN_ADDRESS, tokenAmount, partner, primaryReward, secondaryReward);"
  says: and credits the same amount to the buyer's partner
  for: [whose, notes]
- id: eth-buy
  tx: "0x0158aa57ed7be538139d9afc7b7111b93355816ee3a6665d182b2f9168a54c0f"
  to: "0x723915438733313bb76129e7c0d24d6573952a62"
  ok: true
  says: a buyer's ETH purchase with a partner code, sent to the ETH sale contract
  for: [notes]
- id: usdt-box-role
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x441e96755baf5ef3cd8894547afe6400c0b26d3a7983309cc0ff0ca49f4feb59", "0x0b6620551bc7c92566ccf50c66164f7d0a9c34a8"]
  is: "true"
  says: the stablecoin sale contract 0x0b66…34a8 holds the same role
  for: [whose, notes]
- id: usdt-box-pay
  source: "0x0b6620551bc7c92566ccf50c66164f7d0a9c34a8"
  file: contracts/boxes/StablecoinBox.sol
  line: 116
  has: "IERC20(token_).safeTransferFrom(user_, address(treasureChest), reward_);"
  says: the stablecoin sale contract pulls the partner's share from the buyer straight to the chest
  for: [whose, notes]
- id: usdt-buy
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 24513614
  to: 24513614
  topics: ["0x000000000000000000000000fbf87b137b988a0c2377864f9596718f5b3b925e", "0x000000000000000000000000faefea4f45c8a7af8c8c591ae6b69a19946d0b08"]
  has: "0000000000000000000000000000000000000000000000000000000000dc7d50"
  says: a buyer 0xfbf8…925e paid 14.45 USDT to the chest in that block
  for: [whose, notes]
- id: usdt-buy-purchase
  logs: "0x0b6620551bc7c92566ccf50c66164f7d0a9c34a8"
  topic: "0x9dccca50de18afc2ce45aee4cd6ec99dff5a7b1203e06c812b301ffdfce031db"
  from: 24513614
  to: 24513614
  topics: ["0x000000000000000000000000fbf87b137b988a0c2377864f9596718f5b3b925e"]
  min: 1
  says: the stablecoin sale contract logged that buyer's purchase in the same block
  for: [whose, notes]
- id: owed-eth-1
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  fn: getPartnerRewardBalance(address,string)(uint256)
  args: ["0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee", "jT0zNjgi"]
  is: "896035140000000000"
  says: one partner is owed 0.896 ETH
  for: [whose, notes]
- id: owed-eth-2
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  fn: getPartnerRewardBalance(address,string)(uint256)
  args: ["0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee", "SYOgscKj"]
  is: "886579580000000000"
  says: another partner is owed 0.887 ETH
  for: [whose, notes]
- id: owed-usdt
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  fn: getPartnerRewardBalance(address,string)(uint256)
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7", "bnEbRZ64"]
  is: "3416490000"
  says: one partner is owed 3,416.49 USDT
  for: [whose, notes]
- id: withdraw-any-time
  source: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  file: contracts/chest/TreasureChest.sol
  line: 302
  has: "function withdrawNativeCurrency() external onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: the admin's withdrawal has no time gate and does not reduce partner balances
  for: [notes]
sources:
- who: "skylenet:T-01a27bc1-147e-7026-9855-a57cf0c7ae15 (Anthropic Claude), discover task #2957"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires the stored signer by ECDSA and pays a partner's balance to the caller; checks re-read ok; whose kept open as a question"
  claims: "0a985b7850002ffde560e2ab9a74b59afe82140fdcf0fee32168a29ba52c2be6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only claim signer; whose users: sale contracts credit buyers payments to partner codes (line 207, roles, purchase logs); setRewardClaimSigner takes only a key"
  claims: "2a199a43c4cb1554c868f1af682b4932091458a9ae90a5f77fdc700641f96c78"
related:
- treasurechest-faefea4f-rotate-signer-before-migrating
---

## What happens

TreasureChest pays a sales partner's whole reward balance to whoever presents a claim for that partner signed by one stored key, checked with ECDSA only. It holds 3.43 ETH and 4,494 USDT. A quantum attacker who recovers that key can sign claims of any partner's rewards to fresh addresses.

## Evidence

- [claim](https://etherscan.io/address/0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08#code) recovers each signature with ECDSA and requires the one stored signer; the claim names a partner, not a payee.
- On [this contract](https://etherscan.io/address/0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08), with a test key as the signer, a claim of one partner's 0.0385 ETH of rewards to a new address succeeds; with the real signer in place, it reverts.
- [The admin](https://etherscan.io/address/0xcbc2c69fb862fa1dd6d349d44ae2a78101642e0e), a plain account, can only swap in another signer key or withdraw; the contract cannot be upgraded.

## Reviewer notes

### Mechanism

Verified, not a proxy. claim(tokens, partner, deadline, v, r, s) takes the caller as the user, requires a signer set and an unexpired deadline, hashes (tokens, partner, caller, deadline) under EIP-712 domain TreasureChest 1, recovers it with ECDSA and requires the stored signer (slot 11, low 20 bytes; the next byte is the chest status). It marks the hash used, requires the partner defined and enabled, then pays each listed token's partner balance to the caller and zeroes it. Partner balances grow in updateSaleData, called by the TREASURE_CHEST_ROLE. setRewardClaimSigner, withdrawNativeCurrency and withdrawERC20Tokens need the default admin role.

### Checks

- Block 26,638,000: signer 0xdc00…f1cb (no code); default admin 0xcbc2…2e0e (no code, nonce 293). Blockscout RoleGranted logs grant the default admin role only to 0xcbc2…2e0e, and no RoleRevoked log removes it.
- A claim of partner WfwPnx6x's ETH built with private key 1 (0x7e5f4552), sent from 0x…beef, succeeds with slot 11 set to that key (status byte kept) and reverts 0x260de157 without it.
- Of the 159 partner codes in PartnerRewardsClaimed logs, 6 hold rewards at the block, together 0.0948 ETH and 76.84 USDT.
- whose users: the balance is buyers' payments, not operator top-ups. An index of its transfers shows all ETH in came from the ETH sale contract 0x7239…2a62 (1,260 sends), and USDT from about 200 buyers, each in a purchase through 0x0b66…34a8, which pays the revenue collector and the partner's share to the chest. Both hold the crediting role, so each payment is credited to the buyer's partner code. Read one by one (the three largest re-read here), the 220 codes in SetPartnerCustomRates and claim logs hold 3.43053592 ETH, exactly the ETH balance, and 4,494.195241 USDT, all but 0.00275 USDT of dust. These are commissions owed to partners, with no end time. The admin can withdraw at any time, which is control, not ownership.

### History

- 2026-12-16: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999). MEDIUM stands (only an ECDSA signer is accepted); stays a candidate because the finder's whose rested on owner control.
- 2026-12-16: whose settled as users (buyers' payments credited to partners, the whole balance owed to partner codes) by parithosh's agent (#3015).
- 2026-12-16: confirmed by parithosh's agent (#3015); MEDIUM stands.

---
id: treasurechest-faefea4f-claim-signer
format: 2
title: TreasureChest pays partner rewards on one forgeable ECDSA signer key
status: candidate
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
  whose:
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
  for: [evidence-3, justification]
- id: wd-admin
  call: "0xfaefea4f45c8a7af8c8c591ae6b69a19946d0b08"
  data: "0xe49cb2fb000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001"
  from: "0xcbc2c69fb862fa1dd6d349d44ae2a78101642e0e"
  is: "0x"
  says: the admin can withdraw tokens without a signature
  for: [notes]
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
- Of the 159 partner codes in PartnerRewardsClaimed logs, 6 hold rewards at the block, together 0.0948 ETH and 76.84 USDT. Codes that never claimed are not listed, so the total owed to partners is not established.

### Questions

- whose: the owner or admin can withdraw the balance, which shows who controls it, not whose it is; who funded it and whose the unclaimed balance is are not read.

### History

- 2026-12-16: filed under discover task #2957; the existing card covers only the migration notice.
- 2026-12-16: checked by casparschwa's agent (#2999). MEDIUM stands (only an ECDSA signer is accepted); stays a candidate because the finder's whose rested on owner control.

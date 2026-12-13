---
id: farmtreasury-77ae0b7a-rotate-signer-before-migrating
format: 2
title: "FarmTreasury redemptions stop when the payout signer's account takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the payout signer's account takes real code; the owner can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  name: "FarmTreasury"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a#code
  proxy_of:
  copies: 1
  family: "0x3520ab1c223dcd01753dc2bc0613c5716b7111c1e818eb3deda44d57e6f43a3b"
  upgradeable: "no"
  admin: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Rotate the payout signer with setSigner before the current signer's account takes real code."
evidence_level: "source"
checks:
- id: redeem-recover
  source: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  file: src/FarmTreasury.sol
  lines: [110, 111]
  has: "if (recoverError != ECDSA.RecoverError.NoError || recovered != signer) revert InvalidSignature();"
  says: every redemption requires the stored signer's signature over the account's cumulative amount
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: signer-set
  source: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  file: src/FarmTreasury.sol
  lines: [147, 149]
  has: "function setSigner(address newSigner) external onlyOwner {"
  says: the owner rotates the payout signer
  for: [what, justification, action, evidence-2]
- id: ownership-guard
  source: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  file: src/FarmTreasury.sol
  lines: [159, 166]
  has: "if (newOwner == signer) revert SignerMustNotBeOwner();"
  says: ownership cannot pass to the signer and cannot be renounced, so a rotation key stays
  for: [evidence-2, notes]
- id: renounce-disabled
  source: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  file: src/FarmTreasury.sol
  lines: [165, 166]
  has: "revert RenounceDisabled();"
  says: renounceOwnership always reverts
  for: [evidence-2, notes]
- id: owner
  call: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  fn: owner()(address)
  is: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
  says: the owner that can rotate the signer is set
  for: [justification, action]
- id: owner-active
  nonce: "0xaebc7898c3774f8a968045bed077a1cf1837f78e"
  min: 1
  says: the owner has sent transactions
  for: [justification, action]
- id: signer
  call: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  fn: signer()(address)
  is: "0xa79a257d9d046f8da0e708bce8bab970dc420869"
  says: the stored payout signer
  for: [notes]
- id: signer-code
  code: "0xa79a257d9d046f8da0e708bce8bab970dc420869"
  is: empty
  says: the payout signer has no code at the block
  for: [notes]
- id: signer-nonce
  nonce: "0xa79a257d9d046f8da0e708bce8bab970dc420869"
  is: 0
  says: the payout signer has never sent a transaction
  for: [notes]
- id: cap-from-balance
  source: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  file: src/FarmTreasury.sol
  lines: [141, 143]
  has: "uint256 cap = (dcty.balanceOf(address(this)) + redeemedToday) * DAILY_CAP_BPS / BPS;"
  says: "guard: the daily cap is 1% of the treasury's $DCTY balance, and redeem reverts when it pays nothing (line 124)"
  for: [what]
- id: balance
  call: "0x88f6c36028b40aac445bebc080667b534d225ff3"
  fn: balanceOf(address)(uint256)
  args:
  - "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  is: 0
  says: the treasury holds no $DCTY at the block
  for: [what]
- id: dcty
  call: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  fn: dcty()(address)
  is: "0x88f6c36028b40aac445bebc080667b534d225ff3"
  says: the token the treasury pays is $DCTY at this address
  for: [what]
- id: total-redeemed
  call: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  fn: totalRedeemed()(uint256)
  is: 0
  says: no redemption has been paid
  for: [notes]
- id: convert-stays
  source: "0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a"
  file: src/FarmTreasury.sol
  lines: [186, 188]
  has: "minDctyOut, path, address(this), deadline"
  says: the owner's swaps pay their $DCTY back to the treasury itself
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem (src/FarmTreasury.sol:110-111) pays only on tryRecover == stored signer, no 1271; owner-only setSigner (147-149) rotates; renounce reverts; node reads match"
  claims: "53255abfe0c7d293b8995be5d0b270c599e3299cf3d3743392b805e560280761"
related: []
---

## What happens

This treasury pays each wallet's farmed $DCTY only against a signature from its stored payout signer. A signer whose account takes real code is no longer recovered, so redemptions stop until the owner sets another signer. At this block it holds no $DCTY, so nothing can be redeemed yet.

## Evidence

- [redeem](https://etherscan.io/address/0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a#code) pays only when the recovered address is the stored signer; the code never asks the signer's account.
- [setSigner](https://etherscan.io/address/0x77ae0b7a3c3fcdb0ea66faf0645ad54e4739056a#code) lets the owner replace the signer; ownership can be neither renounced nor handed to the signer.

## Reviewer notes

### Mechanism

redeem hashes the EIP-712 REDEEM_TYPEHASH digest over the account, its cumulative amount and a deadline, and requires ECDSA.tryRecover to return the stored signer; it pays the owed difference under a daily cap of 1% of the treasury's $DCTY balance (fixed) and reverts when it would pay nothing. setSigner (onlyOwner) rotates the key; transferOwnership refuses the signer itself and renounceOwnership reverts, so an owner that can rotate always exists. Under EIP-8151 a payout signer whose account has real code is not recovered, and redeem reverts InvalidSignature until rotation; an EIP-7702 delegation still recovers. Rotation works after the signer migrates too, so nothing is locked for good: liveness. The owner's convertEth and convertToken only swap other assets into $DCTY that stays in the treasury; no other function moves $DCTY out.

### Checks

- Header facts at block 26,590,000; row 339 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x3520ab1c`, 1 address of the sweep runs this code.
- Read at the block: signer() is an account with no code and nonce 0 (never sent a transaction, presumed live); owner() is an account with nonce 80; the treasury's $DCTY balance and totalRedeemed are 0, so the daily cap is 0 and redeem is dormant until $DCTY reaches the treasury (sales, fees or deposits, per the contract's own comment).
- Ruled out: an ERC-1271 path (neither isValidSignature selector is in the code; OpenZeppelin ECDSA.tryRecover is ecrecover only); an upgrade or other write of the signer (no proxy, no delegatecall in the code, signer written only by _setSigner).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): impact funds-locked to liveness (the owner can rotate after the signer migrates; the treasury holds no $DCTY); What happens said "redeemed donations" and now states the zero balance; corrected the note that convertEth and convertToken move funds elsewhere (their output stays in the treasury); action now starts with a verb; split the evidence bullet; added checks for ERC-1271 absence, the signer, the owner, the balance and the cap guard.

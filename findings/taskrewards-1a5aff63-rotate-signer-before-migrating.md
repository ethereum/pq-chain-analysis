---
id: taskrewards-1a5aff63-rotate-signer-before-migrating
format: 2
title: Reward vouchers stop working if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code, and the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a5aff63c63972131badb33494a24c49006faac6'
  name: TaskRewards
  code: verified
  code_url: https://etherscan.io/address/0x1a5aff63c63972131badb33494a24c49006faac6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb49577e2c38599caf7df9f86758f6e58c39911dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before the signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1a5aff63c63972131badb33494a24c49006faac6'
  file: contracts/rewards.sol
  lines:
  - 183
  - 188
  has: ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(hash), v, r, s)
  says: the voucher must recover with ECDSA to signerWallet, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: redeem
  source: '0x1a5aff63c63972131badb33494a24c49006faac6'
  file: contracts/rewards.sol
  lines:
  - 112
  - 115
  has: tomiToken.safeTransferFrom(rewardWallet, msg.sender, amount);
  says: redeemTokens verifies the voucher, then pulls the tokens from the reward wallet to the caller
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x1a5aff63c63972131badb33494a24c49006faac6'
  file: contracts/rewards.sol
  lines:
  - 159
  - 168
  has: signerWallet = newSigner;
  says: updateSignerAddress, callable by the owner, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x1a5aff63c63972131badb33494a24c49006faac6'
  slot: '0x3'
  is: '0x00000000000000000000000016d0891c4e05bffb1f3247ab9d2a36160c409bab'
  says: the stored signer is set
  for:
  - what
- id: signercode
  code: '0x16d0891c4e05bffb1f3247ab9d2a36160c409bab'
  is: empty
  says: the signer has no code at the block, so it signs today
  for:
  - notes
- id: owner
  call: '0x1a5aff63c63972131badb33494a24c49006faac6'
  fn: owner()(address)
  is: '0xb49577e2c38599caf7df9f86758f6e58c39911dc'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xb49577e2c38599caf7df9f86758f6e58c39911dc'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xb49577e2c38599caf7df9f86758f6e58c39911dc'
  is: 8
  says: the owner has sent transactions
  for:
  - notes
- id: token
  call: '0x4385328cc4d643ca98dfea734360c0f596c83449'
  fn: symbol()(string)
  is: TOMI
  says: the reward token is TOMI
  for:
  - what
- id: rewardwallet
  call: '0x1a5aff63c63972131badb33494a24c49006faac6'
  fn: rewardWallet()(address)
  is: '0xb2c52e7bf6dd149d803ebf1eb47fa2ccfa5737b7'
  says: the wallet the rewards are paid from
  for:
  - evidence-3
  - what
- id: allowance
  call: '0x4385328cc4d643ca98dfea734360c0f596c83449'
  fn: allowance(address,address)(uint256)
  args:
  - '0xb2c52e7bf6dd149d803ebf1eb47fa2ccfa5737b7'
  - '0x1a5aff63c63972131badb33494a24c49006faac6'
  is: 0
  says: the reward wallet allows this contract no TOMI at the block
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a5aff63c63972131badb33494a24c49006faac6'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: tomiheld
  call: '0x4385328cc4d643ca98dfea734360c0f596c83449'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a5aff63c63972131badb33494a24c49006faac6'
  is: 0
  says: the contract holds no TOMI
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1a5aff63, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TaskRewards pays TOMI only on vouchers signed by one stored ECDSA signer key, with no ERC-1271
    path; the owner (a live account without code) replaces the key with updateSignerAddress. PQ-17 migration notice,
    re-rated LOW to INFORMATIONAL. Dormant at the block: the reward wallet allows the contract 0 TOMI, so redemptions
    fail until it approves again or the owner sets a new reward wallet. The refuter agreed on every part; no corrections.'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemTokens requires ECDSA.recover to equal the stored signerWallet (rewards.sol:183-188), which the owner, an account without code, can replace with updateSignerAddress (rewards.sol:159-168)."
  claims: "78c531e03ca74a6dbb2594c58b8e579995bdff87c6b664e7e552431c140b919a"
related: []
---

## What happens

TaskRewards pays TOMI from a reward wallet for a voucher that recovers, with ECDSA, to one stored signer. If the signer takes real code, vouchers are refused until the owner sets a new one; an EIP-7702 delegation keeps working. Today redemptions fail anyway: the reward wallet allows it no tokens.

## Evidence

- [redeemTokens](https://etherscan.io/address/0x1a5aff63c63972131badb33494a24c49006faac6#code) checks the voucher against the stored signer with ECDSA, then pays from the reward wallet.
- The [owner](https://etherscan.io/address/0xb49577e2c38599caf7df9f86758f6e58c39911dc), an account without code, can replace the signer with updateSignerAddress.
- The [reward wallet](https://etherscan.io/address/0xb2c52e7bf6dd149d803ebf1eb47fa2ccfa5737b7) allows this contract 0 tomi tokens.

## Reviewer notes

### Mechanism

redeemTokens (rewards.sol lines 99-117) checks the caller's cooldown, then _verifySignature (lines 171-190) hashes (caller, amount, time), refuses a used hash, and requires ECDSA.recover of the eth-signed hash to equal signerWallet (storage slot 3). On success it records the redemption and calls tomiToken.safeTransferFrom(rewardWallet, caller, amount). updateSignerAddress (lines 159-168, onlyOwner) replaces signerWallet. updateRewardWallet (lines 140-155, onlyOwner) replaces the paying wallet. At the block the signer is 0x16d0891c4e05bffb1f3247ab9d2a36160c409bab, an account without code and with nonce 0; the owner 0xb495...11dc has no code and nonce 8; the reward wallet 0xb2c5...37b7 holds about 5,180.81 TOMI but its allowance to this contract is 0, so redemptions revert until it approves again or the owner sets a wallet that does.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature only compares ECDSA.recover with signerWallet (lines 183-188).
- Ruled out: a rated voucher finding: the owner can already void every outstanding voucher without migrating, by replacing the signer or the reward wallet, and the reward wallet can withdraw its allowance (it is 0 at the block).
- Ruled out: a user-side effect: the redeemer is msg.sender and signs nothing, so a redeemer whose account takes real code still redeems.
- Ruled out: funds at this address: it holds 0 ETH and 0 TOMI; tokens are pulled from the reward wallet at redemption.
- Ruled out: a gas fault: the recovery goes through OpenZeppelin ECDSA, which forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

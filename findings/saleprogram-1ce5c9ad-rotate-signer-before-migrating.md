---
id: saleprogram-1ce5c9ad-rotate-signer-before-migrating
format: 2
title: Referral reward claims stop if the claim signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the claim signer's account takes real code; the admin can name a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ce5c9ad99000409e686218176ea4b49d7d6bc50'
  name: SaleProgram
  code: verified
  code_url: https://etherscan.io/address/0x1ce5c9ad99000409e686218176ea4b49d7d6bc50#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Name a new reward signer with designateRewardClaimer before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x1ce5c9ad99000409e686218176ea4b49d7d6bc50'
  file: contracts/SaleProgram/SaleProgram.sol
  line: 202
  has: address recoveredSigner = hash_.recover(v, r, s);
  says: claimBalances recovers the claim signature with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x1ce5c9ad99000409e686218176ea4b49d7d6bc50'
  file: contracts/SaleProgram/SaleProgram.sol
  line: 206
  has: require(recoveredSigner == _rewardClaimAuthority, InvalidSignatureError());
  says: the recovered address must equal the stored reward signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1ce5c9ad99000409e686218176ea4b49d7d6bc50'
  file: contracts/SaleProgram/SaleProgram.sol
  lines:
  - 142
  - 146
  has: function designateRewardClaimer(address claimer_) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin sets a new reward signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x1ce5c9ad99000409e686218176ea4b49d7d6bc50'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2f6fedbc5560ed132c2ecdeee53770eea1b99b8e'
  is: true
  says: 0x2f6fedbc holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminnonce
  nonce: '0x2f6fedbc5560ed132c2ecdeee53770eea1b99b8e'
  min: 27
  says: the admin account has sent transactions, so its key is live
  for:
  - what
- id: slot9
  storage: '0x1ce5c9ad99000409e686218176ea4b49d7d6bc50'
  slot: '0x9'
  is: '0x000000000000000000000001138970fe7050d429432e5d3680d409efcfa03986'
  says: the reward signer is 0x138970fe and the sale status packed beside it is 1, Opened
  for:
  - what
- id: signercode
  code: '0x138970fe7050d429432e5d3680d409efcfa03986'
  is: empty
  says: the reward signer's account has no code at the block
  for:
  - what
- id: status
  call: '0x1ce5c9ad99000409e686218176ea4b49d7d6bc50'
  fn: getStatus()(uint8)
  is: 1
  says: the sale system is Opened at the block
  for:
  - what
- id: no1271
  selector: '0x1ce5c9ad99000409e686218176ea4b49d7d6bc50'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - what
- id: sweep
  source: '0x1ce5c9ad99000409e686218176ea4b49d7d6bc50'
  file: contracts/SaleProgram/SaleProgram.sol
  lines:
  - 254
  - 265
  has: function withdrawTokenBalance(address token_, uint256 amount_) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin can withdraw the ETH and any token the contract holds
  for:
  - what
- id: sold
  call: '0x1ce5c9ad99000409e686218176ea4b49d7d6bc50'
  fn: getTotalSold()(uint256)
  is: 265402540780310000000000
  says: the contract has recorded sales, so it has been used
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-1ce5c9ad, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SaleProgram: referral reward claims need an ECDSA signature of one stored signer (slot 9, no code,
    never sent a transaction), no ERC-1271; the live default admin can replace it with designateRewardClaimer, and
    its sweep functions mean nothing locks. Migration notice, PQ-17, INFORMATIONAL (re-rated from the study''s LOW).
    Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimBalances recovers via ECDSA and requires _rewardClaimAuthority (lines 202, 206); designateRewardClaimer (142) under live admin; slot 9 signer set, no code: path live"
  claims: "beda408083b8699309480197f706f73fb90be7c8235a007d2fb1d65e5d8959ed"
related: []
---

## What happens

This sale contract pays referral rewards to a user only with a claim signed by one stored reward signer, recovered with ECDSA. If that signer's account takes real code, claims fail; an EIP-7702 delegation keeps working. The sale is open and the admin can replace the signer.

## Evidence

- [claimBalances](https://etherscan.io/address/0x1ce5c9ad99000409e686218176ea4b49d7d6bc50#code) recovers the signature with ECDSA and requires it to match the stored reward signer.
- [designateRewardClaimer](https://etherscan.io/address/0x1ce5c9ad99000409e686218176ea4b49d7d6bc50#code) lets the default admin replace the reward signer.

## Reviewer notes

### Mechanism

claimBalances (SaleProgram.sol, lines 196-230) builds an EIP-712 hash of the tokens, referral codes, caller and deadline, recovers it with OpenZeppelin ECDSA (line 202) and requires the result to equal _rewardClaimAuthority (line 206); it then pays the caller the recorded referral balances in ETH or tokens. verifyProceedSignature (lines 244-252) checks the same signer but only marks the hash used. _rewardClaimAuthority sits in slot 9 with the sale status: at the block it is 0x138970fe7050d429432e5d3680d409efcfa03986, an account with no code and nonce 0 (presumed live), and the status is Opened. designateRewardClaimer (lines 142-146) replaces it under DEFAULT_ADMIN_ROLE, held by 0x2f6fedbc5560ed132c2ecdeee53770eea1b99b8e (an account with no code, nonce 27), which is also the treasury. The admin can also sweep ETH and tokens with withdrawEtherBalance and withdrawTokenBalance (lines 254-265), so nothing is locked if claims stop.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature selector and claimBalances compares only the recovered address (lines 202-206).
- Ruled out: a rated rechecked signature: a claim voucher is issued on demand with a deadline and the balances stay recorded, so a new signer can sign again after rotation.
- Ruled out: an unused implementation: no proxy or copy runs this code in the study's tables, the address is not a proxy, and getTotalSold is nonzero at the block.
- Ruled out: the key unset or already code: slot 9 holds a nonzero signer whose account has no code at the block.
- Ruled out: locked funds: at the block it holds 85,000 gwei of ETH and 0.221 USDC, and the admin sweep moves them out; unpriced tokens were not listed (no transfer logs read).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

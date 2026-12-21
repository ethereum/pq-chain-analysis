---
id: biga-04d8f280-rotate-signer-before-migrating
format: 2
title: BIGA's validator must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the validator's account moves to real code, and the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04d8f2809a54eee98743661db272c51fcbd58d8c'
  name: BIGA
  code: verified
  code_url: https://etherscan.io/address/0x127bcf662fa75741bbccaa57d5e5a5fa776ff33c#code
  proxy_of: '0x127bcf662fa75741bbccaa57d5e5a5fa776ff33c'
  copies: 6
  family: 0b7b293f6378f1f77db86e2902a3ffe5
  upgradeable: 'yes'
  admin: '0x19dff5dbbab1c0da24f01c2779c687142156387f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the validator key with setValidator before moving the validator's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x127bcf662fa75741bbccaa57d5e5a5fa776ff33c'
  file: contracts/utils/VerifySignature.sol
  lines:
  - 17
  - 18
  has: require(signer == validator, errorMsg);
  says: the signature is recovered with ECDSA and must equal the validator passed in
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0x127bcf662fa75741bbccaa57d5e5a5fa776ff33c'
  file: contracts/BIGA.sol
  line: 267
  has: data.verifySignature(_signature, validator, "GB04");
  says: withdraw data is checked against the stored validator
  for:
  - evidence-1
  - what
- id: setter
  source: '0x127bcf662fa75741bbccaa57d5e5a5fa776ff33c'
  file: contracts/BIGA.sol
  lines:
  - 90
  - 96
  has: function setValidator(address _validator) external onlyOwner {
  says: the owner can replace the validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setlimit
  source: '0x127bcf662fa75741bbccaa57d5e5a5fa776ff33c'
  file: contracts/BIGA.sol
  lines:
  - 102
  - 110
  has: function setWithdrawalLimit(uint256 _withdrawalLimit) external onlyOwner {
  says: the owner can change the withdrawal limit
  for:
  - what
- id: limitcode
  source: '0x127bcf662fa75741bbccaa57d5e5a5fa776ff33c'
  file: contracts/BIGA.sol
  lines:
  - 235
  - 236
  has: ': (withdrawalLimit * (_contractAssetBalance(_token))) / 1e4;'
  says: the amount that can be withdrawn is the limit times the balance
  for:
  - what
- id: deposit
  source: '0x127bcf662fa75741bbccaa57d5e5a5fa776ff33c'
  file: contracts/BIGA.sol
  line: 173
  has: IERC20(_tokenIn).safeTransferFrom(user, address(this), _amountIn);
  says: users deposit their tokens into the contract
  for:
  - whose
- id: payout
  source: '0x127bcf662fa75741bbccaa57d5e5a5fa776ff33c'
  file: contracts/BIGA.sol
  line: 222
  has: IERC20(_tokenOut).safeTransfer(user, _amountOut);
  says: withdrawals pay the calling user
  for:
  - whose
- id: validator
  call: '0x04d8f2809a54eee98743661db272c51fcbd58d8c'
  fn: validator()(address)
  is: '0x21cfda1f06ee4294cac87253d162375f05709c26'
  says: the stored validator at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x04d8f2809a54eee98743661db272c51fcbd58d8c'
  fn: owner()(address)
  is: '0x21cfda1f06ee4294cac87253d162375f05709c26'
  says: the owner is the same account as the validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x21cfda1f06ee4294cac87253d162375f05709c26'
  is: empty
  says: the validator and owner account has no code
  for:
  - notes
- id: ownernonce
  nonce: '0x21cfda1f06ee4294cac87253d162375f05709c26'
  is: 32
  says: the owner account has sent 32 transactions, a live key
  for:
  - justification
- id: limit
  call: '0x04d8f2809a54eee98743661db272c51fcbd58d8c'
  fn: withdrawalLimit()(uint256)
  is: 0
  says: the withdrawal limit is 0, so no withdrawal passes
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x04d8f2809a54eee98743661db272c51fcbd58d8c'
  is: 0
  says: the proxy holds no ETH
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
- who: r-04d8f280, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BIGA withdrawals pay only on an ECDSA signature from one stored validator key; the owner (same
    live account, nonce 32) replaces it with setValidator. Dormant (withdrawalLimit 0, raisable by the owner). PQ-17,
    INFORMATIONAL (re-rated from LOW). Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw requires an ECDSA signature equal to the stored validator (BIGA.sol:267, VerifySignature.sol:17-18); setValidator is onlyOwner (BIGA.sol:90); validator = owner = plain EOA at the block"
  claims: "5e33038b5450f569de5769633eddfa369cbe05ab3d4b96e061e6d11365f00313"
related: []
---

## What happens

BIGA pays out withdrawals only with an ECDSA signature from one stored validator key, the owner's own account. Withdrawals are off at this block: the limit is 0, which the owner can raise. If the validator moves its account to real code, its signatures fail until the owner sets a new key.

## Evidence

- [withdraw](https://etherscan.io/address/0x127bcf662fa75741bbccaa57d5e5a5fa776ff33c#code) recovers the signature with ECDSA and requires the stored validator.
- [setValidator](https://etherscan.io/address/0x127bcf662fa75741bbccaa57d5e5a5fa776ff33c#code) lets the owner, the same account as the validator, replace the key.

## Reviewer notes

### Mechanism

The proxy runs BIGA (VERSION 6). withdraw calls _validateWithdrawData, which hashes chainid, user, tokens, amount and nonce, and VerifySignature.verifySignature recovers the eth-signed hash with OpenZeppelin ECDSA and requires the result to equal the stored validator. setValidator (onlyOwner) replaces it. At the block the validator and the owner are the same plain account, 0x21cf...9c26 (no code, nonce 32), which also owns the ProxyAdmin. withdrawalLimit is 0, so withdrawalLimitAmount is 0 and every withdraw (amount above 0) fails with GB08; setWithdrawalLimit (onlyOwner) can raise it. The proxy holds no ETH. Since onlyOwner checks msg.sender, the owner can still call setValidator after moving its account to code.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: verifySignature only compares the ECDSA result (lines 17-18).
- Ruled out: a closed path: the withdrawal limit of 0 has an owner setter and the owner is a live account, so the path is dormant, not closed.
- Ruled out: a break with nobody migrating: the recovery goes through OpenZeppelin ECDSA with all gas forwarded, no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

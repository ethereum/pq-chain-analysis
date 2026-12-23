---
id: ygmestaking-1981f583-rotate-signer-before-migrating
format: 2
title: YGME staking stops paying YGIO if its withdraw signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the withdraw signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1981f583d723bcbe7a0b41854afadf7fc287f11c'
  name: YgmeStaking
  code: verified
  code_url: https://etherscan.io/address/0x1981f583d723bcbe7a0b41854afadf7fc287f11c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7393f2ee1ae4f239aa7534292e46c4d534beb0d4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new withdraw signer with setWithdrawSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1981f583d723bcbe7a0b41854afadf7fc287f11c'
  file: stake/stake.sol
  line: 308
  has: address signer = hash.recover(signature);
  says: the voucher signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1981f583d723bcbe7a0b41854afadf7fc287f11c'
  file: stake/stake.sol
  line: 310
  has: require(signer == withdrawSigner, "Invalid signature");
  says: the recovered address must equal the stored withdraw signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x1981f583d723bcbe7a0b41854afadf7fc287f11c'
  file: stake/stake.sol
  line: 295
  has: ygio.safeTransfer(account, amount);
  says: a valid voucher pays YGIO to the account
  for:
  - what
- id: setter
  source: '0x1981f583d723bcbe7a0b41854afadf7fc287f11c'
  file: stake/stake.sol
  lines:
  - 84
  - 86
  has: function setWithdrawSigner(address _withdrawSigner) external onlyOwner {
  says: the owner can replace the withdraw signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1981f583d723bcbe7a0b41854afadf7fc287f11c'
  fn: owner()(address)
  is: '0x7393f2ee1ae4f239aa7534292e46c4d534beb0d4'
  says: the owner that can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x7393f2ee1ae4f239aa7534292e46c4d534beb0d4'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x7393f2ee1ae4f239aa7534292e46c4d534beb0d4'
  is: 7
  says: the owner has sent transactions
  for:
  - notes
- id: signer
  call: '0x1981f583d723bcbe7a0b41854afadf7fc287f11c'
  fn: getWithdrawSigner()(address)
  from: '0x7393f2ee1ae4f239aa7534292e46c4d534beb0d4'
  is: '0x5ab85b15e0ed0009a8aa606cb07809230fc16eaa'
  says: the stored withdraw signer at the block
  for:
  - what
- id: signercode
  code: '0x5ab85b15e0ed0009a8aa606cb07809230fc16eaa'
  is: empty
  says: the withdraw signer has no code today
  for:
  - notes
- id: ygiobal
  call: '0x19c996c4e4596aadda9b7756b34bba614376fdd4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1981f583d723bcbe7a0b41854afadf7fc287f11c'
  is: '90659000000000000000000'
  says: the contract holds 90,659 YGIO
  for:
  - what
- id: ygmebal
  call: '0x1b489201d974d37ddd2faf6756106a7651914a63'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1981f583d723bcbe7a0b41854afadf7fc287f11c'
  is: '5077'
  says: the contract holds 5,077 staked YGME NFTs
  for:
  - notes
- id: paused
  call: '0x1981f583d723bcbe7a0b41854afadf7fc287f11c'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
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
- who: r-1981f583, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: YGME staking: YGIO payouts need an ECDSA voucher that recovers to the stored withdrawSigner (no
    code, never sent a transaction, presumed live), with no ERC-1271 path; unstaking the 5,077 staked NFTs needs
    no signature. Payouts stop only if that signer moves to real code: a migration notice, INFORMATIONAL, PQ-17
    (was LOW). The owner (no code, 7 transactions) replaces the signer with setWithdrawSigner first, and can already
    void any outstanding voucher, so not a rechecked signature. The contract holds 90,659 YGIO, which is not a priced
    token, so value is 0; whose stays empty. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawERC20 pays YGIO only on a voucher from withdrawSigner (stake.sol:308-310, ECDSA only); owner EOA can replace it via setWithdrawSigner (84-86); no other YGIO exit"
  claims: "ba13a9c14373e4666da2117f0c8510744f6c2efefe4416230dc86a1c714abd50"
related: []
---

## What happens

YgmeStaking pays YGIO tokens to a user only against an ECDSA voucher from one stored withdraw signer, and holds 90,659 YGIO. If that signer's account takes real code, withdrawals stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawERC20](https://etherscan.io/address/0x1981f583d723bcbe7a0b41854afadf7fc287f11c#code) recovers the voucher's signer with ECDSA and requires it to equal the stored withdrawSigner.
- [setWithdrawSigner](https://etherscan.io/address/0x1981f583d723bcbe7a0b41854afadf7fc287f11c#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

withdrawERC20 (lines 274-300) hashes the data, and _verifySignature (lines 302-311) wraps it as an eth_sign message, recovers it with OpenZeppelin ECDSA (ecrecover) and requires the result to equal withdrawSigner. The data decodes to (orderId, account, amount); the caller must be the account, the order is marked used, and YGIO is sent with safeTransfer. withdrawSigner is set in the constructor and replaced by setWithdrawSigner (lines 84-86, onlyOwner). At block 26,438,999 the signer is 0x5ab85b15e0ed0009a8aa606cb07809230fc16eaa, an account without code and with nonce 0 (presumed live); the owner is 0x7393f2ee1ae4f239aa7534292e46c4d534beb0d4, an account without code with nonce 7, and the contract is not paused (withdrawERC20 has no pause guard anyway). No other function moves YGIO, so the 90,659 YGIO it holds leave only through signed withdrawals. Staked YGME NFTs (5,077 held) leave by unStake, a direct call by the staker, or unStakeOnlyOwner; neither uses a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _verifySignature has none (lines 302-311).
- Ruled out: a rated rechecked-signature issue: the voucher is checked in the same call that pays it, and the owner can already void outstanding vouchers by replacing the signer without migrating.
- Ruled out: staked NFTs: unStake (lines 171-224) returns them on a direct call by the staker after the lock period, with no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

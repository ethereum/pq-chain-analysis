---
id: b3lapestaking-4e3ee5e7-rotate-signer-before-migrating
format: 2
title: APE staking stops paying out if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims and unstakes stop only if the signer key's account takes real code; the owner can set a new
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e3ee5e7bda77076f6976c4ed28b1464a757c4f1'
  name: B3LApeStaking
  code: verified
  code_url: https://etherscan.io/address/0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f#code
  proxy_of: '0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f'
  copies: 2
  family: 0489e2f5663273a9aa3b2339465701c6
  upgradeable: 'yes'
  admin: '0xd746fbbf10c3ac2b47c61cfdfa7485f8f20d934e'
value:
  usd: 160
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before the current signer key's account takes real code.
evidence_level: source
checks:
- id: rec-stake
  source: '0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f'
  file: src/B3LApeStaking.sol
  line: 133
  has: if (messageHash.toEthSignedMessageHash().recover(signature_) != __storage.signer) {
  says: stakeApeCoin requires an ECDSA signature of the stored signer
  for:
  - what
- id: rec-claim
  source: '0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f'
  file: src/B3LApeStaking.sol
  line: 154
  has: if (messageHash.toEthSignedMessageHash().recover(signature_) != __storage.signer) {
  says: claim requires an ECDSA signature of the stored signer
  for:
  - what
- id: rec-unstake
  source: '0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f'
  file: src/B3LApeStaking.sol
  line: 203
  has: if (messageHash.toEthSignedMessageHash().recover(signature_) != __storage.signer) {
  says: unstake requires an ECDSA signature of the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: stake-in
  source: '0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f'
  file: src/B3LApeStaking.sol
  line: 143
  has: APECOIN.transferFrom(msg.sender, address(this), __totalToStake);
  says: stakers' APE is pulled into this contract
  for:
  - what
  - whose
- id: claim-pay
  source: '0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f'
  file: src/B3LApeStaking.sol
  line: 190
  has: APECOIN.transfer(msg.sender, __totalClaim);
  says: rewards are paid from the same APE balance, beyond what stakers deposited
  for:
  - whose
- id: unstake-pay
  source: '0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f'
  file: src/B3LApeStaking.sol
  line: 237
  has: APECOIN.transfer(msg.sender, __totalUnstakeAndClaim);
  says: unstake pays the staked APE and rewards to the NFT owner
  for:
  - evidence-1
- id: setsigner
  source: '0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f'
  file: src/B3LApeStaking.sol
  lines:
  - 246
  - 248
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x4e3ee5e7bda77076f6976c4ed28b1464a757c4f1'
  fn: signer()(address)
  is: '0x05b5496d7f4787e83e798d9aafcbd27544d011c0'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signer-code
  code: '0x05b5496d7f4787e83e798d9aafcbd27544d011c0'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x4e3ee5e7bda77076f6976c4ed28b1464a757c4f1'
  fn: owner()(address)
  is: '0x2d34c1ef0c1abbd0205b68f79644566a1a318b73'
  says: the owner that can call setSigner
  for:
  - action
  - justification
  - what
- id: owner-nonce
  nonce: '0x2d34c1ef0c1abbd0205b68f79644566a1a318b73'
  min: 288
  says: the owner is a live account that has sent transactions
  for:
  - action
  - justification
- id: ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4e3ee5e7bda77076f6976c4ed28b1464a757c4f1'
  is: '1969114831945796444275'
  says: the contract holds 1,969.11 APE
  for:
  - what
- id: cap
  call: '0x4e3ee5e7bda77076f6976c4ed28b1464a757c4f1'
  fn: maxApeCoinPerB3AST()(uint256)
  is: '70000000000000000000'
  says: staking is still open up to 70 APE per NFT
  for:
  - notes
- id: impl-init
  storage: '0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the implementation was never initialized
  for:
  - notes
- id: impl-owner
  call: '0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation has no owner
  for:
  - notes
- id: emergency
  source: '0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f'
  file: src/B3LApeStaking.sol
  lines:
  - 254
  - 256
  has: APECOIN.transfer(owner(), APECOIN.balanceOf(address(this)));
  says: the owner's emergency exit pays the owner, not the stakers
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4e3ee5e7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: B3L ApeStaking proxy (verified implementation): stake, claim and unstake check one stored signer
    key (no code, never sent a tx); the live owner (288 txs) can replace it with setSigner. Open, quiet since block
    21,703,256. Holds 1,969 APE (mixed). PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: B3L ApeStaking proxy (verified implementation): stake, claim and unstake check one stored signer key (no code, never sent a tx); the live owner (288 txs) can replace it with setSigner. Open, quiet ..."
  claims: "6176173c30558f57ad72d386e63eb40d20a364ff416a20ef7a84f89bfe0b8dd7"
related: []
---

## What happens

This contract holds APE that NFT holders stake; staking, claiming and unstaking each need a signature of one stored signer key. If that key's account takes real code, claims and unstakes fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [unstake](https://etherscan.io/address/0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f#code) returns staked APE only when the signature recovers to the stored signer; the owner can replace it with setSigner.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to B3LApeStaking. stakeApeCoin (lines 99-147), claim (149-194) and unstake (196-241) hash the call's arguments, recover the signer with OpenZeppelin ECDSA from an eth_sign message and revert with ErrInvalidSignature unless it equals the signer kept in storage (lines 133, 154, 203). unstake then pays the NFT owner its staked APE and earned rewards (line 237). setSigner (246-248) is onlyOwner. At the block the signer is 0x05b5496d7f4787e83e798d9aafcbd27544d011c0, an account with no code and no sent transaction; the owner is 0x2d34c1ef0c1abbd0205b68f79644566a1a318b73, an account with no code and 288 sent transactions; the contract holds 1,969.11 APE and the cap per NFT is 70 APE, so the signed path is open. The owner's emergencyWithdraw (254-256) moves the whole balance to the owner, not to the stakers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the three signed functions compare the ECDSA result with the stored address only (lines 133, 154, 203).
- Ruled out: a closed path: the signer is set, the owner is a live account and the cap per NFT is 70 APE at the block; stakers still hold APE here.
- Ruled out: a direct path for stakers: no function returns staked APE without the signer's signature; emergencyWithdraw pays the owner only (lines 254-256).
- Ruled out: the implementation 0xfc0baff8e9b71e1fec04b86197ed3b3d7251e09f, the family's other address, is not used on its own: its initializer slot is zero and its owner and signer are unset.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

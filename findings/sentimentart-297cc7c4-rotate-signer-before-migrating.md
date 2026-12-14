---
id: sentimentart-297cc7c4-rotate-signer-before-migrating
format: 2
title: Sentiment Art's minter key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the minter signs with ECDSA; the owner can install a new minter with setMinter first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x297cc7c4e235705a850bfe8975a639d728680c69'
  name: SentimentArt
  code: verified
  code_url: https://etherscan.io/address/0x297cc7c4e235705a850bfe8975a639d728680c69#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2c2b54f8a3167a12cac640b54a6f159c19ef3d6b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Install a new minter key with setMinter before moving the minter account 0x2c2b54f8a3167a12cac640b54a6f159c19ef3d6b
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x297cc7c4e235705a850bfe8975a639d728680c69'
  file: contracts/SentimentArt.sol
  lines:
  - 70
  - 71
  has: address signer = ECDSA.recover(digest, voucher.signature);
  says: redeem recovers the voucher signer with ECDSA and requires it to be the stored minter
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x297cc7c4e235705a850bfe8975a639d728680c69'
  file: contracts/SentimentArt.sol
  line: 81
  has: '(bool sent, ) = payable(owner()).call{value: msg.value}("");'
  says: the buyer's payment goes to the owner in the same call
  for:
  - what
- id: rotate
  source: '0x297cc7c4e235705a850bfe8975a639d728680c69'
  file: contracts/SentimentArt.sol
  lines:
  - 91
  - 96
  has: function setMinter(address newMinter) external onlyOwner {
  says: the owner can replace the minter
  for:
  - action
  - evidence-2
  - justification
- id: zerosrc
  source: '0x297cc7c4e235705a850bfe8975a639d728680c69'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature, which recover turns into a revert
  for:
  - what
- id: owner
  call: '0x297cc7c4e235705a850bfe8975a639d728680c69'
  fn: owner()(address)
  is: '0x2c2b54f8a3167a12cac640b54a6f159c19ef3d6b'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minter
  call: '0x297cc7c4e235705a850bfe8975a639d728680c69'
  fn: minter()(address)
  is: '0x2c2b54f8a3167a12cac640b54a6f159c19ef3d6b'
  says: the minter at the block is the owner's account
  for:
  - action
  - evidence-2
  - what
- id: kcode
  code: '0x2c2b54f8a3167a12cac640b54a6f159c19ef3d6b'
  is: empty
  says: the owner and minter account has no code
  for:
  - evidence-2
- id: live
  call: '0x297cc7c4e235705a850bfe8975a639d728680c69'
  data: '0xe2ca66ef000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004179be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f8179800000000000000000000000000000000000000000000000000000000000022221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid voucher signature
  says: 'redeem is not paused: a wrong signature reaches the minter comparison'
  for:
  - evidence-1
  - what
- id: zero
  call: '0x297cc7c4e235705a850bfe8975a639d728680c69'
  data: '0xe2ca66ef000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000022221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers zero makes redeem revert with ECDSAInvalidSignature
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x297cc7c4e235705a850bfe8975a639d728680c69'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: nonce0
  nonce: '0x2c2b54f8a3167a12cac640b54a6f159c19ef3d6b'
  is: 9
  at: 24611999
  says: owner nonce at the deployment block
  for:
  - what
- id: nonce1
  nonce: '0x2c2b54f8a3167a12cac640b54a6f159c19ef3d6b'
  is: 9
  says: 'owner nonce at the block: no transaction since'
  for:
  - what
- id: deployed
  code: '0x297cc7c4e235705a850bfe8975a639d728680c69'
  is: empty
  at: 24611998
  says: the contract did not exist before block 24,611,999
  for:
  - notes
- id: nonce-pre
  nonce: '0x2c2b54f8a3167a12cac640b54a6f159c19ef3d6b'
  is: 8
  at: 24611998
  says: owner nonce the block before deployment
  for:
  - what
- id: deploytx
  tx: '0xe737fd1d121a18e59f50f21da8a4cfcd70abcbf381cf81945300f251158bbdeb'
  ok: true
  says: the owner's nonce-8 transaction, a contract creation in block 24,611,999, deployed this contract
  for:
  - what
- id: bal0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c2b54f8a3167a12cac640b54a6f159c19ef3d6b'
  is: '12497003868587179'
  at: 24611999
  says: the owner's ETH balance at the deployment block
  for:
  - what
- id: bal1
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c2b54f8a3167a12cac640b54a6f159c19ef3d6b'
  is: '12497003868587179'
  says: 'the owner''s ETH balance at the block, unchanged since deployment: no payment has reached it'
  for:
  - what
- id: deployed1
  code: '0x297cc7c4e235705a850bfe8975a639d728680c69'
  is: contract
  at: 24611999
  says: the contract exists from block 24,611,999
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
- who: r-297cc7c4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SentimentArt 0x297cc7c4: redeem recovers the voucher signer with OpenZeppelin 5.0 ECDSA.recover
    and requires the stored minter, then mints to the buyer and forwards the payment to owner(). Under EIP-8151
    a zero recovery reverts with ECDSAInvalidSignature. owner() = minter() = 0x2c2b…3d6b, an account with no code,
    and the owner can replace the minter with setMinter (onlyOwner). The contract is dormant. The owner deployed
    it in tx 0xe737fd1d… at block 24,611,999 (its nonce goes from 8 at 24,611,998 to 9). Its nonce is still 9 at
    26,438,999, and its ETH balance is 12,497,003,868,587,179 wei at both blocks. redeem is not paused, and a live
    owner can start sales by signing vouchers. crossmintMint is an owner-only free mint, a different act. INFORMATIONAL
    PQ-17 notice (rotate-signer-before-migrating), confirmed. whose: null. A refuter objected; the author corrected
    the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only voucher minting and owner-controlled signer rotation; pinned checks establish the dormant but callable path, signer state and unchanged nonce and balance; no duplicate exists."
  claims: "1097cceb42fc2a178d779a37691b97d950a3d3167933833c23570d85ade931ce"
related: []
---

## What happens

Sentiment Art sells NFTs on vouchers its minter signs; a buyer pays and mints in one call. It is dormant: the owner, also the minter, has sent nothing since deploying it and holds the same ETH. If the minter's account takes real code, vouchers are refused; EIP-7702 delegation still works.

## Evidence

- [redeem](https://etherscan.io/address/0x297cc7c4e235705a850bfe8975a639d728680c69#code) recovers the signer with ECDSA and requires the stored minter; a wrong signature reaches this check today.
- [setMinter](https://etherscan.io/address/0x297cc7c4e235705a850bfe8975a639d728680c69#code) lets the owner replace the minter; owner and minter are the same account, 0x2c2b…3d6b, which has no code.

## Reviewer notes

### Mechanism

redeem (SentimentArt.sol, lines 56-85) checks that the tokenId's voucher is unused and that msg.value covers minPrice, builds the EIP-712 digest of tokenId, minPrice and uri, recovers the signer with OpenZeppelin 5.0 ECDSA.recover (line 70) and requires it to equal the stored minter (line 71). It then marks the voucher used, mints to the caller, sets the URI and forwards the whole payment to owner() (line 81). ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover returns zero (ECDSA.sol lines 142-144, 167), which is what EIP-8151 returns for a minter account with real code. setMinter (lines 91-96) is onlyOwner; owner() and minter() are both 0x2c2b54f8a3167a12cac640b54a6f159c19ef3d6b at the block, an account with no code. onlyOwner compares msg.sender, so the owner can still call setMinter after its own account takes real code. There is no pause: a redeem call with a wrong signature reverts at line 71. The contract is dormant: the owner deployed it with its nonce-8 transaction in block 24,611,999, its nonce is still 9 at block 26,438,999 and its ETH balance is unchanged, so it has sent nothing and received no voucher payment; as a live key it can start sales by signing vouchers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a minter with code: redeem has none (lines 69-71 recover and compare only).
- Ruled out: a voucher another party already acted on: the buyer pays inside redeem, in the same call that checks the signature (lines 58, 81), so a refused voucher costs the buyer nothing.
- Ruled out: the same act by a direct call: crossmintMint (lines 116-120) lets the owner mint to any address, but it takes no payment, so it is not a sale on the voucher's terms.
- Ruled out: a failure with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 142), no fixed amount.
- Ruled out: a dead owner: owner() is an account with no code; its nonce is 8 at block 24,611,998 and 9 at block 24,611,999, where it deployed this contract in transaction 0xe737fd1d121a18e59f50f21da8a4cfcd70abcbf381cf81945300f251158bbdeb (the CREATE address of 0x2c2b…3d6b at nonce 8 is this address), and 9 at block 26,438,999, so it sent no transaction since. It is a live key that can start sales by signing vouchers, so the contract is dormant, not closed.
- Ruled out: a sale on the voucher path since deployment: redeem forwards every payment to owner() (line 81). The owner's ETH balance is 12,497,003,868,587,179 wei at block 24,611,999 and the same at 26,438,999; with its nonce unchanged it sent no transaction and signed no EIP-7702 authorization, so no ETH left or reached it, and no paid voucher was redeemed. A zero-price voucher would not show in that balance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

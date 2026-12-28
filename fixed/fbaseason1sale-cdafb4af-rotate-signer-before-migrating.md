---
id: fbaseason1sale-cdafb4af-rotate-signer-before-migrating
format: 2
title: FBA Season 1 sale stops selling if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the order signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  name: FbaSeason1Sale
  code: verified
  code_url: https://etherscan.io/address/0xcdafb4af5200443c03a3b38d461e00565819d42e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa9178ebd2b79aec7a73c747d5b3e65bd163d10a2'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the trusted signer with setTrustedSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  file: contracts/FbaSeason1Sale.sol
  line: 379
  has: return ECDSA.recover(digest, signature);
  says: the order signer is recovered with ECDSA from an EIP-712 digest of the order
  for:
  - evidence-1
  - what
- id: compare
  source: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  file: contracts/FbaSeason1Sale.sol
  lines:
  - 316
  - 319
  has: if (signer != s_trustedSigner) {
  says: a purchase reverts unless the recovered signer is the stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  file: contracts/FbaSeason1Sale.sol
  lines:
  - 116
  - 120
  has: i_playersCollection.mint(order.buyer, tokenType);
  says: a valid order mints player or team tokens to the buyer
  for:
  - what
- id: expiry
  source: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  file: contracts/FbaSeason1Sale.sol
  line: 348
  has: if (block.timestamp > order.expirationTimestamp) {
  says: the only time limit is the expiry inside each signed order
  for:
  - what
- id: rotate
  source: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  file: contracts/FbaSeason1Sale.sol
  lines:
  - 143
  - 150
  has: function setTrustedSigner(address trustedSigner) external onlyOwner {
  says: the owner can replace the trusted signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  fn: getTrustedSigner()(address)
  is: '0xc8da3819b9d8fce35d3c35059f2189de239eff9c'
  says: the trusted signer at the block
  for:
  - notes
- id: signer-code
  code: '0xc8da3819b9d8fce35d3c35059f2189de239eff9c'
  is: empty
  says: the signer's account has no code at the block, so its signatures recover today
  for:
  - notes
- id: owner
  call: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  fn: owner()(address)
  is: '0xa9178ebd2b79aec7a73c747d5b3e65bd163d10a2'
  says: the owner who can call setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0xa9178ebd2b79aec7a73c747d5b3e65bd163d10a2'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0xa9178ebd2b79aec7a73c747d5b3e65bd163d10a2'
  min: 14
  says: the owner has sent transactions, so it is live
  for:
  - action
  - evidence-2
  - justification
- id: minter-teams
  call: '0x26600cf0bde4bee53c4dcb2274b782e4884ec469'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  is: true
  says: the sale holds the minter role on the FBA Season 1 Teams collection at the block
  for:
  - what
- id: minter-stars
  call: '0xfd35153c92aae75820030793c719ee5f56002e7b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  is: true
  says: the sale holds the minter role on the FBA Season 1 Stars collection at the block
  for:
  - what
- id: minter-role
  call: '0xfd35153c92aae75820030793c719ee5f56002e7b'
  fn: MINTER_ROLE()(bytes32)
  is: '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: the role id the collections use for minting
  for:
  - notes
- id: collections
  bytecode: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  has: 7f00000000000000000000000026600cf0bde4bee53c4dcb2274b782e4884ec469
  says: the teams collection is an immutable in the sale's runtime code
  for:
  - notes
- id: collections2
  bytecode: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  has: 7f000000000000000000000000fd35153c92aae75820030793c719ee5f56002e7b
  says: the players collection is an immutable in the sale's runtime code
  for:
  - notes
- id: withdraw
  source: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  file: contracts/FbaSeason1Sale.sol
  lines:
  - 187
  - 209
  has: function withdraw(address to) external onlyOwner nonReentrant {
  says: the sale's unreserved proceeds go out only to an address the owner names
  for:
  - whose
- id: deposit
  source: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  file: contracts/FbaSeason1Sale.sol
  lines:
  - 216
  - 252
  has: 'IFbaDepository(s_depositoryContract).deposit{value: amountToTransfer}(SALES_SOURCE_ID);'
  says: reserved referral and royalty shares go to the depository the owner sets
  for:
  - whose
- id: reserved
  call: '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  fn: getTotalReservedFunds()(uint256)
  is: 0
  says: no referral or depository funds are reserved at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcdafb4af5200443c03a3b38d461e00565819d42e'
  is: 0
  says: the sale holds no ETH at the block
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
- who: r-cdafb4af, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FbaSeason1Sale sells on orders signed by one stored key, which its live owner can replace; payment
    and delivery are one call. PQ-17, INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase requires the recovered signer to equal the trusted one; the live owner replaces it directly; both minter roles are read: PQ-17."
  claims: "287d05b5bf759dff744cc8009ee258f55b893b1af122243e9c2b252a7f76b1d9"
related: []
---

## What happens

The sale mints FBA Season 1 tokens only for orders its stored trusted signer signed with ECDSA. It is open at the block: it may mint on both collections, and orders end only at their own signed expiry. If the signer's account takes real code, purchases fail; an EIP-7702 delegation keeps working.

## Evidence

- [purchase](https://etherscan.io/address/0xcdafb4af5200443c03a3b38d461e00565819d42e#code) recovers the order signer with ECDSA and reverts unless it is the stored trusted signer.
- [setTrustedSigner](https://etherscan.io/address/0xcdafb4af5200443c03a3b38d461e00565819d42e#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

purchase (line 103) calls _checkOrderParameters, which takes the signer from _getOrderSigner (an EIP-712 digest of the order, ECDSA.recover at line 379) and reverts with NotATrustedSigner unless it equals s_trustedSigner (line 317). It also requires msg.sender to be the buyer, msg.value to equal price plus referral fee, and block.timestamp to be at most the order's own signed expirationTimestamp (line 348). On success it mints each token type on the immutable players or teams collection (lines 116-120). There is no sale window in storage: the only time limit is the per-order expiry the signer chooses. setTrustedSigner (lines 143-150, onlyOwner, non-zero) replaces the signer. At the block the trusted signer is 0xc8da3819b9d8fce35d3c35059f2189de239eff9c (no code, nonce 0: never sent a transaction, presumed live), the owner is 0xa9178ebd2b79aec7a73c747d5b3e65bd163d10a2 (no code, nonce 14), and the sale holds MINTER_ROLE on both collections (FBA Season 1 Teams 0x26600cf0..., FBA Season 1 Stars 0xfd35153c...), whose addresses are the two immutables in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed sale: the contract has no start, end or pause; only each order's signed expiry (line 348) limits it, and the sale still holds MINTER_ROLE on both collections at the block, so new signed orders can be sold.
- Ruled out: an ERC-1271 path for a signer with code: the order signer is taken only from OpenZeppelin ECDSA.recover (line 379), no isValidSignature call.
- Ruled out: a direct path: purchase is the only function that mints, and it always checks the signature (line 316-319).
- Ruled out: a rated issue: no gas amount is fixed for the recovery, and an order already signed is only a buyer's permission to buy, which the buyer has not paid for; nothing locks if the signer migrates.
- Ruled out: use: the contract holds no ETH and no reserved referral or depository funds at the block; whether anyone ever bought through it is not stated on the card (logs cannot be read here).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.

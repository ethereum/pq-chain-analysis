---
id: presale-441bf0d7-rotate-signer-before-migrating
format: 2
title: A retired node presale needs a new signer key before that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Every purchase already fails; a restarted sale would stop if the signer took real code, and the owner
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b764564639032f61fda5360727577a4cbce75cb'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  file: contracts/PreSale.sol
  line: 748
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: the recovered address must equal the stored signerWallet, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: node
  source: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  file: contracts/PreSale.sol
  lines:
  - 284
  - 291
  has: _verifySignature(
  says: purchaseNodeNFT checks the signer's signature
  for:
  - evidence-1
  - what
- id: miner
  source: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  file: contracts/PreSale.sol
  lines:
  - 344
  - 360
  has: _verifySignature(
  says: purchaseMinerNFT checks the signer's signature
  for:
  - what
- id: disc
  source: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  file: contracts/PreSale.sol
  lines:
  - 430
  - 450
  has: _verifySignature(
  says: purchaseMinerNFTDiscount checks the signer's signature
  for:
  - what
- id: change
  source: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  file: contracts/PreSale.sol
  lines:
  - 596
  - 606
  has: function changeSigner(address newSigner) external checkAddressZero(newSigner) onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  fn: owner()(address)
  is: '0x3b764564639032f61fda5360727577a4cbce75cb'
  says: the owner that can call changeSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x3b764564639032f61fda5360727577a4cbce75cb'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x3b764564639032f61fda5360727577a4cbce75cb'
  is: 30
  says: the owner has sent 30 transactions
  for:
  - evidence-2
- id: signer
  call: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  fn: signerWallet()(address)
  is: '0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5'
  says: the stored signer key
  for:
  - what
- id: signercode
  code: '0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5'
  is: empty
  says: the signer account has no code yet
  for:
  - notes
- id: enabled
  call: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  fn: buyEnabled()(bool)
  is: true
  says: buying is switched on at the block
  for:
  - notes
- id: pay
  source: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  file: contracts/PreSale.sol
  line: 310
  has: token.safeTransferFrom(msg.sender, nodeFundsWallet, purchaseAmount);
  says: buyers pay with their own tokens, sent straight to the team's funds wallet
  for:
  - whose
- id: nodepresale
  call: '0x020b1594ccd0eba1a39e854af22e7f0083ae3ae6'
  fn: presale()(address)
  is: '0xf3d3841b8b719031b8050659e6fb94d61c5cf111'
  says: the node NFT trusts another presale
  for:
  - what
- id: minerpresale
  call: '0x825778e24b6f059549294710c67f4539d9960e54'
  fn: presale()(address)
  is: '0xf3d3841b8b719031b8050659e6fb94d61c5cf111'
  says: the miner NFT trusts another presale
  for:
  - what
- id: nodemint
  call: '0x020b1594ccd0eba1a39e854af22e7f0083ae3ae6'
  data: '0x40c10f1900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  from: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  reverts_with: '0x92ed0e81'
  says: node NFT mint called by this presale reverts OnlyPresale
  for:
  - justification
  - what
- id: minermint
  call: '0x825778e24b6f059549294710c67f4539d9960e54'
  data: '0x156e29f6000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e'
  reverts_with: '0x92ed0e81'
  says: miner NFT mint called by this presale reverts OnlyPresale
  for:
  - justification
  - what
- id: nodesetter
  selector: '0x020b1594ccd0eba1a39e854af22e7f0083ae3ae6'
  fn: updatePresaleAddress(address)
  says: the node NFT has a function to change its presale
  for:
  - what
- id: nftowner
  call: '0x020b1594ccd0eba1a39e854af22e7f0083ae3ae6'
  fn: owner()(address)
  is: '0x3b764564639032f61fda5360727577a4cbce75cb'
  says: the node NFT's owner is the presale's live owner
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
- who: r-441bf0d7, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: the presale is dormant, not selling: both NFT contracts point presale() to 0xf3d3841b...
    and their mint reverts OnlyPresale for this address, and ETH and the 60 listed tokens are not allowed; the card
    should say the sale here is out of use and could be restarted by the live owner (updatePresaleAddress on the
    NFTs, updateAllowedTokens), instead of ''buying is switched on''.; what-2: purchases already revert today, so
    ''every purchase reverts until the owner sets a new signer'' overstate (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PreSale of node and miner NFTs, signed by one stored key the live owner can replace. The refuter:
    both NFTs now take mints from another presale, 0xf3d3841b, which has its card, so buying here already fails;
    the title and text say the sale is retired and can be restarted. PQ-17, INFORMATIONAL.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchases need the stored signer; both NFTs refuse mints from here today; the same live owner can point them back and replace the key: retired notice."
  claims: "54711122a0f5ea820b23b94ecae5c0c9ee61bac0bcede0839e014c5aa36507a1"
related: []
---

## What happens

This presale sells node and miner NFTs only with an ECDSA signature from one stored signer key. It is out of use: both NFTs now take mints from another presale, but its live owner can restart it. A restarted sale refuses buyers if the signer takes real code; an EIP-7702 delegation works.

## Evidence

- The [verified source](https://etherscan.io/address/0x441bf0d7f1e0851e780a4fa787385bf6706dbc4e#code) reverts a purchase unless the recovered address equals signerWallet.
- changeSigner lets the [owner](https://etherscan.io/address/0x3b764564639032f61fda5360727577a4cbce75cb), an account that sends transactions, replace the signer.

## Reviewer notes

### Mechanism

purchaseNodeNFT, purchaseMinerNFT and purchaseMinerNFTDiscount (PreSale.sol lines 275-478) each call _verifySignature (lines 747-751) on a hash of the buyer, the reference price, the deadline and the token. _verifySignature recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 148, all gas forwarded) over the eth-signed message hash and reverts with InvalidSignature unless it equals signerWallet. signerWallet is set in the constructor and replaced by changeSigner (lines 596-606, onlyOwner, non-zero). At the block signerWallet is 0x8002917a84db1b1ef57f7cf0b19f5f5c611db9d5, an account with no code and nonce 0; owner is 0x3b764564639032f61fda5360727577a4cbce75cb, an account with no code and nonce 30; pendingOwner is zero; buyEnabled is true. The contract holds no ETH or priced tokens; payments go straight from the buyer to the funds wallets (lines 303-311, 372-388, 849-867). At the block both NFT contracts name another presale, 0xf3d3841b8b719031b8050659e6fb94d61c5cf111, and their mint reverts with OnlyPresale when this address calls it; the same owner can point them back with updatePresaleAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature has none (lines 747-751).
- Ruled out: a purchase path without the signature: all three purchase functions call _verifySignature, and no owner function mints NFTs (lines 275-737).
- Ruled out: a fixed gas amount for the recovery: the contract uses the Solidity ecrecover builtin through OpenZeppelin ECDSA (ECDSA.sol line 148), which forwards all gas.
- Ruled out: a dead owner: owner() is an account with no code that has sent 30 transactions; pendingOwner is zero.
- Ruled out: the signer already being a contract: signerWallet has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.

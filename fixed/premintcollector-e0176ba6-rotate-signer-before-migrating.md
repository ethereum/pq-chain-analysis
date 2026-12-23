---
id: premintcollector-e0176ba6-rotate-signer-before-migrating
format: 2
title: PREMINT Collector's mint signer must be replaced before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting is sold out; a live owner can reopen it and replace the signer key before it moves to real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  name: PREMINTCollector
  code: verified
  code_url: https://etherscan.io/address/0xe0176ba60efddb29cac5b15338c9962daee9de0c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x092120633b0dfa03265df824e12ebe8a26810921'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 775
impact: liveness
action: Before the signer's account moves to real code, add a new key with addSigner and drop the old one with removeSigner.
evidence_level: source
checks:
- id: mintsrc
  source: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  file: contracts/PREMINTCollector.sol
  lines:
  - 62
  - 74
  has: signers.requireValidSignature( signaturePayload(to, price, nonce), sig, usedMessages ); _purchase(to, 1,
    price);
  says: mint requires a valid signature from the signer set, then sells one token at the signed price
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  file: '@divergencetech/ethier/contracts/crypto/SignatureChecker.sol'
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the signature is recovered with ECDSA and the address must be in the signer set
  for:
  - evidence-1
  - justification
  - what
- id: addsigner
  source: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  file: '@divergencetech/ethier/contracts/crypto/SignerManager.sol'
  lines:
  - 24
  - 26
  has: function addSigner(address signer) external onlyOwner { signers.add(signer);
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: removesigner
  source: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  file: '@divergencetech/ethier/contracts/crypto/SignerManager.sol'
  lines:
  - 31
  - 33
  has: function removeSigner(address signer) external onlyOwner { signers.remove(signer);
  says: the owner can remove a signer
  for:
  - action
  - evidence-2
- id: setlen
  storage: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  slot: '0x14'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer set holds one key
  for:
  - evidence-1
- id: set0
  storage: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  slot: '0xce6d7b5282bd9a3661ae061feed1dbda4e52ab073b1f9285be6e155d9c38d4ec'
  is: '0x000000000000000000000000de705d24844424139f77290a157e4f82eda5ec8c'
  says: the one signer is 0xde705d24844424139f77290a157e4f82eda5ec8c
  for:
  - evidence-1
- id: signercode
  code: '0xde705d24844424139f77290a157e4f82eda5ec8c'
  is: empty
  says: the signer account has no code
  for:
  - evidence-1
- id: owner
  call: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  fn: owner()(address)
  is: '0x092120633b0dfa03265df824e12ebe8a26810921'
  says: the owner who can change signers and the sale config
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x092120633b0dfa03265df824e12ebe8a26810921'
  is: 802
  says: the owner is a live account that has sent 802 transactions
  for:
  - action
  - evidence-2
  - justification
- id: sold
  call: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  fn: totalSold()(uint256)
  is: 10000
  says: 10,000 tokens are sold
  for:
  - evidence-2
  - justification
  - what
- id: config
  call: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  fn: sellerConfig()(uint256,uint256,uint256,uint248,bool,bool,bool)
  is:
  - 10000
  - 10
  - 0
  - 930
  - true
  - false
  - false
  says: the inventory is 10,000 with 930 reserved free, and neither the inventory nor the free quota is locked
  for:
  - evidence-2
  - justification
  - what
- id: freeq
  call: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  fn: purchaseFreeOfCharge(address,uint256)()
  args:
  - '0x092120633b0dfa03265df824e12ebe8a26810921'
  - 1
  from: '0x092120633b0dfa03265df824e12ebe8a26810921'
  reverts_with: 'Seller: Free quota exceeded'
  says: the 930 free tokens are all minted, so the 9,070 for sale are sold too
  for:
  - what
- id: soldout
  source: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  file: '@divergencetech/ethier/contracts/sales/Seller.sol'
  lines:
  - 234
  - 243
  has: 'n = Math.min(n, maxAvailable - sold); require(n > 0, "Seller: Sold out");'
  says: a purchase reverts once the inventory for sale is used up
  for:
  - what
- id: setcfg
  source: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  file: '@divergencetech/ethier/contracts/sales/Seller.sol'
  lines:
  - 56
  - 81
  has: function setSellerConfig(SellerConfig memory config) public onlyOwner {
  says: the owner can set a new sale config, including a larger inventory when it is not locked
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271legacy
  bytecode: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: tx
  tx: '0x705d55e4bd0a683a84f9814aba1d6feb5d4032c3fa9e65bf3a0418604ca1eda0'
  to: '0xe0176ba60efddb29cac5b15338c9962daee9de0c'
  ok: true
  says: a signed mint (selector 0x96d66de0) to this contract succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e0176ba6, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PremintCollector: the signed mint accepts only an ECDSA signature from the owner-managed signer
    set (one key, no code, no ERC-1271 path); sales are sold out but the owner (nonce 802) can raise the inventory
    and change signers with addSigner and removeSigner. Dormant migration notice: INFORMATIONAL PQ-17 (re-rated
    from LOW). Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint accepts only an ECDSA signer from the set (ecdsa, setlen); the live owner can addSigner/removeSigner and raise inventory (setcfg)"
  claims: "239a715eb3befd256070d4606e6234eb116711e04bbfd99606bb0c04d29f2564"
related: []
---

## What happens

Signed mints need an ECDSA signature from a key in the owner's signer set. All 10,000 tokens are sold, so minting is closed until the owner raises the inventory. A signer whose account takes real code stops counting until the owner adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [mint function](https://etherscan.io/address/0xe0176ba60efddb29cac5b15338c9962daee9de0c#code) accepts a signature only when ECDSA recovers a key in the signer set, which holds one key without code.
- All 10,000 tokens are sold. The [owner](https://etherscan.io/address/0x092120633b0dfa03265df824e12ebe8a26810921) can raise the inventory with setSellerConfig and change signers with addSigner and removeSigner.
- A [signed mint](https://etherscan.io/tx/0x705d55e4bd0a683a84f9814aba1d6feb5d4032c3fa9e65bf3a0418604ca1eda0) went through in 2022.

## Reviewer notes

### Mechanism

mint (PREMINTCollector.sol, lines 62-74) builds a message from to, price and nonce, marks it used, and calls SignatureChecker.requireValidSignature, which requires signers.contains(ECDSA.recover(message, signature)) (SignatureChecker.sol, line 78). The set is an EnumerableSet in storage: its length (slot 20) is 1 and its one member is 0xde70...ec8c, an account without code and with nonce 0, the key recovered in 9,802 mints in 2022. addSigner and removeSigner (SignerManager.sol, lines 24-33) are onlyOwner; the owner 0x0921...0921 is an account without code with nonce 802. After the signature, _purchase (Seller.sol) caps the sale at totalInventory minus the free quota: totalSold is 10,000, the free quota of 930 is used up (slot 19 is 930; purchaseFreeOfCharge from the owner reverts with 'Free quota exceeded'), so any mint reverts 'Sold out'. lockTotalInventory is false, so the owner can raise totalInventory with setSellerConfig (Seller.sol, lines 56-82) and reopen the signed mint. The contract is not paused. Under EIP-8151 the recovery returns no address for a signer with real code, so its signatures fail; the code has no ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: path closed for good: the sale is sold out, but lockTotalInventory is false and the owner, an account with nonce 802, can raise the inventory with setSellerConfig.
- Ruled out: a direct path: mintPublic mints without a signature at the public price, but publicMinting is false at the block and it reaches the same sold-out cap; the owner can turn it on with setPublicMinting.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

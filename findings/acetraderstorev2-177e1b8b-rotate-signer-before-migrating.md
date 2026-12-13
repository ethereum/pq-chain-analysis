---
id: acetraderstorev2-177e1b8b-rotate-signer-before-migrating
format: 2
title: AceTrader store stops sales if its gate signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the gate signer's account takes real code, and the admin can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x177e1b8b424a3ee77dcf31c80e4966015bec759e'
  name: AceTraderStoreV2
  code: verified
  code_url: https://etherscan.io/address/0x543b0a13840b2ec357df23d78bdcc1db953a3c59#code
  proxy_of: '0x543b0a13840b2ec357df23d78bdcc1db953a3c59'
  copies: 2
  family: d41090d5f37efec01a17824f5a138313
  upgradeable: 'yes'
  admin: '0xba100e05c4f0f5ae272fb130f6f2e91622399ee8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 182
impact: liveness
action: Replace the gate signer with updateGateSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x543b0a13840b2ec357df23d78bdcc1db953a3c59'
  file: packages/acetrader/src/storeV2/AceTraderStoreV2.sol
  line: 369
  has: address recoveredSigner = ECDSA.recover(_hashTypedDataV4(structHash), _gateSignature.signature);
  says: the purchase quote's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x543b0a13840b2ec357df23d78bdcc1db953a3c59'
  file: packages/acetrader/src/storeV2/AceTraderStoreV2.sol
  lines:
  - 371
  - 373
  has: if (recoveredSigner != $._gateSigner) { revert InvalidSignature(); }
  says: the purchase reverts unless the recovered address is the stored gate signer
  for:
  - evidence-1
  - justification
  - what
- id: path-eth
  source: '0x543b0a13840b2ec357df23d78bdcc1db953a3c59'
  file: packages/acetrader/src/storeV2/AceTraderStoreV2.sol
  line: 110
  has: _validatePurchase(_productId, _purchaseAmount, _gateSignature);
  says: purchaseProduct checks the gate signature
  for:
  - what
- id: path-permit2
  source: '0x543b0a13840b2ec357df23d78bdcc1db953a3c59'
  file: packages/acetrader/src/storeV2/AceTraderStoreV2.sol
  line: 136
  has: _validatePurchase(_productId, _purchaseAmount, _gateSignature);
  says: purchaseProductWithPermit2 checks the gate signature
  for:
  - what
- id: rotate
  source: '0x543b0a13840b2ec357df23d78bdcc1db953a3c59'
  file: packages/acetrader/src/storeV2/AceTraderStoreV2.sol
  lines:
  - 200
  - 201
  has: function updateGateSigner(address _gateSigner) external onlyAdmin onlyValidAddress(_gateSigner) { _getStoreStorage()._gateSigner
    = _gateSigner;
  says: updateGateSigner, callable by the admin, replaces the gate signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-admin
  source: '0x543b0a13840b2ec357df23d78bdcc1db953a3c59'
  file: packages/acetrader/src/storeV2/AceTraderStoreV2.sol
  lines:
  - 518
  - 520
  has: modifier onlyAdmin() { if (_msgSender() != _getStoreStorage()._admin) { revert Unauthorized();
  says: onlyAdmin admits only the stored admin
  for:
  - action
  - evidence-2
  - what
- id: admin-info
  call: '0x177e1b8b424a3ee77dcf31c80e4966015bec759e'
  fn: getAdminInfo()(address,address,address,address,address)
  is:
  - '0xba100e05c4f0f5ae272fb130f6f2e91622399ee8'
  - '0xba1a493c62f620939dcfb0d2d1f70d736ee2492a'
  - '0xf3420d79f6975c5985134bdd03db1238b8b0d3ef'
  - '0xba1516d8581635c82e8a3b1a5e0b7c689c17b485'
  - '0xba1a493c62f620939dcfb0d2d1f70d736ee2492a'
  says: owner, admin, fee recipient, gate signer 0xba1516d8 and upgrader at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0xba1a493c62f620939dcfb0d2d1f70d736ee2492a'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
- id: admin-nonce
  nonce: '0xba1a493c62f620939dcfb0d2d1f70d736ee2492a'
  is: 37
  says: the admin account has sent 37 transactions
  for:
  - evidence-2
- id: signer-code
  code: '0xba1516d8581635c82e8a3b1a5e0b7c689c17b485'
  is: empty
  says: the gate signer account has no code at the block
  for:
  - notes
- id: product-valid
  call: '0x177e1b8b424a3ee77dcf31c80e4966015bec759e'
  fn: isProductValid(uint256)(bool)
  args:
  - 0
  is: true
  says: product 0 is on sale at the block
  for:
  - notes
- id: recent-sale
  tx: '0x1a75e024ab5f03bf161893296a1049156f14554b981d06dfe46e17cfb2eba0fe'
  to: '0x177e1b8b424a3ee77dcf31c80e4966015bec759e'
  ok: true
  says: a purchase through this address succeeded on 2026-09-23
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-177e1b8b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AceTraderStoreV2 (verified proxy): both purchase paths require an ECDSA signature from the stored
    gate signer (no code), no ERC-1271; the live admin 0xba1a493c can replace it with updateGateSigner; payments
    go straight to the fee recipient, so liveness. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed. Refuter
    agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both purchase paths (lines 110, 136) need ECDSA.recover == _gateSigner (369-373), no ERC-1271; admin-only updateGateSigner (200-201) rotates it; getAdminInfo matches at block"
  claims: "162829d462ee37a38b08abeb12166354f7da11eb1fd0c925a7f8507fad29194b"
related: []
---

## What happens

Every purchase in this store needs a quote signed with ECDSA by one stored gate signer key. If that key's account takes real code, purchases stop until the admin replaces the key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x543b0a13840b2ec357df23d78bdcc1db953a3c59#code) recovers each purchase quote's signer with ECDSA and reverts unless it is the stored gate signer.
- updateGateSigner lets the [admin](https://etherscan.io/address/0xba1a493c62f620939dcfb0d2d1f70d736ee2492a), an account without code that has sent transactions, replace the gate signer.

## Reviewer notes

### Mechanism

The proxy runs AceTraderStoreV2 (UUPS). purchaseProduct (line 110) and purchaseProductWithPermit2 (line 136) both call _validatePurchase, which builds an EIP-712 PurchaseGate hash over the caller, its nonce, product, amount, prices, tracking id and deadline, recovers the signer with OpenZeppelin 5.3 ECDSA.recover (line 369) and reverts unless it equals the stored _gateSigner (lines 371-373). There is no ERC-1271 branch. updateGateSigner (lines 200-204, onlyAdmin, lines 518-523) replaces the key. At the block getAdminInfo returns owner 0xba100e05..., admin 0xba1a493c... (no code, nonce 37), fee recipient 0xf3420d79... (a contract), gate signer 0xba1516d8... (no code, nonce 0: it only signs) and upgrader 0xba1a493c.... The owner can replace the admin (updateAdmin, onlyOwner). Product 0 is valid at the block, and the latest purchases recovered the stored gate signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a gate signer with code: _validatePurchase calls only ECDSA.recover (line 369) and compares the result (lines 371-373).
- Ruled out: a purchase without the gate signature: both purchase functions call _validatePurchase (lines 110 and 136).
- Ruled out: a closed path: product 0 is valid at the block and a purchase on 2026-09-23 succeeded; the gate signer is set and has no code.
- Ruled out: a rated issue under EIP-8151 alone: OpenZeppelin's ECDSA.recover uses the ecrecover builtin, which forwards all gas; no replay is listed for this code.
- Ruled out: the buyer's own Permit2 signature: Permit2 is a separate contract, and the direct purchaseProduct path needs no buyer signature.
- Ruled out: unused implementation: this address is the proxy users call, initialized, with 182 calls in 90 days; the family's second address is not listed among copies in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

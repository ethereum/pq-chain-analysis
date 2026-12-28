---
id: a0k1credits-e4462eb5-fixed-signer
format: 2
title: A0K1 Credits sale stops if its fixed signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase or claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  name: A0K1Credits
  code: verified
  code_url: https://etherscan.io/address/0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6d3a33a1c66083859765b9d6e407d095a908193'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 31
impact: liveness
unfixed: third-party
action: Keep the signing key's account free of real code while the sale can restart; only a new deployment changes
  the key.
evidence_level: source
checks:
- id: purchase-sig
  source: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  file: contracts/CollectionBase.sol
  lines:
  - 109
  - 110
  has: require(signer == _signingAddress, "Invalid signature");
  says: a purchase signature is recovered with ECDSA and must equal the stored signing address
  for:
  - evidence-1
  - justification
  - what
- id: claim-sig
  source: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  file: contracts/CollectionBase.sol
  lines:
  - 85
  - 86
  has: address signer = message.recover(signature);
  says: a claim signature is recovered with ECDSA and compared with the stored signing address
  for:
  - evidence-1
  - what
- id: init-guard
  source: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  file: contracts/ERC1155CollectionBase.sol
  line: 45
  has: require(_signingAddress == address(0), "Already initialized");
  says: the initializer refuses to run once a signing address is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: init-write
  source: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  file: contracts/ERC1155CollectionBase.sol
  line: 54
  has: _signingAddress = signingAddress_;
  says: the only write of the signing address, inside the initializer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  file: contracts/A0K1Credits.sol
  line: 68
  has: _initialize(
  says: the constructor calls the initializer with the signing address
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  slot: '0x4'
  is: '0x000000000000000000000000a7817b07ad491f032232caf477d880113967a420'
  says: the stored signing address is 0xa7817b07ad491f032232caf477d880113967a420
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xa7817b07ad491f032232caf477d880113967a420'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - notes
- id: inactive
  call: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  fn: active()(bool)
  is: false
  says: the sale is not active at the block
  for:
  - evidence-3
  - what
- id: remaining
  call: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  fn: purchaseRemaining()(uint16)
  is: 3334
  says: 3,334 purchase slots are left
  for:
  - evidence-3
  - what
- id: activate
  source: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  file: contracts/A0K1Credits.sol
  line: 139
  has: external override adminRequired
  says: an owner or admin can activate the sale again
  for:
  - action
  - what
- id: admin-mod
  source: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  file: '@manifoldxyz/libraries-solidity/contracts/access/AdminControl.sol'
  line: 30
  has: require(owner() == msg.sender || _admins.contains(msg.sender)
  says: adminRequired lets the owner or a listed admin call
  for:
  - what
- id: owner
  call: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  fn: owner()(address)
  is: '0xa6d3a33a1c66083859765b9d6e407d095a908193'
  says: the owner at the block
  for:
  - what
- id: owner-live
  nonce: '0xa6d3a33a1c66083859765b9d6e407d095a908193'
  min: 417
  says: the owner is an account that has sent 417 transactions
  for:
  - what
- id: no1271
  bytecode: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: no1271-shifted
  bytecode: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  has: 0b135d3f
  absent: true
  says: no shifted ERC-1271 selector in the runtime code
  for:
  - notes
- id: claim-tx
  tx: '0xd75e7b09abc6cd2761410c877fda5209c4841fcff5a28d59d2570e81fb800a6c'
  to: '0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad'
  ok: true
  says: a signed claim to this contract succeeded
  for:
  - evidence-3
- id: "who-sends"
  source: "0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad"
  file: "contracts/ERC1155CollectionBase.sol"
  line: 91
  has: "_mint(msg.sender, amount, presale);"
  says: "purchase acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e4462eb5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A0K1 Credits: purchases and claims need an ECDSA signature from one signing key written only by
    the constructor''s one-time initializer (no setter, not a proxy, no delegatecall; owner and admin Safe can only
    restart the sale). Moved from rotate-signer to fixed-signer (PQ-17, INFORMATIONAL, impact liveness): the old
    row assumed the owner was the signer. The sale is off but can be restarted (3,334 left). The refuter agreed
    with the card and the move.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchase and claim require recovery == _signingAddress (CollectionBase.sol:85-86, 109-110), written only once in the constructor's initializer (54, guard 45); inactive, admin can reactivate."
  claims: "b96cc3d7e5c6482ea1205904c7d56a8094ef8d3ae6aab9478321d2f5ce9096ab"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer read from slot 4 and codeless; written only in the constructor initializer; mint/claim send by buyers; nothing held for users (owner withdraws sales): INFORMATIONAL holds; 21 checks ok"
  claims: "9bdabda9a9b14f48810e72d5e8dd5e562bd9cd4a8000d324fae87e4dd1717f61"
related: []
---

## What happens

Buyers purchase or claim these credits only with a signature from one key, set at deployment with no function to change it. The sale is off at the block, but an admin can restart it. If that key's account takes real code, purchases and claims fail. Buyers cannot make it vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad#code) recovers each purchase and claim signature with ECDSA and requires the stored signing address.
- The [signing address](https://etherscan.io/address/0xe4462eb568e2dfbb5b0ca2d3dbb1a35c9aa98aad#code) is written only by the constructor's initializer, which refuses to run twice.
- [Claims](https://etherscan.io/tx/0xd75e7b09abc6cd2761410c877fda5209c4841fcff5a28d59d2570e81fb800a6c) went through this signed path; the sale is inactive now, with 3,334 credits left to sell.

## Reviewer notes

### Mechanism

purchase and claim (ERC1155CollectionBase.sol) call _validatePurchaseRequest and _validateClaimRequest (CollectionBase.sol lines 85-86 and 109-110), which recover the signature with OpenZeppelin ECDSA and require it to equal _signingAddress (slot 4, 0xa7817b07...a420 at the block). _signingAddress is written only in _initialize (line 54), guarded by require(_signingAddress == address(0)) (line 45) and called once from the constructor; no other function writes it, so the key cannot be replaced without a new deployment. Both paths also need active: it is false at the block. activate is adminRequired (owner 0xa6d3...8193, an account with 417 transactions, or the admin 0xf4a3...220a), so the sale can be restarted, with 3,334 of 25,000 purchase slots left. If the key's account takes real code, ecrecover returns nothing under EIP-8151 and both paths revert; admins can still premint and withdraw. Amended text: buyers need the key's signature and lose the purchase or claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 1626ba7e nor its shifted form 0b135d3f is in the runtime code.
- Ruled out: a setter for the signing key (the old row's rotation premise): _signingAddress is written only in _initialize, which runs once; the owner is not the signer.
- Ruled out: the signing key already being a contract: it has no code at the block (and no transactions of its own).
- Ruled out: a path closed for good: the sale is inactive, but the owner or admin can call activate again.
- Ruled out: a break with nobody migrating: the recovery uses the ECDSA library with all gas forwarded; no replay is on record for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).

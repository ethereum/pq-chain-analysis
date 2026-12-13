---
id: erc20escrow-1b6bd237-own-signature-only-exit
format: 2
title: Escrow buyer who moves to real code can no longer release the seller's payment
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the buyer moves to real code before releasing; the seller's refund and the mediator's
  split stay open.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b6bd237f79afcccd9d121e16c1125ea83f58d1f'
  name: ERC20Escrow
  code: verified
  code_url: https://etherscan.io/address/0xefc8761335c1ceafcb58f5b6b61980952aab2036#code
  proxy_of: '0xefc8761335c1ceafcb58f5b6b61980952aab2036'
  copies: 3
  family: 698339747891c49d59733a225d6ffb4b
  upgradeable: 'no'
  admin: '0xf08153f2340b32e011f70e316896e81362939acd'
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask buyers to sign the release before moving their accounts to real code; otherwise settle through the mediator.
evidence_level: source
checks:
- id: buyersig
  source: '0xefc8761335c1ceafcb58f5b6b61980952aab2036'
  file: ERC20Escrow.sol
  lines:
  - 500
  - 505
  has: .recover(signature) == buyer,
  says: the release signature must recover with ECDSA to the stored buyer
  for:
  - evidence-1
  - justification
  - what
- id: release
  source: '0xefc8761335c1ceafcb58f5b6b61980952aab2036'
  file: ERC20Escrow.sol
  lines:
  - 617
  - 626
  has: onlyWithBuyerSignature(releaseMsgHash, _signature)
  says: releaseFunds pays the seller only on the buyer's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xefc8761335c1ceafcb58f5b6b61980952aab2036'
  file: ERC20Escrow.sol
  line: 433
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
- id: participant
  source: '0xefc8761335c1ceafcb58f5b6b61980952aab2036'
  file: ERC20Escrow.sol
  lines:
  - 509
  - 516
  has: signer == buyer || signer == seller,
  says: resolveDispute accepts a signature of the buyer or the seller
  for:
  - action
  - evidence-3
  - justification
  - what
- id: refund
  source: '0xefc8761335c1ceafcb58f5b6b61980952aab2036'
  file: ERC20Escrow.sol
  lines:
  - 606
  - 612
  has: token.safeTransfer(buyer, depositAmount());
  says: refund, seller-only, returns the deposit to the buyer
  for:
  - evidence-3
  - justification
  - what
- id: deposit
  source: '0xefc8761335c1ceafcb58f5b6b61980952aab2036'
  file: ERC20Escrow.sol
  line: 597
  has: token.safeTransferFrom(msg.sender, address(this), depositAmount());
  says: the money held is a depositor's payment into the escrow
  for:
  - whose
- id: status
  call: '0x1b6bd237f79afcccd9d121e16c1125ea83f58d1f'
  fn: status()(uint8)
  is: '1'
  says: the escrow is in state PAID
  for:
  - evidence-2
  - what
- id: funded
  call: '0x1b6bd237f79afcccd9d121e16c1125ea83f58d1f'
  fn: funded()(bool)
  is: 'true'
  says: the escrow is funded
  for:
  - evidence-2
  - what
- id: completed
  call: '0x1b6bd237f79afcccd9d121e16c1125ea83f58d1f'
  fn: completed()(bool)
  is: 'false'
  says: the escrow is not completed
  for:
  - evidence-2
  - what
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1b6bd237f79afcccd9d121e16c1125ea83f58d1f'
  is: '1000000'
  says: the escrow holds 1 USDC
  for:
  - evidence-2
  - what
  - whose
- id: buyer
  call: '0x1b6bd237f79afcccd9d121e16c1125ea83f58d1f'
  fn: buyer()(address)
  is: '0x4c14bcb41367b7d466a2c448444b05f0cf0124d1'
  says: the stored buyer
  for:
  - evidence-2
- id: seller
  call: '0x1b6bd237f79afcccd9d121e16c1125ea83f58d1f'
  fn: seller()(address)
  is: '0x880a42ae61843d7fe4bf1bd9934829c1a1c73ac9'
  says: the stored seller
  for:
  - evidence-2
- id: buyercode
  code: '0x4c14bcb41367b7d466a2c448444b05f0cf0124d1'
  is: empty
  says: the buyer has no code
  for:
  - evidence-2
- id: sellercode
  code: '0x880a42ae61843d7fe4bf1bd9934829c1a1c73ac9'
  is: empty
  says: the seller has no code
  for:
  - evidence-2
- id: owner
  call: '0x1b6bd237f79afcccd9d121e16c1125ea83f58d1f'
  fn: owner()(address)
  is: '0xf08153f2340b32e011f70e316896e81362939acd'
  says: the owner, who can set the mediator
  for:
  - action
- id: ownernonce
  nonce: '0xf08153f2340b32e011f70e316896e81362939acd'
  is: 228
  says: the owner account has sent 228 transactions, so it is live
  for:
  - action
- id: mediator
  call: '0x1b6bd237f79afcccd9d121e16c1125ea83f58d1f'
  fn: mediator()(address)
  is: '0x789d0c1ec4efa2ca9d7c4000f4e14c43743908e6'
  says: the stored mediator
  for:
  - action
- id: medsel
  bytecode: '0x789d0c1ec4efa2ca9d7c4000f4e14c43743908e6'
  has: 63508fe583
  says: the mediator's code holds the escrow's resolveDispute selector
  for:
  - action
- id: medowner
  call: '0x789d0c1ec4efa2ca9d7c4000f4e14c43743908e6'
  fn: owner()(address)
  is: '0xf08153f2340b32e011f70e316896e81362939acd'
  says: the mediator contract's owner is the escrow's owner
  for:
  - action
- id: setmed
  source: '0xefc8761335c1ceafcb58f5b6b61980952aab2036'
  file: ERC20Escrow.sol
  lines:
  - 663
  - 666
  has: function setMediator(address _newMediator) external onlyOwner {
  says: the owner can replace the mediator
  for:
  - action
- id: rel-b868
  tx: '0x79d9471983a9ee4511c711f1881534d7cdb791fa82b4c4e02b86444fc41c667b'
  to: '0xb868fa22ef4a68faa157b545175c2b0406143a00'
  ok: true
  says: a successful releaseFunds on sibling clone 0xb868fa22; its sender, readable in the transaction, is the escrows'
    owner account 0xf08153f2
  for:
  - notes
- id: rel-b868-owner
  call: '0xb868fa22ef4a68faa157b545175c2b0406143a00'
  fn: owner()(address)
  is: '0xf08153f2340b32e011f70e316896e81362939acd'
  says: sibling clone 0xb868fa22 has the same owner 0xf08153f2
  for:
  - notes
- id: rel-b868-seller
  call: '0xb868fa22ef4a68faa157b545175c2b0406143a00'
  fn: seller()(address)
  is: '0x69668f78f75c29a11456667f4fcf938d6cfd8da2'
  says: sibling clone 0xb868fa22's seller is 0x69668f78, not the account that sent its release
  for:
  - notes
- id: rel-c999
  tx: '0xae51dc93195f91418f46cebcb83e2fae67d561f1865e972eadcab9428502064f'
  to: '0xc99922cf367e78b67bcd6ed93197c1f5f5a21f49'
  ok: true
  says: a successful releaseFunds on sibling clone 0xc99922cf; its sender, readable in the transaction, is the escrows'
    owner account 0xf08153f2
  for:
  - notes
- id: rel-c999-owner
  call: '0xc99922cf367e78b67bcd6ed93197c1f5f5a21f49'
  fn: owner()(address)
  is: '0xf08153f2340b32e011f70e316896e81362939acd'
  says: sibling clone 0xc99922cf has the same owner 0xf08153f2
  for:
  - notes
- id: rel-c999-seller
  call: '0xc99922cf367e78b67bcd6ed93197c1f5f5a21f49'
  fn: seller()(address)
  is: '0x0d85d9085e9fc21e4efa965d3c7ba5ec6ef8fdd4'
  says: sibling clone 0xc99922cf's seller is 0x0d85d908, not the account that sent its release
  for:
  - notes
- id: rel-36fa
  tx: '0x2ce6dd5b7393d656aa6b23773fea039712233d46e234eba8c60cdf410e3d8828'
  to: '0x36facf2fd0549b5bdcd3a12fb93af2850848e5a5'
  ok: true
  says: a successful releaseFunds on sibling clone 0x36facf2f; its sender, readable in the transaction, is the escrows'
    owner account 0xf08153f2
  for:
  - notes
- id: rel-36fa-owner
  call: '0x36facf2fd0549b5bdcd3a12fb93af2850848e5a5'
  fn: owner()(address)
  is: '0xf08153f2340b32e011f70e316896e81362939acd'
  says: sibling clone 0x36facf2f has the same owner 0xf08153f2
  for:
  - notes
- id: rel-36fa-seller
  call: '0x36facf2fd0549b5bdcd3a12fb93af2850848e5a5'
  fn: seller()(address)
  is: '0x13046ab892b3f4d3f188d4e029196251583e855e'
  says: sibling clone 0x36facf2f's seller is 0x13046ab8, not the account that sent its release
  for:
  - notes
- id: release-any
  source: '0xefc8761335c1ceafcb58f5b6b61980952aab2036'
  file: ERC20Escrow.sol
  lines:
  - 617
  - 623
  has: onlyWithBuyerSignature(releaseMsgHash, _signature)
  says: releaseFunds checks only the buyer's signature, not who calls
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-52, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-16 (own-signature-only-exit), INFORMATIONAL, settling the owners'' question from #209.
    releaseFunds accepts the buyer''s ECDSA release signature from any caller (lines 617-623), so the lead''s test
    was who submits releases. The three releases recorded on this code''s other clones (0x79d94719 to 0xb868fa22,
    0xae51dc93 to 0xc99922cf, 0x2ce6dd5b to 0x36facf2f; the only four clones in XATU) were each sent by 0xf08153f2,
    the owner of all four escrows and neither their buyer nor their seller; no seller ever submitted one. Nothing
    shows a seller delivering against a held release, so it stays the buyer''s own exit, a notice. whose users (the
    deposit and the 1 USDC held). Checks added for the sibling releases, their owner and seller, and the caller-free
    release; the refuter''s earlier unsure answer is kept as refute-before-edit.json.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: releaseFunds pays the seller only on an ECDSA signature recovering to the stored buyer, with no ERC-1271 path, and the seller can refund directly. The recorded sibling releases were submitted by the escrows' owner, not a seller, so no held signature is shown to be relied on: a PQ-16 notice at INFORMATIONAL. whose users is backed by the deposit and balance checks."
  claims: "6a20073453ec6ff38182dbb0786c03a6b1b110b643de951b404be9944acab22b"
related: []
---

## What happens

This escrow holds a 1 USDC deposit, still open, and pays the seller when the buyer's ECDSA signature is submitted. If the buyer's account takes real code first, that signature stops counting; the seller can still refund the buyer, or the mediator split it on the seller's signature.

## Evidence

- [releaseFunds](https://etherscan.io/address/0xefc8761335c1ceafcb58f5b6b61980952aab2036#code) pays the seller only if the ECDSA signature recovers to the stored buyer.
- The escrow is funded and open, holding 1 USDC; [the buyer](https://etherscan.io/address/0x4c14bcb41367b7d466a2c448444b05f0cf0124d1) and the seller have no code.
- [refund](https://etherscan.io/address/0xefc8761335c1ceafcb58f5b6b61980952aab2036#code) lets the seller return the deposit; resolveDispute lets the mediator split it on the buyer's or seller's signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of ERC20Escrow at 0xefc87613. releaseFunds (lines 617-632) runs onlyWithBuyerSignature (lines 500-507): the personal_sign hash of the fixed releaseMsgHash is recovered with OpenZeppelin ECDSA (ecrecover, line 433) and must equal the stored buyer; it then pays the deposit less the fee to the seller and the fee to the mediator. The buyer is written only by init (line 574), which runs once (onlyUninitialized). There is no direct release by the buyer. refund (lines 606-615) is seller-only and returns the deposit to the buyer. resolveDispute (lines 634-656) is mediator-only and needs a signature over resolveMsgHash that recovers to the buyer or the seller; the mediator then picks the split. setOwner and setMediator (lines 658-666) are owner-only. At the block: status PAID, funded, not completed, 1 USDC held, deposit 1 USDC; buyer 0x4c14bcb4 and seller 0x880a42ae have no code (nonce 5 each); the owner 0xf08153f2 is an account without code (nonce 228); the mediator 0x789d0c1e is a contract whose code holds the escrow's resolveDispute selector and whose owner() is the same account.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: the old claim that the trusted key is the owner: the recovered address is compared with the buyer (line 503) or the buyer or seller (line 513), never with owner; the owner only sets the owner and the mediator (lines 658-666). So no stored key can be rotated, and the root issue is the buyer's own signature.
- Ruled out: an ERC-1271 path for a buyer with code: the modifiers use ECDSA.recover only (lines 500-517).
- Ruled out: locked funds: the seller releases the deposit to the buyer with refund by a direct call, and the mediator can resolve on the seller's signature, so a migrated buyer locks nothing while the seller or the mediator acts.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas through the Solidity ecrecover builtin, and the dossier lists no replays.
- Ruled out: an unused implementation: this address is an initialized, funded clone, not the implementation.
- Ruled out: A seller who delivers against a release it already holds (signature-rechecked, PQ-15): releaseFunds takes the buyer's signature from any caller (lines 617-623), but each of the three releases recorded on this code's other clones (0x79d94719, 0xae51dc93, 0x2ce6dd5b) was sent by the account that owns all four escrows (0xf08153f2), never by a seller, so nothing on chain shows a seller acting on a held release; the buyer's signature stays the buyer's own exit (PQ-16). Who signs when, off chain, is not visible.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

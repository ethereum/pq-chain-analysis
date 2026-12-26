---
id: erc20escrow-fe90f595-own-signature-only-exit
format: 2
title: Escrow seller who takes real code cannot authorise a mediator ruling
status: confirmed
severity: INFORMATIONAL
justification: 'A dispute needs a party''s signature; the mediator who sends it is an arbitrator, so no party can count on it to vouch.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe90f59568db9043b461b40a19af5fe33763006e'
  name: ERC20Escrow
  code: verified
  code_url: https://etherscan.io/address/0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1#code
  proxy_of: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  copies: 13
  family: "0xbf7d11ce8ba66bb5bddc8112ccd43b52908b2a1e087eb7bcba51da1ba5b7b034"
  upgradeable: 'no'
  admin: '0xf08153f2340b32e011f70e316896e81362939acd'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Ask the seller to settle this escrow, by refund or by signing a mediator ruling, before moving its account
  to real code.
evidence_level: source
checks:
- id: dai-bal
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfe90f59568db9043b461b40a19af5fe33763006e'
  is: '1015000000000000000'
  says: the escrow holds 1.015 DAI at the block
  for:
  - evidence-2
  - what
  - whose
- id: token
  call: '0xfe90f59568db9043b461b40a19af5fe33763006e'
  fn: token()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: the escrow's token is DAI
  for:
  - evidence-2
  - what
  - whose
- id: status
  call: '0xfe90f59568db9043b461b40a19af5fe33763006e'
  fn: status()(uint8)
  is: 1
  says: the escrow is in state PAID
  for:
  - evidence-2
  - what
  - whose
- id: funded
  call: '0xfe90f59568db9043b461b40a19af5fe33763006e'
  fn: funded()(bool)
  is: true
  says: the escrow is funded
  for:
  - evidence-2
  - what
  - whose
- id: completed
  call: '0xfe90f59568db9043b461b40a19af5fe33763006e'
  fn: completed()(bool)
  is: false
  says: the escrow is not completed
  for:
  - evidence-2
  - what
- id: deposit-amount
  call: '0xfe90f59568db9043b461b40a19af5fe33763006e'
  fn: depositAmount()(uint256)
  is: '1015000000000000000'
  says: the deposit is 1.015 DAI
  for:
  - evidence-2
  - what
  - whose
- id: initialized
  call: '0xfe90f59568db9043b461b40a19af5fe33763006e'
  fn: initialized()(bool)
  is: true
  says: the escrow has been initialized
  for:
  - notes
- id: buyer
  call: '0xfe90f59568db9043b461b40a19af5fe33763006e'
  fn: buyer()(address)
  is: '0xe74c887f54746aba7991a61dc55852f3c0cfdc24'
  says: the stored buyer
  for:
  - evidence-2
  - what
- id: buyer-code
  code: '0xe74c887f54746aba7991a61dc55852f3c0cfdc24'
  is: contract
  bytes: 230
  says: the buyer's account holds real code, a 230-byte contract
  for:
  - evidence-2
  - justification
  - what
- id: seller
  call: '0xfe90f59568db9043b461b40a19af5fe33763006e'
  fn: seller()(address)
  is: '0x515f7eb15f2c2298abb802fa49c446c9a97026f4'
  says: the stored seller
  for:
  - evidence-2
  - what
- id: seller-code
  code: '0x515f7eb15f2c2298abb802fa49c446c9a97026f4'
  is: empty
  says: the seller's account holds no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: seller-nonce
  nonce: '0x515f7eb15f2c2298abb802fa49c446c9a97026f4'
  min: 1
  says: the seller's account has sent transactions, so its key is live
  for:
  - action
- id: owner
  call: '0xfe90f59568db9043b461b40a19af5fe33763006e'
  fn: owner()(address)
  is: '0xf08153f2340b32e011f70e316896e81362939acd'
  says: the escrow's owner
  for:
  - evidence-3
- id: owner-code
  code: '0xf08153f2340b32e011f70e316896e81362939acd'
  is: empty
  says: the owner's account holds no code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0xf08153f2340b32e011f70e316896e81362939acd'
  min: 1
  says: the owner's account is a live key that has sent transactions
  for:
  - evidence-3
- id: mediator
  call: '0xfe90f59568db9043b461b40a19af5fe33763006e'
  fn: mediator()(address)
  is: '0x789d0c1ec4efa2ca9d7c4000f4e14c43743908e6'
  says: the stored mediator
  for:
  - evidence-3
- id: mediator-code
  code: '0x789d0c1ec4efa2ca9d7c4000f4e14c43743908e6'
  is: contract
  says: the mediator is a contract
  for:
  - evidence-3
- id: med-owner
  call: '0x789d0c1ec4efa2ca9d7c4000f4e14c43743908e6'
  fn: owner()(address)
  is: '0xf08153f2340b32e011f70e316896e81362939acd'
  says: the mediator's owner is the escrow's owner
  for:
  - evidence-3
  - justification
  - what
- id: med-gate
  call: '0x789d0c1ec4efa2ca9d7c4000f4e14c43743908e6'
  fn: resolveDispute(address,bytes,uint8)
  args:
  - '0xfe90f59568db9043b461b40a19af5fe33763006e'
  - 0x
  - 0
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: the mediator's resolveDispute refuses callers other than its owner
  for:
  - evidence-3
  - justification
  - what
- id: med-call
  call: '0x789d0c1ec4efa2ca9d7c4000f4e14c43743908e6'
  fn: resolveDispute(address,bytes,uint8)
  args:
  - '0xfe90f59568db9043b461b40a19af5fe33763006e'
  - 0x
  - 0
  from: '0xf08153f2340b32e011f70e316896e81362939acd'
  reverts_with: 'ECDSA: invalid signature length'
  says: from its owner the mediator reaches the escrow's resolveDispute and reverts in its ECDSA check
  for:
  - evidence-3
- id: med-sel
  bytecode: '0x789d0c1ec4efa2ca9d7c4000f4e14c43743908e6'
  has: 63508fe583
  says: the mediator's code holds the escrow's resolveDispute selector
  for:
  - evidence-3
- id: resolve-med
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  lines:
  - 291
  - 294
  has: require(msg.sender == mediator
  says: resolveDispute admits only the stored mediator as its caller
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: resolve-only-med
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  lines:
  - 396
  - 405
  has: onlyMediator
  says: resolveDispute carries the onlyMediator modifier
  for:
  - evidence-1
  - what
- id: participant
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  lines:
  - 271
  - 279
  has: signer == buyer || signer == seller,
  says: the dispute signature must recover to the stored buyer or seller
  for:
  - action
  - evidence-1
  - what
- id: ecrecover
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  line: 213
  has: address signer = ecrecover(hash, v, r, s);
  says: signatures are recovered with the ecrecover precompile alone
  for:
  - evidence-1
  - what
- id: buyer-sig
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  lines:
  - 262
  - 269
  has: .recover(signature) == buyer,
  says: releaseFunds accepts only a signature that recovers to the stored buyer
  for:
  - evidence-1
- id: release-buyer
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  lines:
  - 379
  - 385
  has: onlyWithBuyerSignature(releaseMsgHash, signature)
  says: releaseFunds pays the seller only on the buyer's signature
  for:
  - evidence-1
- id: refund
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  lines:
  - 368
  - 377
  has: token.safeTransfer(buyer, depositAmount());
  says: refund, seller-only, returns the deposit to the buyer
  for:
  - action
  - evidence-3
  - what
- id: only-seller
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  lines:
  - 281
  - 284
  has: require(msg.sender == seller
  says: refund admits only the stored seller as its caller
  for:
  - action
  - evidence-3
  - what
- id: init-buyer
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  lines:
  - 319
  - 349
  has: buyer = _buyer;
  says: init writes the buyer and seller once
  for:
  - notes
- id: init-once
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  lines:
  - 296
  - 300
  has: require(initialized == false
  says: the guard at lines 296-300 blocks a second init call
  for:
  - notes
- id: setters
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  lines:
  - 420
  - 428
  has: function setOwner(address _newOwner) external onlyOwner {
  says: setOwner and setMediator are owner-only and change only owner and mediator
  for:
  - notes
- id: deposit-pulls
  source: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  file: ERC20Escrow.sol
  line: 359
  has: token.safeTransferFrom(msg.sender, address(this), depositAmount());
  says: the deposit is pulled from the depositor into the escrow
  for:
  - whose
- id: no-1271
  bytecode: '0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - evidence-2
  - justification
  - what
- id: "pays"
  source: "0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1"
  file: "ERC20Escrow.sol"
  line: 365
  has: "token.safeTransfer(mediator, fee.mul(2));"
  says: "the mediator is paid the same fee whichever way it decides"
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe90f595, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC20Escrow clone (proxy_of implementation 0x41d9a0a9 verified; admin/owner 0xf08153f2 EOA nonce
    228): releaseFunds (379-394) needs the stored buyer''s ECDSA signature (onlyWithBuyerSignature, 262-269); resolveDispute
    (396-418) is onlyMediator and onlyWithParticipantSignature (271-279), requiring the recovered signer to be the
    stored buyer or seller; refund (368-377) is onlySeller and returns the deposit to the buyer. init writes buyer
    and seller once; setOwner/setMediator are onlyOwner and never change them. At the block: status PAID, funded,
    not completed, 1.015 DAI (users'' deposit); buyer 0xe74c887f is a 230-byte contract, seller 0x515f7eb1 is an
    EOA (nonce 85); the mediator''s resolveDispute is owner-gated and the mediator''s owner is the escrow owner.
    If the seller takes real code its signature stops recovering (the buyer''s already does), so the mediator cannot
    resolve the dispute; only the mediator''s owner submits the ruling and the seller''s code cannot run first to
    vouch (unfixed: no-vouch). The seller can still refund directly. Moved from rotate-signer-before-migrating to
    own-signature-only-exit, PQ-16 INFORMATIONAL, impact funds-locked, confirmed (source). Refuter agreed with no
    objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: resolveDispute is onlyMediator and requires an ECDSA signature recovering to the buyer or seller, refund is onlySeller, and the escrow holds 1.015 DAI."
  claims: "77f2da431d4f6ef4f6cf1a7cef9ddaedbf91ae680537aaeb3128400961d8fbca"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. Only the mediator sends resolveDispute and it chooses the outcome, so by the owner's ruling it stays a set party even though it is paid a fee: no-vouch stays."
  claims: "0ae4f0638d3530995c4fbeb11a3567f8f6279687b9a14a0ecece16b0050b01c4"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "cda6bfd861302a26b7c9a2bb0e1422987a770c6939a87d331b29b40985130472"
related: []
---

## What happens

This open escrow holds 1.015 DAI; the buyer's account has real code, the seller's is an EOA. Only the mediator resolves a dispute, on a buyer or seller ECDSA signature, and it chooses the outcome. A seller with real code could not sign one. The seller can still refund.

## Evidence

- [releaseFunds](https://etherscan.io/address/0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1#code) pays the seller only on the buyer's signature, and [resolveDispute](https://etherscan.io/address/0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1#code) runs only for the mediator, on an ECDSA signature that recovers to the buyer or the seller.
- The [escrow](https://etherscan.io/address/0xfe90f59568db9043b461b40a19af5fe33763006e) is funded and not completed, holding 1.015 DAI; [the buyer](https://etherscan.io/address/0xe74c887F54746abA7991A61dC55852f3c0cFdC24) has real code and [the seller](https://etherscan.io/address/0x515f7Eb15F2c2298ABB802FA49c446C9a97026f4) is an EOA; an EIP-7702 delegation still recovers.
- [The mediator](https://etherscan.io/address/0x789D0C1Ec4EFA2CA9d7c4000f4e14c43743908E6)'s owner alone can make that call, and [refund](https://etherscan.io/address/0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1#code) lets the seller return the deposit to the buyer.

## Reviewer notes

### Mechanism

ERC20Escrow clone; code at 0x41d9a0a9706d7c1df5df43ddd1dae6edbde73fc1. releaseFunds (379-394) needs onlyWithBuyerSignature (262-269): ECDSA.recover (213) over releaseMsgHash must equal the stored buyer. resolveDispute (396-418) is onlyMediator (291-294, 402) and onlyWithParticipantSignature (271-279): the signer must be the stored buyer or seller. refund (368-377) is onlySeller (281-284) and sends depositAmount() to the buyer. init (319-349) writes buyer and seller once (guard 296-300); setOwner/setMediator (420-428) are onlyOwner and never change them; initialized() is true. At the block: status PAID, funded, not completed, 1.015 DAI; buyer 0xe74c887F is a contract (230 bytes); seller 0x515f7Eb1 has no code (nonce 85); owner 0xF08153F2 is an EOA (nonce 228) and owner() of mediator 0x789D0C1E. The mediator's resolveDispute is owner-gated (a non-owner call reverts Ownable: caller is not the owner) and calls the escrow's resolveDispute (from the owner it reverts in the escrow's ECDSA check). Only the mediator's owner sends resolveDispute. It is an arbitrator who chooses the outcome, so it stays a set party although _releaseFees pays it, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The buyer has real code; if the seller takes real code, both signatures recover nothing. The seller can still call refund directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a party with real code: the modifiers use ECDSA.recover only (lines 262-279) and the implementation holds no ERC-1271 selector.
- Ruled out: The old rotate-signer issue: the recovered address is compared with the stored buyer (line 265) or buyer or seller (line 275), never the owner; init writes buyer and seller once (initialized() is true) and setOwner/setMediator (lines 420-428) change only owner and mediator.
- Ruled out: A signature re-checked after another party acted on it: both checks run in the same call that uses the signature; no stored signature is checked later.
- Ruled out: An unused implementation or dormant escrow: this clone is initialized, funded, status PAID and not completed, holding 1.015 DAI.
- Ruled out: A live buyer path: releaseFunds needs the buyer's signature (lines 262-269, 379-385), and the buyer's account already holds real code, so under the change it recovers nothing.
- Ruled out: Locked funds without remedy: the seller can call refund directly (lines 368-377), returning the deposit to the buyer.
- Ruled out: Copies: the dossier lists no other address running this code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: stays no-vouch, the mediator decides the dispute and its fee does not count.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

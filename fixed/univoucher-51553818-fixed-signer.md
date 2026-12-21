---
id: univoucher-51553818-fixed-signer
format: 2
title: UniVoucher gift cards cannot be redeemed once a card's key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a card's address takes real code; nothing replaces a card's key, but its creator can
  cancel it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  name: UniVoucher
  code: verified
  code_url: https://etherscan.io/address/0x51553818203e38ce0e78e4da05c07ac779ec5b58#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0898b609c1aeff4dd53f0548d42780fb297534a1'
value:
  usd: 6
  whose: mixed
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell card holders to redeem a card before moving its address to real code; its creator can cancel and reissue
  it.
evidence_level: source
checks:
- id: ecdsa
  source: '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  file: contracts/UniVoucher.sol
  line: 303
  has: address signer = ethSignedMessageHash.recover(signature);
  says: redeemCard recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  file: contracts/UniVoucher.sol
  line: 306
  has: require(signer == slotId, "Invalid signature");
  says: the recovered signer must equal the card's slot address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: slotset
  source: '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  file: contracts/UniVoucher.sol
  lines:
  - 255
  - 262
  has: require(_isEmptyString(slotToCard[slotId]), "Slot ID already used");
  says: the slot address is set once when the card is created and cannot be reused
  for:
  - justification
  - what
- id: cancel
  source: '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  file: contracts/UniVoucher.sol
  lines:
  - 354
  - 358
  has: slot.creator == msg.sender ||
  says: the card's creator can cancel it at any time by a direct call
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0x2b62030129831b9e7cb847ec739e3dd6f7e778a31d18e62195f9fbed3cbed3cb'
  to: '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  ok: true
  says: a real redeemCard call that succeeded
  for:
  - evidence-2
- id: active
  call: '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  fn: getCardData(string)(bool)
  args:
  - '10136'
  is: true
  says: card 10136 is still active
  for:
  - evidence-3
  - whose
- id: slot
  call: '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  fn: cardToSlot(string)(address)
  args:
  - '10136'
  is: '0xaab569de273d9450e0f598c83b1c75ea31b561de'
  says: card 10136's slot address
  for:
  - evidence-3
- id: slotcode
  code: '0xaab569de273d9450e0f598c83b1c75ea31b561de'
  is: empty
  says: card 10136's address has no code
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  is: 2617789900001010
  says: the contract holds 0.00262 ETH
  for:
  - whose
- id: feeeth
  call: '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  fn: accumulatedFees(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 287799900000010
  says: 0.000288 ETH of it is the owner's fees; the rest backs active cards
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  is: 1095000
  says: the contract holds 1.095 USDC
  for:
  - whose
- id: feeusdc
  call: '0x51553818203e38ce0e78e4da05c07ac779ec5b58'
  fn: accumulatedFees(address)(uint256)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: 1095000
  says: all of the USDC is the owner's fees
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-51553818, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To fixed-signer, INFORMATIONAL PQ-17: each UniVoucher card is redeemed only with an ECDSA signature
    from the card''s own address, set once at creation; the creator can still cancel by direct call. Author and
    refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemCard recovers with ECDSA (line 303) and requires signer == slotId (306); slotId is set once at creation (255-262); creator can cancel (354-358); card 10136 active, slot has no code"
  claims: "05691f1afeae8da3a510ce5a219d7ab5029422aecc169a9ec3c43ec8e01a9b88"
related: []
---

## What happens

UniVoucher holds gift cards in ETH or tokens. A card is redeemed with an ECDSA signature that must recover to the card's own address, fixed when the card is made. Once that address has real code, the card cannot be redeemed; an EIP-7702 delegation keeps working, and the creator can still cancel.

## Evidence

- [redeemCard](https://etherscan.io/address/0x51553818203e38ce0e78e4da05c07ac779ec5b58#code) recovers the signature with ECDSA and requires it to equal the card's address.
- [A real redemption](https://etherscan.io/tx/0x2b62030129831b9e7cb847ec739e3dd6f7e778a31d18e62195f9fbed3cbed3cb) of a card through redeemCard succeeds.
- [Card 10136](https://etherscan.io/address/0x51553818203e38ce0e78e4da05c07ac779ec5b58#readContract) is still active, and its address has no code.

## Reviewer notes

### Mechanism

redeemCard (lines 290-340) looks up the card's slot address in cardToSlot, recovers the signer of an eth-signed hash of the card ID and recipient with OpenZeppelin ECDSA (line 303) and requires signer == slotId (line 306), then pays the card to the recipient. The slot address is written once in _createCard (lines 261-262) and a slot can never be reused (line 255); no function changes it. cancelCard and bulkCancelCards (lines 354-358, 592-596) let the card's creator take the card back at any time by a direct call, and the owner after 1,825 days. At the block nine cards are active (cards 10116 to 10136 among them) holding 0.00233 ETH; the remaining 0.000288 ETH and all 1.095 USDC are accumulated fees, which only the owner withdraws.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old note's claim that the signer is the owner: the recovered address is compared with each card's slot address (line 306), never with owner().
- Ruled out: an ERC-1271 or code-size path for a slot with code: redeemCard has none (lines 290-340).
- Ruled out: a rated finding for a holder that relied on the card: the creator, who also made the card's key, can already cancel and take the card back without migrating (lines 354-358), so migrating adds nothing.
- Ruled out: a fixed gas amount: the recovery goes through the ECDSA library with all gas, and the dossier lists no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

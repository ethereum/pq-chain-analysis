---
id: strikerscore-dcaad9fd-entry-by-own-signature-only
format: 2
title: CryptoStrikers makers whose accounts take real code can no longer offer trades
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  name: StrikersCore
  code: verified
  code_url: https://etherscan.io/address/0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x11cb02e2a07a94542a367bff7ee847451a75fa37'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Warn traders that an account with real code can no longer offer trades here, and fills others' only via
  the 2018 receiver hook.
evidence_level: source
checks:
- id: fill
  source: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  file: StrikersCore.sol
  line: 1478
  has: function fillTrade(
  says: a taker fills a maker's signed trade with fillTrade
  for:
  - what
- id: nomaker
  source: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  file: StrikersCore.sol
  line: 1491
  has: require(_maker != msg.sender, "You can't fill your own trade.");
  says: the maker cannot send the fill of its own trade
  for:
  - action
  - evidence-1
  - what
  - justification

- id: taker
  source: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  file: StrikersCore.sol
  line: 1492
  has: require(_taker == address(0) || _taker == msg.sender
  says: the sender of the fill is the taker
  for:
  - what
  - justification

- id: sig
  source: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  file: StrikersCore.sol
  line: 1511
  has: require(isValidSignature(_maker, tradeHash, _v, _r, _s), "Invalid signature.");
  says: the fill requires the maker's signature of the trade
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  file: StrikersCore.sol
  lines:
  - 1586
  - 1598
  has: return _signer == ecrecover(keccak256(packed), _v, _r, _s);
  says: the signature counts only when ecrecover returns the maker; no other path
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swap
  source: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  file: StrikersCore.sol
  lines:
  - 1520
  - 1521
  has: safeTransferFrom(msg.sender, _maker, _submittedCardId);
  says: the maker's card goes to the sender and the sender's card to the maker
  for:
  - action
  - what
  - whose
  - justification

- id: transfer
  source: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  file: StrikersCore.sol
  line: 419
  has: function transferFrom(address _from, address _to, uint256 _tokenId) public canTransfer(_tokenId) {
  says: a card's owner moves it by a direct call without a signature
  for:
  - justification
- id: paused
  call: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  fn: paused()(bool)
  is: 'false'
  says: trading is not paused at the block
  for:
  - notes
- id: fullgas
  bytecode: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  has: 6000865af1
  says: the precompile call forwards all remaining gas
  for:
  - notes
- id: is-contract
  source: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  file: StrikersCore.sol
  line: 568
  has: if (!_to.isContract()) {
  says: the receiver callback is skipped only for a recipient without code
  for:
  - action
  - what
- id: legacy-receiver
  source: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  file: StrikersCore.sol
  lines:
  - 571
  - 572
  has: return (retval == ERC721_RECEIVED);
  says: a recipient with code must return the magic value from onERC721Received(address,uint256,bytes)
  for:
  - action
  - what
- id: legacy-magic
  source: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  file: StrikersCore.sol
  line: 298
  has: bytes4 constant ERC721_RECEIVED = 0xf0b9e5ba;
  says: the magic value is the 2018 0xf0b9e5ba, not today's 0x150b7a02
  for:
  - action
  - what
- id: safe-require
  source: '0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e'
  file: StrikersCore.sol
  line: 476
  has: require(checkAndCallSafeTransfer(_from, _to, _tokenId, _data));
  says: a wrong answer reverts the safe transfer
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dcaad9fd, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: a 7702 delegation keeps the signature recovering, but a fill also calls the maker''s
    legacy onERC721Received(address,uint256,bytes) (lines 568-572, 1521); the card should say the delegate must
    answer 0xf0b9e5ba for its offers to fill; action: an account with code can fill others'' offers only if it answers
    the legacy onERC721Received with 0xf0b9e5ba (lines 1520, 568-572); the warning should say so instead of ''only
    fill others'' offers'' (the card was edited after this answer)'
- who: reader-188, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CryptoStrikers StrikersCore: fillTrade counts a maker''s signed offer only when ecrecover returns
    the maker (line 1597; no ERC-1271), and the maker can never send the fill (line 1491), so the taker does. PQ-21
    INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209). Corrections
    by the reader on the refuter''s objections: what-2 now says a 7702 delegate''s offers fill only if it answers
    the 2018 onERC721Received hook (0xf0b9e5ba, lines 568-572 and 1521), and the action says an account with code
    fills others'' offers only through that hook; the refuter''s is-contract, legacy-receiver, legacy-magic and
    safe-require checks were added, and what-1 and what-3 shortened to fit 300 characters.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. CryptoStrikers StrikersCore: fillTrade counts a maker's signed offer only when ecrecover returns the maker (line 1597; no ERC-1271), and the maker can never send the fill (line 1491), so the taker does. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209). Corrections by the reader on the refuter's objections: what-2 now says a 7702 delegate's offers fill only if it answers the 2018 onERC721Received hook (0xf0b9e5ba, lines 568-572 and 1521), and the action says an account with code fills others' offers only through that hook; the refuter's is-contract, legacy-receiver, legacy-magic and safe-require checks were added, and what-1 and what-3 shortened to fit 300 characters."
  claims: "12b79a2c3ea22304cbe971a0d074f0dc36df92759a6ec29cda8483f0662eb150"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the taker loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "ea27f457fad5a3437cf35910d0c487cf0f4f622911d6e5c725b36775fe4f48e5"

related: []
---

## What happens

Card owners sign trade offers off chain; another user fills one and the cards swap. The taker sends the fill and loses the trade if the maker's signature fails, so it can call the maker's wallet first. The maker can still fill others' offers and transfer its cards.

## Evidence

- [fillTrade](https://etherscan.io/address/0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e#code) bars the maker from sending the fill and requires the maker's own signature.
- [isValidSignature](https://etherscan.io/address/0xdcaad9fd9a74144d226dbf94ce6162ca9f09ed7e#code) compares the maker with the address ecrecover returns, with no ERC-1271 path.

## Reviewer notes

### Mechanism

fillTrade (lines 1478-1525) is sent by the taker: line 1491 refuses msg.sender equal to the maker, line 1492 requires msg.sender to be the named taker when one is set. Line 1511 requires isValidSignature(_maker, tradeHash, v, r, s), which (line 1597) compares _maker with ecrecover of the eth_sign hash; there is no ERC-1271 or code-size branch. On success the maker's card goes to the sender and the sender's card to the maker (lines 1520-1521). No other function moves two cards atomically; cancelTrade (line 1533) only lets the maker cancel. A maker whose account takes real code gets an empty recovery under EIP-8151, so its offers cannot be filled; it can still fill others' offers (no signature is checked for the taker) and move its cards with transferFrom (line 419). The taker sends the call and loses by it (the trade fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The ecrecover call forwards all remaining gas (GAS before CALL), so no fixed gas amount breaks with nobody migrating. The contract is not paused at the block, and its owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (PUSH1 0, DUP7, GAS, CALL in the runtime code).
- Ruled out: an ERC-1271 or second path for a maker with code: isValidSignature (lines 1586-1598) has none.
- Ruled out: a direct path for the same act: transferFrom moves one card, not an atomic swap, and fillTrade refuses the maker as sender (line 1491).
- Ruled out: a signature rechecked later: the taker acts in the same call that checks the signature, and the maker can cancel an open offer (line 1533), so no party relies on it before the check.
- Ruled out: a closed path: paused() is false at the block and the contract is not upgradeable.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.

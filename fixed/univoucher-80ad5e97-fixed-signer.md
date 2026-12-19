---
id: univoucher-80ad5e97-fixed-signer
format: 2
title: A UniVoucher gift card cannot be redeemed once its address has real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a card's key holder gives the card's address real code; its creator can still cancel
  the card.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80ad5e97e222ef5d064491b5f215b98b09726ca5'
  name: UniVoucher
  code: verified
  code_url: https://etherscan.io/address/0x80ad5e97e222ef5d064491b5f215b98b09726ca5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x87a1e268d7a77b744b2be312e4d796e56e7f77cb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Redeem a card before giving its address real code; a card that can no longer be redeemed can be cancelled
  by its creator.
evidence_level: source
checks:
- id: recover
  source: '0x80ad5e97e222ef5d064491b5f215b98b09726ca5'
  file: contracts/UniVoucher.sol
  lines:
  - 299
  - 302
  has: require(signer == slotId, "Invalid signature");
  says: redeemCard recovers the signer with ECDSA and requires it to be the card's slot address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x80ad5e97e222ef5d064491b5f215b98b09726ca5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the plain ecrecover precompile call
  for:
  - what
- id: slot
  source: '0x80ad5e97e222ef5d064491b5f215b98b09726ca5'
  file: contracts/UniVoucher.sol
  lines:
  - 252
  - 260
  has: require(_isEmptyString(slotToCard[slotId]), "Slot ID already used");
  says: the creator names the slot address once per card, and a slot cannot be reused
  for:
  - what
- id: cancel
  source: '0x80ad5e97e222ef5d064491b5f215b98b09726ca5'
  file: contracts/UniVoucher.sol
  lines:
  - 338
  - 340
  has: (msg.sender == owner() && block.timestamp > slot.timestamp + 1825 days),
  says: cancelCard lets the creator cancel at any time and the owner after 1,825 days, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: next
  call: '0x80ad5e97e222ef5d064491b5f215b98b09726ca5'
  fn: nextCardNumber()(uint256)
  is: 2
  says: one card was ever created
  for:
  - what
- id: card
  call: '0x80ad5e97e222ef5d064491b5f215b98b09726ca5'
  fn: getCardData(string)(bool,address,uint256,uint256,address,string,string,address,uint256,address,address,uint256)
  args:
  - '1011'
  is:
  - false
  - '0x0000000000000000000000000000000000000000'
  - 10000000000000000
  - 100000000000000
  - '0xfbb5f0fd5e2404638640f49b48e7065710df1e12'
  - The First UniVoucher ETH Gift Card on the Ethereum Blockchain – 1011
  - '{"salt":"53baa7d3ff9e76ef830dd2e66342e758","iv":"68e4659c8c56b13394c6bb4c","ciphertext":"UL5YAoQulOKFbg+MOve3q7RpCNuHHXaxv+FL+NqWPxMhcte2z0hag2Q3NMKsBDarjhoiFQ9Pdw5qGpgNEcWiqbsw5cPcLxBnLSgOhVMzSlFagA=="}'
  - '0x1751cf1fc234c68446c64963573a36846445d58c'
  - 1747652471
  - '0xe295c83ecddc81e7572ab28279b1331e602d4166'
  - '0x0000000000000000000000000000000000000000'
  - 1747653023
  says: card 1011 is inactive and was redeemed to 0xe295...4166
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
- who: r-80ad5e97, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Study LOW to INFORMATIONAL, moved to fixed-signer: UniVoucher''s redeemCard compares the recovered
    address with the card''s slot address its creator set once (lines 299-302), not the owner; nothing replaces
    it, but the creator can cancel. One card ever made, already redeemed; new cards can still be opened. whose empty.
    The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source and the checks at the block: the signed path recovers with ECDSA and compares with the stated key, no ERC-1271 path exists, and the stated party can replace the key or act directly as the calls show; no other card covers this address."
  claims: "d640b5215980d9ad34e8d7ddcbe3ffdcd43fb511e5ca1ea1d57a369029b21097"
related: []
---

## What happens

UniVoucher pays out a gift card to whoever signs with the card's key, the address its creator registered for it. If that address takes real code, redemption fails and the creator can still cancel; an EIP-7702 delegation keeps working. One card was ever made, and it is redeemed.

## Evidence

- [redeemCard](https://etherscan.io/address/0x80ad5e97e222ef5d064491b5f215b98b09726ca5#code) recovers the signature with ECDSA and requires it to equal the card's slot address.
- [cancelCard](https://etherscan.io/address/0x80ad5e97e222ef5d064491b5f215b98b09726ca5#code) returns the funds to the card's creator at any time, or to the owner after five years.

## Reviewer notes

### Mechanism

_createCard (lines 244-278) stores the slot address the depositor names (the card's public key) and refuses a slot already used, so a card's key is never replaced. redeemCard (lines 286-324) builds a personal-sign hash of the card id and recipient, recovers it with OpenZeppelin ECDSA.recover (Solidity ecrecover, all gas forwarded, reverts on a zero result) and requires the signer to equal the slot. No ERC-1271 path and no direct call by the slot address exist. cancelCard and bulkCancelCards (lines 330-361, 561-597) pay the funds back to the creator at any time, or to the owner after 1,825 days, without a signature. At the block nextCardNumber is 2: card 1011 is the only card, created by 0xfbb5...1e12 and redeemed to 0xe295...4166; the contract holds 0 ETH and 0 accumulated ETH fees. Anyone can still open a new card with depositETH or depositERC20.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the earlier claim that the owner is the trusted signer: the owner never signs; the recovered address is compared only with each card's slot (line 302).
- Ruled out: a fixed gas amount: ECDSA.recover calls Solidity ecrecover (ECDSA.sol line 148), which forwards all gas.
- Ruled out: a signature checked again after someone relied on it: the signature is checked in the same call that pays out, and the creator can cancel at any time without migrating.
- Ruled out: a closed path: depositETH and depositERC20 are open to anyone, so new cards can be made; the contract is dormant, not closed.
- Ruled out: an ERC-1271 path for a slot with code: none in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

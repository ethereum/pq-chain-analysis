---
id: mandelaverse-06444da2-signed-shortcut-lost
format: 2
title: Mandelaverse NFT holders with real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay stops for an account with real code; the same calls stay open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06444da294658d301d1fc74bc056fbe541399da6'
  name: Mandelaverse
  code: verified
  code_url: https://etherscan.io/address/0x06444da294658d301d1fc74bc056fbe541399da6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6e6cd8cbff21d7dc745970c7dee2a07c1f02b136'
value:
  usd: 2147
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call transfers and approvals directly, not through signed
  relayed calls.
evidence_level: source
checks:
- id: recover
  source: '0x06444da294658d301d1fc74bc056fbe541399da6'
  file: Mandelaverse.sol
  lines:
  - 451
  - 454
  has: ecrecover(
  says: verify requires the recovered address to equal the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x06444da294658d301d1fc74bc056fbe541399da6'
  file: Mandelaverse.sol
  lines:
  - 416
  - 417
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature passes, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x06444da294658d301d1fc74bc056fbe541399da6'
  file: Mandelaverse.sol
  line: 1889
  has: return ContextMixin.msgSender();
  says: the contract's notion of the caller comes from ContextMixin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mixin
  source: '0x06444da294658d301d1fc74bc056fbe541399da6'
  file: Mandelaverse.sol
  lines:
  - 107
  - 119
  has: sender = payable(msg.sender);
  says: a call not from the contract itself uses msg.sender as the caller
  for:
  - evidence-2
- id: transfer
  source: '0x06444da294658d301d1fc74bc056fbe541399da6'
  file: Mandelaverse.sol
  line: 1313
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom authorises the caller from _msgSender, so a direct call works
  for:
  - action
  - what
- id: approveall
  source: '0x06444da294658d301d1fc74bc056fbe541399da6'
  file: Mandelaverse.sol
  line: 1294
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for the direct caller
  for:
  - what
- id: onlyowner
  source: '0x06444da294658d301d1fc74bc056fbe541399da6'
  file: Mandelaverse.sol
  line: 603
  has: require(owner() == _msgSender()
  says: owner functions accept the owner's direct call
  for:
  - what
- id: cashout
  source: '0x06444da294658d301d1fc74bc056fbe541399da6'
  file: Mandelaverse.sol
  lines:
  - 1908
  - 1909
  has: payable(msg.sender).transfer(address(this).balance);
  says: the owner withdraws the whole ETH balance (mint payments)
  for:
  - whose
- id: owner
  call: '0x06444da294658d301d1fc74bc056fbe541399da6'
  fn: owner()(address)
  is: '0x6e6cd8cbff21d7dc745970c7dee2a07c1f02b136'
  says: the owner at the block
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x06444da294658d301d1fc74bc056fbe541399da6'
  is: '1190000000000000000'
  says: the contract holds 1.19 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06444da2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Mandelaverse NFT: the signed relayed-call path checks the named user''s ECDSA signature only;
    transfers, approvals and owner functions work by direct call. INFORMATIONAL PQ-19 notice, not LOW; the 1.19
    ETH is the owner''s mint income. Refuter agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (Mandelaverse.sol:451-454) is bare ecrecover; _msgSender returns msg.sender for direct calls (107-119), so transferFrom, setApprovalForAll and onlyOwner work directly"
  claims: "11fdde1df87a07385edb854d3261f73d68bfa038121840f7b44c62c2f78012f4"
related: []
---

## What happens

This NFT contract runs a call for a user when a relayer brings that user's ECDSA signature. A user whose account moves to real code loses this relay; an EIP-7702 delegation keeps working. Transfers, approvals and owner functions stay open to the user's own direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x06444da294658d301d1fc74bc056fbe541399da6#code) requires that ECDSA recovers the named user, then calls the contract as that user.
- [_msgSender](https://etherscan.io/address/0x06444da294658d301d1fc74bc056fbe541399da6#code) is the real caller for any call that does not come from the contract itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 388-420) builds a MetaTransaction with the user's nonce, requires verify to pass, bumps the nonce and calls address(this) with the function data and the user's address appended. verify (lines 444-460) requires signer != 0 and signer == ecrecover(EIP-712 hash, v, r, s). _msgSender (lines 1888-1889) uses ContextMixin.msgSender (lines 103-121), which reads the appended address only when msg.sender is the contract itself, else returns msg.sender. ERC721 transferFrom, approve, setApprovalForAll and Ownable's onlyOwner all use _msgSender, so each relayed act is also open by a direct call. At block 26,438,999 the sale is open (saleStarted true), 17 tokens are minted, the contract holds 1.19 ETH (17 x 0.07 ETH of mint payments) and its owner is an account without code; cashout sends the whole balance to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify has none (lines 444-460).
- Ruled out: a rated issue: no gas amount is fixed for the recovery and no signature held by another party is rechecked later; the dossier lists no replays.
- Ruled out: mintTo cannot be relayed (it uses msg.sender and needs payment), so minting is direct only and unaffected.
- Ruled out: funds locked by cashout's 2,300-gas transfer if the owner moves to real code: the owner can still call transferOwnership directly (line 622) and cash out from another address.
- Ruled out: use of the relay: no calls in the 90 days to the block; the relay's past use needs logs and is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

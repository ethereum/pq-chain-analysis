---
id: skyfrontier-oarai-icon-nft-662ffeb1-signed-shortcut-lost
format: 2
title: Oarai ICON NFT holders whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code, and the same transfers and approvals stay open by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  name: SkyFrontier_Oarai_ICON_NFT
  code: verified
  code_url: https://etherscan.io/address/0x662ffeb18353b137ac63540d842ef64e5187e4bc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f2c2346b2c18fa0609773a752cbf9d72e5d02af'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to transfer and approve by direct calls once their accounts take real code; signed relayed
  calls stop.
evidence_level: source
checks:
- id: name
  source: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  file: project:/contracts/SkyFrontier_ICON_NFT.sol
  line: 30
  has: contract SkyFrontier_Oarai_ICON_NFT is
  says: the contract in verified source is SkyFrontier_Oarai_ICON_NFT, an ERC721 token
  for:
  - what
- id: recover
  source: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  file: project:/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify() requires the user named in the call to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  file: project:/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check, the contract calls itself with the signer's address appended
  for:
  - evidence-1
  - justification
  - what
- id: mixin
  source: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  file: project:/contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is attributed to the appended address
  for:
  - what
- id: override
  source: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  file: project:/contracts/SkyFrontier_ICON_NFT.sol
  line: 215
  has: return ContextMixin.msgSender();
  says: the token uses that sender for _msgSender
  for:
  - what
- id: direct-sender
  source: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  file: project:/contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: any other call is attributed to its direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: setApprovalForAll acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-transfer
  source: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for _msgSender, the direct caller on a direct call
  for:
  - action
  - evidence-2
  - what
- id: pause-guard
  source: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  file: project:/contracts/SkyFrontier_ICON_NFT.sol
  line: 149
  has: internal whenNotPaused virtual override {
  says: every transfer, relayed or direct, stops while the token is paused
  for:
  - what
- id: no-1271
  bytecode: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: paused
  call: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block, so transfers run
  for:
  - what
- id: supply
  call: '0x662ffeb18353b137ac63540d842ef64e5187e4bc'
  fn: totalSupply()(uint256)
  args: []
  is: 180
  says: 180 tokens exist at the block, so holders have something to transfer
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-662ffeb1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SkyFrontier Oarai ICON NFT: relayed meta-transactions need the user''s ECDSA signature; direct
    transfers and approvals act for the caller; 180 tokens, not paused. Re-rated from LOW to INFORMATIONAL (PQ-19),
    a migration notice; confirmed. The refuter agreed after two reads. Correction by the reader: one evidence line
    was reworded; no claim changed.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the relay runs a call only for the ecrecover result, no ERC-1271 (recover, selfcall, no-1271); direct transfer and approve take the caller (direct-sender, direct-approve)"
  claims: "1aea926e8fc47ee9d6c275755167afdba65cfcac23b156bdd6adf1487edd1e01"
related: []
---

## What happens

This SkyFrontier Oarai ICON NFT lets holders transfer or approve tokens through a relayed call they sign with ECDSA. A holder whose account takes real code loses that signed call; direct calls keep working, and an EIP-7702 delegation still signs. Transfers are not paused at the block.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x662ffeb18353b137ac63540d842ef64e5187e4bc#code) runs a call for the address that ecrecover returns from the signature, and has no ERC-1271 path.
- [transferFrom, approve and setApprovalForAll](https://etherscan.io/address/0x662ffeb18353b137ac63540d842ef64e5187e4bc#code) take the direct caller when the call is not relayed.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds the struct from nonces[userAddress], requires verify(), which requires userAddress != 0 and userAddress == ecrecover of the EIP-712 hash (89-105), increments the nonce (52) and calls the contract itself with the user address appended (61-63). ContextMixin.msgSender (ContentMixin.sol 11-24) returns that appended address when msg.sender is the contract, else msg.sender; the token overrides _msgSender with it (main file 213-216). ERC721 approve, setApprovalForAll, transferFrom and safeTransferFrom, burn (through _beforeTokenTransfer, line 153) and onlyOwner all use _msgSender. The domain separator is set once in the constructor (58). No pause, window or cap sits on executeMetaTransaction itself; transfers and burns go through _beforeTokenTransfer, which is whenNotPaused (149) for both the relayed and the direct path, and the owner pauses and unpauses (133-139).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify() (NativeMetaTransaction.sol 89-105) calls ecrecover only, no source file declares isValidSignature, and the runtime code holds no 0x1626ba7e.
- Ruled out: a lost act: every relayed function reads _msgSender, which is msg.sender on a direct call (ContentMixin.sol 22), so a holder, or the owner for mint, pause and setBaseTokenURI, does the same act directly.
- Ruled out: a lost payment: the relayed self-call sends no ETH (61-63) and no function of the token reads msg.value, so nothing paid is lost with the signed path.
- Ruled out: an unused implementation: the address is not a proxy and its constructor set its own name and domain separator (main file 50-64).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

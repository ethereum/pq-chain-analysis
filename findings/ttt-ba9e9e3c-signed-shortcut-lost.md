---
id: ttt-ba9e9e3c-signed-shortcut-lost
format: 2
title: Time Travel Tots holders moving to real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder loses relayed calls and keeps direct ones.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba9e9e3c437ee98b88973b95e405fb5092939917'
  name: TTT
  code: verified
  code_url: https://etherscan.io/address/0xba9e9e3c437ee98b88973b95e405fb5092939917#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83958dbf0c21d469a52366873706dc1637cc9f78'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; they can still transfer and approve
  directly.
evidence_level: source
checks:
- id: recover
  source: '0xba9e9e3c437ee98b88973b95e405fb5092939917'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 99
  has: 'require(signer != address(0), "NativeMetaTransaction: INVALID_SIGNER"); return signer == ecrecover('
  says: a relayed request counts only if ecrecover returns the named user; there is no other way to authorise it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xba9e9e3c437ee98b88973b95e405fb5092939917'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: address(this).call( abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself with the signed call and the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xba9e9e3c437ee98b88973b95e405fb5092939917'
  file: contracts/ERC721Tradable.sol
  line: 149
  has: return ContextMixin.msgSender();
  says: _msgSender is the appended user on a relayed call and the direct caller otherwise
  for:
  - action
  - evidence-2
  - what
- id: direct
  source: '0xba9e9e3c437ee98b88973b95e405fb5092939917'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom lets the token's owner or an approved caller move it by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: selector
  selector: '0xba9e9e3c437ee98b88973b95e405fb5092939917'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the deployed code has the relayed-call entry point
  for:
  - evidence-1
- id: supply
  call: '0xba9e9e3c437ee98b88973b95e405fb5092939917'
  fn: totalSupply()(uint256)
  is: '7148'
  says: 7,148 tokens exist at the block, held by their owners
  for:
  - what
  - whose
- id: owner
  call: '0xba9e9e3c437ee98b88973b95e405fb5092939917'
  fn: owner()(address)
  is: '0x83958dbf0c21d469a52366873706dc1637cc9f78'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x83958dbf0c21d469a52366873706dc1637cc9f78'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: admin
  call: '0xba9e9e3c437ee98b88973b95e405fb5092939917'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x83958dbf0c21d469a52366873706dc1637cc9f78'
  is: 'true'
  says: the owner also holds the default admin role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-ba9e9e3c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: ECDSA-only signed path, direct call stays open; a migration notice. Refuter
    agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires ecrecover == user (NativeMetaTransaction.sol 96-99); transferFrom direct (ERC721.sol 156); no pause, live; 7,148 tokens"
  claims: "8bc332ed6df4addd13ac8f8d7bfe93c37b36b67bcc97b5f02bea0a9255699308"
related: []
---

## What happens

Time Travel Tots (7,148 NFTs) runs any of its functions for a user who signed the request with ECDSA. Holders whose accounts take real code lose that relayed path; an EIP-7702 delegation keeps it. Their direct calls still transfer and approve, so nothing is locked.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xba9e9e3c437ee98b88973b95e405fb5092939917#code) accepts a request only if ecrecover returns the user, then calls the contract as that user.
- [transferFrom](https://etherscan.io/address/0xba9e9e3c437ee98b88973b95e405fb5092939917#code) accepts the holder's own direct call, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol) builds a MetaTransaction from the user's stored nonce, requires verify(), which requires a non-zero user and that ecrecover of the EIP-712 hash equals the user (lines 96-99), increments the nonce, and calls the contract itself with the user's address appended (lines 61-62). _msgSender in ERC721Tradable (line 149) reads that appended address when the caller is the contract itself (ContentMixin line 11), else msg.sender. ERC721 transfers and approvals check _msgSender, so a holder reaches the same functions by a direct call. Guards on the relayed path: the signature and the per-user nonce only; there is no pause or window, so the path is live at the block. Role-gated mint and burn also go through _msgSender; the owner and admin is 0x83958dbf0c21d469a52366873706dc1637cc9f78, an account with no code, which can call them directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify() calls only ecrecover and the source has no isValidSignature (lines 96-99).
- Ruled out: a closed path: executeMetaTransaction has no pause, window or cap; only the signature and nonce guard it.
- Ruled out: a locked asset: the contract holds no ETH or priced tokens, and transfers by direct call need no signature.
- Ruled out: a rated issue: ecrecover is called through Solidity with all gas forwarded, and the dossier lists no replay that fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

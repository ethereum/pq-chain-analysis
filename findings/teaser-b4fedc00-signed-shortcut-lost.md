---
id: teaser-b4fedc00-signed-shortcut-lost
format: 2
title: NRJJungleVIBES holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path stops for an account with real code; the same calls stay open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4fedc003053c22ac8b808bb424f3e1787f30cf2'
  name: Teaser
  code: verified
  code_url: https://etherscan.io/address/0xb4fedc003053c22ac8b808bb424f3e1787f30cf2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
value:
  usd: 10
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Tell holders to mint, transfer and approve by direct calls, not signed relays, once their accounts take
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xb4fedc003053c22ac8b808bb424f3e1787f30cf2'
  file: contracts/eip712/NativeMetaTransaction.sol
  lines:
  - 136
  - 137
  has: ecrecover(
  says: verify compares the address ecrecover returns with the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xb4fedc003053c22ac8b808bb424f3e1787f30cf2'
  file: contracts/eip712/NativeMetaTransaction.sol
  lines:
  - 62
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - action
  - evidence-1
  - justification
  - what
- id: context
  source: '0xb4fedc003053c22ac8b808bb424f3e1787f30cf2'
  file: contracts/eip712/ContextMixin.sol
  line: 12
  has: if (msg.sender == address(this)) {
  says: the appended user is used only for calls from the contract itself; otherwise the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-sender
  source: '0xb4fedc003053c22ac8b808bb424f3e1787f30cf2'
  file: erc721a/contracts/ERC721A.sol
  line: 552
  has: _isSenderApprovedOrOwner(approvedAddress, from, _msgSenderERC721A())
  says: transferFrom authorises the sender given by the context, so a holder can transfer by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-sender
  source: '0xb4fedc003053c22ac8b808bb424f3e1787f30cf2'
  file: erc721a/contracts/ERC721A.sol
  line: 462
  has: _operatorApprovals[_msgSenderERC721A()][operator] = approved;
  says: setApprovalForAll sets approval for the sender given by the context, direct or relayed
  for:
  - action
  - evidence-2
  - what
- id: mint-sender
  source: '0xb4fedc003053c22ac8b808bb424f3e1787f30cf2'
  file: contracts/neymar/nft/Teaser.sol
  line: 59
  has: _safeMint(_msgSenderERC721A(), 1);
  says: mint mints to the sender given by the context, direct or relayed
  for:
  - what
- id: state
  call: '0xb4fedc003053c22ac8b808bb424f3e1787f30cf2'
  fn: state()(uint8)
  args: []
  is: '1'
  says: the sale state is ALLOW, so mint is open at the block
  for:
  - what
- id: paused
  call: '0xb4fedc003053c22ac8b808bb424f3e1787f30cf2'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: transfers are not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b4fedc00, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Teaser (NRJJungleVIBES NFT), verified: a relayed call runs only when the named user''s ECDSA
    signature recovers, with no ERC-1271 path; mint, transfer and approve take the direct caller otherwise, so the
    act stays open by direct call. At the block the sale state is open (1) and transfers are not paused. A signed
    shortcut only: PQ-19, re-rated LOW to INFORMATIONAL. Fix: users moving to real code call directly. Author and
    refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify requires signer == ecrecover (NativeMetaTransaction.sol:136-137); msgSender falls back to msg.sender (ContextMixin.sol:12), so mint/approve/transferFrom work directly; state 1, not paused"
  claims: "43e339762f275a31cb0a69b01bfa6d5747ec16ac37acfb4dad3649660fd53c51"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify compares ecrecover with the named user (NativeMetaTransaction.sol:136-137) and msgSender falls back to msg.sender (ContextMixin.sol:12), so mint, transferFrom and approve stay open by direct call; state 1 and not paused re-read ok"
  claims: "43e339762f275a31cb0a69b01bfa6d5747ec16ac37acfb4dad3649660fd53c51"
related: []
---

## What happens

This NFT runs its functions for a user named in a relayed call when that user's ECDSA signature recovers. A user whose account takes real code loses this path; direct mint, transfer and approve calls still work. An EIP-7702 delegation keeps working. Minting is open and transfers are not paused.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xb4fedc003053c22ac8b808bb424f3e1787f30cf2#code) requires the recovered address to equal the user named, then calls the contract as that user.
- [transferFrom and approve](https://etherscan.io/address/0xb4fedc003053c22ac8b808bb424f3e1787f30cf2#code) use the direct caller unless the call comes from the contract itself.

## Reviewer notes

### Mechanism

executeMetaTransaction and executeMetaTransactionWithExternalNonce (NativeMetaTransaction.sol lines 34-105) check verify(), which compares ecrecover of the EIP-712 MetaTransaction hash with userAddress (lines 127-143), bump the nonce, and call address(this) with userAddress appended. ContextMixin.msgSender (line 12) returns that appended address only when msg.sender is the contract itself, otherwise msg.sender. Teaser overrides _msgSenderERC721A with it, so mint, approve, setApprovalForAll, transferFrom and burn act for the relayed user or for the direct caller alike. Under EIP-8151 ecrecover returns nothing for an account with real code, so the equality fails and the relay reverts for that user; the direct calls need no signature. State is ALLOW (1) and paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify() has none (lines 127-143).
- Ruled out: a rated issue: the signature is checked in the same call that uses it, so no other party holds a signature it relies on later; no fixed gas is passed to the recovery (it is a plain ecrecover).
- Ruled out: admin functions through the relay: AccessControl and Ownable use Context._msgSender, which is not overridden, so relayed admin calls see the contract itself; the relay matters only for the ERC721A user functions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

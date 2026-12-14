---
id: bmmxneymarjr-ep01-human-dc85866d-signed-shortcut-lost
format: 2
title: NeymarJR NFT holders lose relayed signed calls once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path breaks for holders whose accounts take real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc85866ddd95fa9b7c856944fab128902ca8c60f'
  name: BMMxNeymarJr_EP01_HUMAN
  code: verified
  code_url: https://etherscan.io/address/0xdc85866ddd95fa9b7c856944fab128902ca8c60f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbf248c18c3f163a7390b9ba187e0a8e9ec7fb28'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Send transfers and approvals directly instead of by relayed signature before moving a holder's account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xdc85866ddd95fa9b7c856944fab128902ca8c60f'
  file: contracts/eip712/NativeMetaTransaction.sol
  lines:
  - 136
  - 137
  has: ecrecover(
  says: verify compares the named user with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: meta-call
  source: '0xdc85866ddd95fa9b7c856944fab128902ca8c60f'
  file: contracts/eip712/NativeMetaTransaction.sol
  line: 62
  has: address(this).call(
  says: after verification the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: sender-mixin
  source: '0xdc85866ddd95fa9b7c856944fab128902ca8c60f'
  file: contracts/eip712/ContextMixin.sol
  line: 12
  has: if (msg.sender == address(this)) {
  says: a self-call takes the appended user address as the sender
  for:
  - justification
  - what
- id: sender-override
  source: '0xdc85866ddd95fa9b7c856944fab128902ca8c60f'
  file: contracts/neymar/nft/BMMxNeymarJr_EP01_HUMAN.sol
  line: 214
  has: return ContextMixin.msgSender();
  says: the token's sender is the relayed user on a self-call
  for:
  - what
- id: sender-direct
  source: '0xdc85866ddd95fa9b7c856944fab128902ca8c60f'
  file: contracts/eip712/ContextMixin.sol
  line: 23
  has: sender = payable(msg.sender);
  says: on a direct call the sender is the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-check
  source: '0xdc85866ddd95fa9b7c856944fab128902ca8c60f'
  file: erc721a/contracts/ERC721A.sol
  line: 552
  has: _isSenderApprovedOrOwner(approvedAddress, from, _msgSenderERC721A())
  says: transferFrom lets the owner or an approved address move a token by calling directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approval
  source: '0xdc85866ddd95fa9b7c856944fab128902ca8c60f'
  file: erc721a/contracts/ERC721A.sol
  line: 462
  has: _operatorApprovals[_msgSenderERC721A()][operator] = approved;
  says: setApprovalForAll records the direct caller's approval
  for:
  - action
  - what
- id: supply
  call: '0xdc85866ddd95fa9b7c856944fab128902ca8c60f'
  fn: totalSupply()(uint256)
  is: '1698'
  says: 1,698 NFTs are held by users at the block
  for:
  - whose
- id: not-paused
  call: '0xdc85866ddd95fa9b7c856944fab128902ca8c60f'
  fn: paused()(bool)
  is: 'false'
  says: transfers are not paused at the block
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dc85866d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT collection (bmmxneymarjr ep01): executeMetaTransaction compares the named user with ecrecover
    only, no ERC-1271; direct transfers (operator filter lets from == msg.sender through) and approvals keep working.
    A holder whose account takes real code loses only the relay. Re-rated LOW to INFORMATIONAL PQ-19. Not paused,
    1,698 tokens held by holders; project left empty (only a metadata URL). Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks and header facts hold: the relay compares the user with ecrecover only, direct transfers and approvals work, not paused. INFORMATIONAL PQ-19 fits."
  claims: "7d11c78c32e1fb860ba919666ad244db045a1d6884089cd337398ee8e948670a"
related: []
---

## What happens

This NeymarJR NFT contract runs a call relayed for a holder when the holder signed it with ECDSA, then treats the holder as the caller. A holder whose account takes real code loses that signed path; an EIP-7702 delegation keeps working, and direct transfers and approvals still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xdc85866ddd95fa9b7c856944fab128902ca8c60f#code) requires the named user to equal the ECDSA signer, then calls the contract on that user's behalf.
- [transferFrom](https://etherscan.io/address/0xdc85866ddd95fa9b7c856944fab128902ca8c60f#code) accepts the owner or an approved caller directly, with no signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 34-68) builds a MetaTransaction from the user's nonce, and verify (lines 127-143) requires userAddress == ecrecover(EIP-712 hash, v, r, s). It then calls address(this) with the user's address appended (line 62). _msgSenderERC721A (main contract line 214) returns ContextMixin.msgSender, which reads the appended address when msg.sender is the contract itself (ContextMixin line 12) and msg.sender otherwise. ERC721A transferFrom (line 552) and setApprovalForAll (line 462) authorise through _msgSenderERC721A, so the same acts are open to a direct call from the holder. Under EIP-8151 ecrecover returns nothing for a signer with real code, so verify fails for that holder; nothing is locked. executeMetaTransactionWithExternalNonce uses the same verify. At the block the contract is not paused and holds 1,698 tokens in supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: verify has none (lines 127-143).
- Ruled out: a locked asset: transfers, approvals and burn authorise the direct caller through _msgSenderERC721A, so the signed path is never the only way.
- Ruled out: a pause: paused() is false at the block.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin with all remaining gas; no replay is listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

---
id: uniqnft-35826bcc-signed-shortcut-lost
format: 2
title: Uniqly NFT holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder that moves to real code; direct calls keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35826bcc194c1c1dea222a335c7a1c78173c703e'
  name: UniqNFT
  code: verified
  code_url: https://etherscan.io/address/0x35826bcc194c1c1dea222a335c7a1c78173c703e#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd3bbdca6af805f54cda8547b54852392a4b31895'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; they can transfer and approve directly.
evidence_level: source
checks:
- id: recover
  source: '0x35826bcc194c1c1dea222a335c7a1c78173c703e'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 98
  has: signer == ecrecover(
  says: verify accepts the signature only when ecrecover returns the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x35826bcc194c1c1dea222a335c7a1c78173c703e'
  file: contracts/utils/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 61
  has: address(this).call( abi.encodePacked(functionSignature, userAddress)
  says: the relayed call runs on the contract with the user's address appended
  for:
  - action
  - evidence-1
  - justification
  - what
- id: context
  source: '0x35826bcc194c1c1dea222a335c7a1c78173c703e'
  file: contracts/utils/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 16
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself takes the appended address as the sender
  for:
  - evidence-2
  - justification
  - what
- id: override
  source: '0x35826bcc194c1c1dea222a335c7a1c78173c703e'
  file: contracts/utils/ERC721/ERC721ClaimableV2.sol
  lines:
  - 71
  - 72
  has: function _msgSender() internal view override returns (address sender) { return ContextMixin.msgSender();
  says: the collection's _msgSender returns the relayed user, not the contract
  for:
  - evidence-2
  - what
- id: direct-transfer
  source: '0x35826bcc194c1c1dea222a335c7a1c78173c703e'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder or an approved caller, directly or relayed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approve
  source: '0x35826bcc194c1c1dea222a335c7a1c78173c703e'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  lines:
  - 135
  - 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll is open to the holder's own direct call
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-35826bcc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UniqNFT: relayed calls run only when ecrecover returns the named user, read back as the sender,
    and direct transfers and approvals stay open. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice;
    confirmed. The refuter agreed after one read. Correction by the reader: one ruled-out line and one clause of
    the reviewer notes were trimmed; no claim changed.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayed calls run only when ecrecover returns the user, read back through the override (recover, relay, context, override); direct transfer and approve stay open (direct-transfer, direct-approve)"
  claims: "34e2696cf841f091f6269976afebdf1fdfe8ae31357e05d0d86d4f11f61dbf78"
related: []
---

## What happens

This NFT collection runs a call for a user when that user's ECDSA signature is relayed to it. A user whose account takes real code loses that relayed path; an EIP-7702 delegation keeps working. Transfers and approvals stay open to the user's own direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x35826bcc194c1c1dea222a335c7a1c78173c703e#code) accepts a call only if ecrecover returns the named user.
- The [verified code](https://etherscan.io/address/0x35826bcc194c1c1dea222a335c7a1c78173c703e#code) reads the relayed user as the caller for transfers and approvals.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 32-66) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires verify() to return true, increments the user's nonce and calls address(this) with functionSignature followed by userAddress. verify() (lines 88-104) requires userAddress to be non-zero and to equal ecrecover of the hash; there is no ERC-1271 path. ERC721ClaimableV2 overrides _msgSender (line 71) with ContextMixin.msgSender, which, when msg.sender is the contract itself, takes the last 20 bytes of calldata as the sender (ContentMixin.sol, lines 11-20). OpenZeppelin ERC721 checks _msgSender in approve (line 116), setApprovalForAll (line 136) and transferFrom/safeTransferFrom (lines 158, 183), and Ownable's onlyOwner checks _msgSender. The same functions are public and take the user's own direct call. Under EIP-8151, ecrecover returns nothing for a user whose account has real code, so verify() fails for that user and only the relayed path closes. burn uses msg.sender directly, so it is open by direct call only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: the verified source has no isValidSignature call.
- Ruled out: a pause or switch on the relayed path: executeMetaTransaction has no flag; its only guards are the signature and the per-user nonce.
- Ruled out: a fixed gas amount for the recovery: ecrecover is called as a Solidity builtin with all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

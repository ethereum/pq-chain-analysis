---
id: lifeinweeksnft-e56b8105-signed-shortcut-lost
format: 2
title: Life In Weeks NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls signed with ECDSA stop for such holders; the same calls sent directly keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe56b8105d2ab941d023db871a465711d64ed4c88'
  name: LifeInWeeksNFT
  code: verified
  code_url: https://etherscan.io/address/0xe56b8105d2ab941d023db871a465711d64ed4c88#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d0f63a1f277f96fa7361af622b0d719b22a37f5'
value:
  usd: 54
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to send transfers and approvals directly once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xe56b8105d2ab941d023db871a465711d64ed4c88'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: ecrecover(
  says: verify compares the ECDSA-recovered address with the named user
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xe56b8105d2ab941d023db871a465711d64ed4c88'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract then calls itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xe56b8105d2ab941d023db871a465711d64ed4c88'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: sender = payable(msg.sender);
  says: a direct call acts as its own caller
  for:
  - action
  - justification
  - what
- id: approve
  source: '0xe56b8105d2ab941d023db871a465711d64ed4c88'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: approvals act for the caller
  for:
  - action
  - justification
- id: transfer
  source: '0xe56b8105d2ab941d023db871a465711d64ed4c88'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transfers act for the caller
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xe56b8105d2ab941d023db871a465711d64ed4c88'
  fn: totalSupply()(uint256)
  is: '48'
  says: 48 tokens are minted at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e56b8105-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeMetaTransaction (NativeMetaTransaction.sol 33-67) requires verify(): ecrecover of the
    EIP-712 hash must equal userAddress (lines 96-104), then calls address(this) with userAddress appended (61-63).
    msgSender (ContentMixin.sol 11-23) takes that appended address when the caller is the contract itself, else
    msg.sender; ERC721 approve, setApprovalForAll and transfers use _msgSender(), so the same calls are open directly
    from the holder''s account. totalSupply is 48 at the block. INFORMATIONAL PQ-19 (was LOW), as the author found
    and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 fits: relayed ecrecover path (recovered address must equal named user) beside direct ERC721 calls via _msgSender(); all checks pass, no ERC-1271, INFORMATIONAL/liveness follow the migration-notice rubric."
  claims: "0ca665231502315f62d8614e8be0dc7f0fbb4db503ec09515d7d21d9e7027a13"
related: []
---

## What happens

This NFT contract runs a call on a user's behalf when a relayer brings that user's ECDSA signature over it. A holder whose account takes real code can no longer sign such calls; an EIP-7702 delegation keeps working, and direct calls still work.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xe56b8105d2ab941d023db871a465711d64ed4c88#code) checks the user's signature with ecrecover, then calls the contract as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) requires verify(): ecrecover of the EIP-712 hash must equal userAddress (lines 96-104), then calls address(this) with userAddress appended (61-63). msgSender (ContentMixin.sol 11-23) takes that appended address when the caller is the contract itself, else msg.sender; ERC721 approve, setApprovalForAll and transfers use _msgSender(), so the same calls are open directly from the holder's account. totalSupply is 48 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: none in the verified source
- Ruled out: a fixed gas amount for ecrecover: the Solidity ecrecover builtin forwards all gas
- Ruled out: use: no calls in the 90 days to the block per the study's lead; not stated on the card

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

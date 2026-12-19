---
id: lfcnft-f94f8421-signed-shortcut-lost
format: 2
title: Lucky Foxes Club holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the relayed path, by moving its account to real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf94f8421fbcacedb45c059402c4568d199d05cb8'
  name: LFCNFT
  code: verified
  code_url: https://etherscan.io/address/0xf94f8421fbcacedb45c059402c4568d199d05cb8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2538137867aea631a3c880f26c1cc04eb843b8f9'
value:
  usd: 54
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve and transfer these NFTs by direct call, not through executeMetaTransaction, once the account takes
  real code.
evidence_level: source
checks:
- id: verify
  source: '0xf94f8421fbcacedb45c059402c4568d199d05cb8'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: the signer is recovered with ecrecover and compared with the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xf94f8421fbcacedb45c059402c4568d199d05cb8'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 60
  - 63
  has: address(this).call(
  says: after the check the contract calls itself with the user's address appended
  for:
  - what
- id: msgsender
  source: '0xf94f8421fbcacedb45c059402c4568d199d05cb8'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 10
  has: if (msg.sender == address(this))
  says: when the contract calls itself, the user is read from the end of the call data
  for:
  - evidence-2
  - what
- id: direct
  source: '0xf94f8421fbcacedb45c059402c4568d199d05cb8'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll acts for the caller, whether relayed or called directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: xfer-direct
  source: '0xf94f8421fbcacedb45c059402c4568d199d05cb8'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom acts for the caller, whether relayed or called directly
  for:
  - action
- id: no-1271
  bytecode: '0xf94f8421fbcacedb45c059402c4568d199d05cb8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf94f8421fbcacedb45c059402c4568d199d05cb8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f94f8421-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeMetaTransaction (NativeMetaTransaction.sol 32-63) recovers the signer of a typed MetaTransaction
    with ecrecover (lines 97-104), requires it to equal userAddress, then calls the contract itself with userAddress
    appended; ContentMixin.msgSender reads it back when msg.sender is the contract. The ERC721 functions act for
    _msgSender(), so the holder can call them directly. INFORMATIONAL PQ-19 (was LOW), as the author found and the
    refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-19 fits: ECDSA relayed path (executeMetaTransaction, signer must equal userAddress, no ERC-1271) plus a direct ERC721 path via _msgSender; all checks pass, name() Lucky Foxes Club confirmed on chain, INFORMATIONAL is correct for a migration notice."
  claims: "112ad540914da7a3b1281d7714d0a8516be004e4a5af1b087dde174edb2812aa"
related: []
---

## What happens

This NFT contract lets a holder approve or transfer through a relayed meta transaction signed with ECDSA, or by a direct call. A holder whose account takes real code can no longer relay; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xf94f8421fbcacedb45c059402c4568d199d05cb8#code) recovers the signer with ecrecover and compares it with the user named in the call; no ERC-1271 path.
- [setApprovalForAll](https://etherscan.io/address/0xf94f8421fbcacedb45c059402c4568d199d05cb8#code) acts for the caller, relayed or direct.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 32-63) recovers the signer of a typed MetaTransaction with ecrecover (lines 97-104), requires it to equal userAddress, then calls the contract itself with userAddress appended; ContentMixin.msgSender reads it back when msg.sender is the contract. The ERC721 functions act for _msgSender(), so the holder can call them directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither isValidSignature selector.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards the gas it needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

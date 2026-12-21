---
id: genegeosis-1e2586e1-signed-shortcut-lost
format: 2
title: Genegeosis holders lose relayed transfers if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayed calls stop for a holder whose account takes real code; direct transfers and approvals keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e2586e1d3123e7b8c26a367725fab65111cee7b'
  name: Genegeosis
  code: verified
  code_url: https://etherscan.io/address/0x1e2586e1d3123e7b8c26a367725fab65111cee7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b7fb8cf7cb02e83cf6a79b436bad724d38a9cc4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: 'Holders: call transferFrom, approve or setApprovalForAll directly, not through relayed meta-transactions,
  once your account takes real code.'
evidence_level: source
checks:
- id: ecdsa
  source: '0x1e2586e1d3123e7b8c26a367725fab65111cee7b'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 99
  has: ecrecover(
  says: verify requires the named user to equal the address ecrecover returns, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x1e2586e1d3123e7b8c26a367725fab65111cee7b'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - justification
  - what
- id: sender
  source: '0x1e2586e1d3123e7b8c26a367725fab65111cee7b'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this)) {
  says: a call from the contract itself is treated as coming from the appended user
  for:
  - what
- id: direct-transfer
  source: '0x1e2586e1d3123e7b8c26a367725fab65111cee7b'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the holder or an approved caller directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-approval
  source: '0x1e2586e1d3123e7b8c26a367725fab65111cee7b'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records the caller's own approval on a direct call
  for:
  - action
  - what
- id: supply
  call: '0x1e2586e1d3123e7b8c26a367725fab65111cee7b'
  fn: totalSupply()(uint256)
  args: []
  is: '209'
  says: 209 tokens exist at the block, so there are holders who could use the relayed path
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e2586e1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Genegeosis NFT: relayed calls run only when ecrecover returns the named user, and direct transfers
    and approvals stay open; 209 tokens exist. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed.
    The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: relayed calls run only when ecrecover returns the user (ecdsa, relay); direct transfers and approvals stay open (direct-transfer, direct-approval); 209 tokens (supply)"
  claims: "a79429ddabcbe630d2e30eac5645f2d0942a523ff5832da7acdb2a28ce7de85d"
related: []
---

## What happens

This NFT collection runs a relayed call when the user named in it signs with ECDSA, and then acts as that user. A holder whose account takes real code loses this relayed path; an EIP-7702 delegation keeps working. Direct transfers and approvals stay open. 209 tokens exist at the block.

## Evidence

- [verify](https://etherscan.io/address/0x1e2586e1d3123e7b8c26a367725fab65111cee7b#code) accepts a relayed call only when ecrecover returns the user named in it.
- [transferFrom](https://etherscan.io/address/0x1e2586e1d3123e7b8c26a367725fab65111cee7b#code) also accepts the holder's own direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol) builds a MetaTransaction from the user's nonce, address and calldata, and verify (lines 96-104) requires the user to be non-zero and equal to ecrecover over the EIP-712 hash. It then raises the nonce and calls the contract itself with the user's address appended (lines 61-62). _msgSender (ERC721Tradable.sol line 71) reads that appended address when the caller is the contract itself (ContentMixin.sol line 11), so transferFrom, safeTransferFrom, approve and setApprovalForAll (ERC721.sol lines 111-183), and the owner's functions, act for the signer. The same functions take a direct call, where _msgSender is msg.sender. There is no pause or other flag on the relayed path. The contract is not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with code: verify has none (NativeMetaTransaction.sol lines 96-104), and the source names no isValidSignature.
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover directly, which forwards all gas, and the scan records no gas constant.
- Ruled out: a lock of funds: the relayed functions all have direct equivalents (ERC721.sol lines 135-183), so nothing is locked for a holder who takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

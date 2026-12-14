---
id: mlc-04047358-signed-shortcut-lost
format: 2
title: MLC token holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the signed relay is lost; the same calls stay open to the holder directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04047358179df7fe24e578219336212346df1c07'
  name: MLC
  code: verified
  code_url: https://etherscan.io/address/0x04047358179df7fe24e578219336212346df1c07#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3f4700153feddd5dcbab73108fb578d31d075028'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Call transfers and approvals directly, not through executeMetaTransaction, before moving the account to
  real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x04047358179df7fe24e578219336212346df1c07'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: the relayed call is accepted only when ecrecover returns the named user; no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x04047358179df7fe24e578219336212346df1c07'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call(
  says: the relayed call runs on this contract with the user's address appended
  for:
  - action
  - evidence-1
  - what
- id: sender
  source: '0x04047358179df7fe24e578219336212346df1c07'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 23
  has: if (msg.sender == address(this)) {
  says: the appended address is the sender for a relayed call, msg.sender otherwise
  for:
  - evidence-2
- id: direct
  source: '0x04047358179df7fe24e578219336212346df1c07'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  lines:
  - 151
  - 153
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom needs only the holder as caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x04047358179df7fe24e578219336212346df1c07'
  fn: name()(string)
  is: MLF
  says: the collection name
  for:
  - what
- id: symbol
  call: '0x04047358179df7fe24e578219336212346df1c07'
  fn: symbol()(string)
  is: MLC
  says: the collection symbol
  for:
  - what
- id: supply
  call: '0x04047358179df7fe24e578219336212346df1c07'
  fn: totalSupply()(uint256)
  is: '3567'
  says: 3,567 tokens exist, held by their holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04047358, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MLC token holders whose accounts take real code lose relayed calls. PQ-19 INFORMATIONAL (a migration
    notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction (NativeMetaTransaction.sol 33-67, 97-104) accepts only ecrecover==user, no ERC-1271 or pause guard; ERC721Tradable._msgSender gives the direct path (PQ-19)."
  claims: "cc3d23e4d298fcd779e1c79575c68115b979026175564f8ef4471851459b3b82"
related: []
---

## What happens

MLC, an NFT collection, lets a relayer run a holder's call when the holder signed it with ECDSA (executeMetaTransaction). A holder whose account takes real code can no longer sign that way; an EIP-7702 delegation keeps working. Transfers and approvals stay open by a direct call.

## Evidence

- [verify](https://etherscan.io/address/0x04047358179df7fe24e578219336212346df1c07#code) accepts a relayed call only if ecrecover returns the named user.
- [transferFrom](https://etherscan.io/address/0x04047358179df7fe24e578219336212346df1c07#code) checks the caller, which for a direct call is the holder itself.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds a MetaTransaction for userAddress, requires ecrecover of the typed hash to equal userAddress (97-104), then calls itself with the user appended; ContextMixin.msgSender (11-13) reads that appended address, so relayed transferFrom/approve/setApprovalForAll act as the user. The same functions are callable directly with msg.sender = user. No ERC-1271 branch exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: verify has none (NativeMetaTransaction.sol 89-105).
- Ruled out: a direct path: transferFrom, approve and setApprovalForAll use _msgSender, which is msg.sender for a direct call (ERC721.sol 111-138, 151-153).
- Ruled out: a fixed-gas recovery: the ecrecover is a plain Solidity call, no constant gas is given.
- Ruled out: value: no claim made about holdings; the contract's ETH balance is 0 at the block, NFT escrow not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

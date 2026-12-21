---
id: dgfamilycollection-eb6c5acc-signed-shortcut-lost
format: 2
title: DGFamily holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: Relayed calls stop for a holder whose account takes real code; direct calls still work, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb6c5accafd8515c1b9e4c794bdc41532c5543ec'
  name: DGFamilyCollection
  code: verified
  code_url: https://etherscan.io/address/0xeb6c5accafd8515c1b9e4c794bdc41532c5543ec#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcec4d1b45c728d0a9da2d7861222552ccec4a474'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 162
impact: liveness
action: Tell holders that relayed calls stop once their account takes real code; they can still transfer by sending
  the call directly.
evidence_level: source
checks:
- id: recover
  source: '0xeb6c5accafd8515c1b9e4c794bdc41532c5543ec'
  file: contracts/biconomy/EIP712MetaTransaction.sol
  lines:
  - 115
  - 120
  has: address signer = ecrecover(
  says: verify recovers the signer of the meta-transaction with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xeb6c5accafd8515c1b9e4c794bdc41532c5543ec'
  file: contracts/biconomy/EIP712MetaTransaction.sol
  line: 122
  has: return signer == user;
  says: the recovered address must equal the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xeb6c5accafd8515c1b9e4c794bdc41532c5543ec'
  file: contracts/biconomy/EIP712MetaTransaction.sol
  lines:
  - 75
  - 77
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the check the contract calls itself on the user's behalf with the user's address appended
  for:
  - evidence-1
  - what
- id: sender-direct
  source: '0xeb6c5accafd8515c1b9e4c794bdc41532c5543ec'
  file: contracts/biconomy/EIP712MetaTransaction.sol
  lines:
  - 136
  - 138
  has: sender = msg.sender;
  says: for a direct call msgSender is the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0xeb6c5accafd8515c1b9e4c794bdc41532c5543ec'
  file: contracts/dgFamily/DGFamilyCollection.sol
  lines:
  - 173
  - 176
  has: _isApprovedOrOwner(msgSender(), tokenId)
  says: transferFrom lets the token's owner or an approved account move it
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner
  call: '0xeb6c5accafd8515c1b9e4c794bdc41532c5543ec'
  fn: owner()(address)
  is: '0xcec4d1b45c728d0a9da2d7861222552ccec4a474'
  says: the collection's owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xcec4d1b45c728d0a9da2d7861222552ccec4a474'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: supply
  call: '0xeb6c5accafd8515c1b9e4c794bdc41532c5543ec'
  fn: totalSupply()(uint256)
  is: '3908'
  says: 3,908 tokens are minted at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb6c5acc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed; direct transferFrom and approve stay open; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify recovers with ecrecover and requires signer == user (EIP712MetaTransaction.sol:115-122); transferFrom checks msgSender(), msg.sender on a direct call"
  claims: "7d22332f0839283e34c378e171dd18a8f0f998863d16c8322aa4810360eb5764"
related: []
---

## What happens

The DGFamily NFT collection lets a holder act through a relayer by signing the call with ECDSA; the signer must be the user named in it. A holder whose account takes real code loses this relayed path; an EIP-7702 delegation keeps working, and direct calls still transfer and approve.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xeb6c5accafd8515c1b9e4c794bdc41532c5543ec#code) runs a call for a user only when ECDSA recovers that user from the signature.
- [transferFrom](https://etherscan.io/address/0xeb6c5accafd8515c1b9e4c794bdc41532c5543ec#code) accepts the token's owner or an approved account as the direct caller.

## Reviewer notes

### Mechanism

executeMetaTransaction (EIP712MetaTransaction.sol, lines 52-86) builds the typed hash of (nonce, userAddress, functionSignature), and verify (lines 108-123) recovers it with ecrecover and requires the result to equal userAddress. The contract then calls itself with the user's address appended; msgSender (lines 125-140) reads that address when the caller is the contract itself, and otherwise returns msg.sender. transferFrom, safeTransferFrom and approve in DGFamilyCollection.sol check msgSender(), so the same acts are open to the holder by a direct call. There is no ERC-1271 branch. At the block 3,908 tokens are minted and the contract holds no ETH or priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a user with real code: verify has none (lines 108-123), so the relayed path is lost, not kept.
- Ruled out: a lock: transferFrom and approve take the direct caller through msgSender, so a holder with real code still moves its tokens.
- Ruled out: a rated issue: ecrecover is called with all gas (no fixed gas amount in the source), and the signature is checked in the same call that uses it, so it is not a signature another party relies on later.
- Ruled out: the owner's minting path: generate checks msgSender against stored contracts and the owner, which act by direct call; the owner 0xcec4d1b45c728d0a9da2d7861222552ccec4a474 has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

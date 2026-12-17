---
id: yomama-b7f74592-signed-shortcut-lost
format: 2
title: Yo mama NFT users whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for users whose accounts take real code; direct calls and EIP-7702 delegations
  keep working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb7f74592aed482f2696f83429d59e4ed0928aa01'
  name: YoMama
  code: verified
  code_url: https://etherscan.io/address/0xb7f74592aed482f2696f83429d59e4ed0928aa01#code
  copies: 1
  upgradeable: 'no'
  admin: '0x28a175e1531714db129ad7920ee972b0a5b3c7c8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users whose accounts take real code to call transfers and approvals directly; relayed calls stop working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0xb7f74592aed482f2696f83429d59e4ed0928aa01'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 99
  has: ecrecover(
  says: verify requires a non-zero user and compares that user with the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xb7f74592aed482f2696f83429d59e4ed0928aa01'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check, the contract calls itself with the signed function and the user's address appended
  for:
  - evidence-1
  - what
- id: sender
  source: '0xb7f74592aed482f2696f83429d59e4ed0928aa01'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: msg.sender == address(this)
  says: the sender is the appended user when the contract calls itself, else the direct caller
  for:
  - evidence-1
  - justification
  - what
- id: direct-transfer
  source: '0xb7f74592aed482f2696f83429d59e4ed0928aa01'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 153
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom checks the sender, which a direct caller is
  for:
  - action
  - justification
  - what
- id: direct-approve
  source: '0xb7f74592aed482f2696f83429d59e4ed0928aa01'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 137
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the approval of the sender, which a direct caller is
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xb7f74592aed482f2696f83429d59e4ed0928aa01'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xb7f74592aed482f2696f83429d59e4ed0928aa01'
  fn: owner()(address)
  is: '0x28a175e1531714db129ad7920ee972b0a5b3c7c8'
  says: the collection's owner, which alone can mint
  for:
  - evidence-2
  - what
- id: sale-name
  call: '0x28a175e1531714db129ad7920ee972b0a5b3c7c8'
  fn: name()(string)
  is: Yo mama NFT sale
  says: the owner contract calls itself the collection's sale
  for:
  - evidence-2
  - what
- id: sale-nft
  call: '0x28a175e1531714db129ad7920ee972b0a5b3c7c8'
  fn: nftAddress()(address)
  is: '0xb7f74592aed482f2696f83429d59e4ed0928aa01'
  says: the sale contract mints into this collection
  for:
  - evidence-2
  - what
- id: sale-mint
  call: '0x28a175e1531714db129ad7920ee972b0a5b3c7c8'
  data: '0x94bf804d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000100eb4bfd326fc6dfc4098baf9c41b062ae94423'
  from: '0x100eb4bfd326fc6dfc4098baf9c41b062ae94423'
  is: 0x
  says: mint(1, owner) on the sale contract succeeds from its owner at the block, so tokens can still be minted
  for:
  - evidence-2
  - what
- id: sale-owner
  call: '0x28a175e1531714db129ad7920ee972b0a5b3c7c8'
  fn: owner()(address)
  is: '0x100eb4bfd326fc6dfc4098baf9c41b062ae94423'
  says: the sale contract's owner, the account the mint call is made from
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b7f74592, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "9fac63248473f0b9f056242da9988fbf4ae68439666824658efb3ada715021ad"
related: []
---

## What happens

Yo mama, an NFT collection, runs any of its functions for a user who signed a relayed call with ECDSA, and the same functions stay open by a direct call. No token is minted yet; its sale contract can still mint. A user whose account takes real code loses only the relayed call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xb7f74592aed482f2696f83429d59e4ed0928aa01#code) recovers the signer with ecrecover, then calls the function as that user.
- [totalSupply](https://etherscan.io/address/0xb7f74592aed482f2696f83429d59e4ed0928aa01#readContract) is 0; the owner is the collection's sale contract, whose owner can still mint.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-66) builds a MetaTransaction from the user's nonce, recovers the signer with ecrecover in verify (lines 95-105, after requiring a non-zero user) and requires it to equal userAddress. It then calls the contract itself with the user's address appended (lines 61-62); ContextMixin.msgSender (ContentMixin.sol, line 11) reads that appended address when the caller is the contract, else msg.sender (line 22), and ERC721Tradable._msgSender (line 97) uses it. So every function (transfers, approvals, onlyOwner functions) can be relayed, and each one is also open to a direct call by the same account. Guards on the signed path: the per-user nonce and the non-zero user only; there is no pause, deadline or role check. Under EIP-8151 ecrecover returns nothing for an account with real code, so the comparison fails and the relayed call reverts; a direct call still works. At the block totalSupply is 0. The owner is a contract named 'Yo mama NFT sale' whose nftAddress is this collection; a call of its mint(1, owner) from its owner succeeds at the block, so tokens can still be minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify compares the recovered address only (lines 96-99), so a user with real code has no signed path; the direct call is the alternative.
- Ruled out: a path closed for good: the signed path has no pause or deadline, and the sale contract's owner can still mint (the mint call succeeds at the block).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin in verify, not a call with a constant gas; no real transaction calls this address (no activity in the dossier), so there is no replay to cite.
- Ruled out: a signature another party holds and acts on later: the signed message is executed at once and only by this call, with a nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

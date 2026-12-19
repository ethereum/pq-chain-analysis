---
id: rowdynft-cb129539-signed-shortcut-lost
format: 2
title: RowdyNFT relayed calls stop for signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed path breaks, and only for a signer whose account takes real code; direct calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb129539cc77ce27f9e8ca850d19f863e61b2879'
  name: RowdyNFT
  code: verified
  code_url: https://etherscan.io/address/0xcb129539cc77ce27f9e8ca850d19f863e61b2879#code
  copies: 1
  upgradeable: 'no'
  admin: '0x253d8bd59f2a9e0fbd7bcf5e8d20f22e4ee79fd3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call RowdyNFT directly, not through signed relayed calls, before moving the owner's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0xcb129539cc77ce27f9e8ca850d19f863e61b2879'
  file: RowdyNFT.sol
  lines:
  - 416
  - 425
  has: signer ==
  says: verify compares the user named in the call with the address ecrecover returns, with no other way to accept
    a signature
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xcb129539cc77ce27f9e8ca850d19f863e61b2879'
  file: RowdyNFT.sol
  lines:
  - 366
  - 383
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check, executeMetaTransaction calls the contract itself with the user's address appended
  for:
  - evidence-1
  - justification
  - what
- id: sender
  source: '0xcb129539cc77ce27f9e8ca850d19f863e61b2879'
  file: RowdyNFT.sol
  lines:
  - 1627
  - 1639
  has: if (msg.sender == address(this))
  says: a self-call takes the appended user as the sender; any other call uses msg.sender
  for:
  - evidence-1
  - justification
  - what
- id: direct-transfer
  source: '0xcb129539cc77ce27f9e8ca850d19f863e61b2879'
  file: RowdyNFT.sol
  line: 1182
  has: require(_isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the token owner's own call
  for:
  - evidence-2
  - justification
  - what
- id: direct-owner
  source: '0xcb129539cc77ce27f9e8ca850d19f863e61b2879'
  file: RowdyNFT.sol
  line: 1533
  has: require(owner() == _msgSender()
  says: owner-only functions accept the owner's direct call
  for:
  - action
  - evidence-2
  - justification
- id: mint
  source: '0xcb129539cc77ce27f9e8ca850d19f863e61b2879'
  file: RowdyNFT.sol
  line: 1692
  has: function mintTo(address _to) public onlyOwner
  says: minting is owner-only
  for:
  - what
- id: owner
  call: '0xcb129539cc77ce27f9e8ca850d19f863e61b2879'
  fn: owner()(address)
  args: []
  is: '0x253d8bd59f2a9e0fbd7bcf5e8d20f22e4ee79fd3'
  says: the owner at the block
  for:
  - action
  - what
- id: holder
  call: '0xcb129539cc77ce27f9e8ca850d19f863e61b2879'
  fn: balanceOf(address)(uint256)
  args:
  - '0x253d8bd59f2a9e0fbd7bcf5e8d20f22e4ee79fd3'
  is: '50'
  says: the owner holds 50 tokens
  for:
  - action
  - what
- id: supply
  call: '0xcb129539cc77ce27f9e8ca850d19f863e61b2879'
  fn: totalSupply()(uint256)
  args: []
  is: '50'
  says: 50 tokens exist, so the owner holds them all
  for:
  - what
- id: owner-code
  code: '0x253d8bd59f2a9e0fbd7bcf5e8d20f22e4ee79fd3'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the owner is an account with an EIP-7702 delegation, which still recovers under the change
  for:
  - justification
- id: owner-nonce
  nonce: '0x253d8bd59f2a9e0fbd7bcf5e8d20f22e4ee79fd3'
  is: 9
  says: the owner account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cb129539, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only relayed calls beside direct calls, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "d84d47935b727b8e9fe7c29845061fe70f37e7d526ebbf4c018a7b2a688e6735"
related: []
---

## What happens

RowdyNFT runs any of its functions for a user who signs a relayed call with ECDSA, or by that user's direct call. A signer whose account takes real code loses the relayed path; an EIP-7702 delegation keeps working. The owner holds all 50 tokens and is the only one who can mint.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xcb129539cc77ce27f9e8ca850d19f863e61b2879#code) runs the call as the user only if ecrecover returns that user.
- [transferFrom and the owner functions](https://etherscan.io/address/0xcb129539cc77ce27f9e8ca850d19f863e61b2879#code) also accept the same user's direct call.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 353-387) builds the typed hash of (nonce, userAddress, functionSignature), requires verify() to return true, bumps the nonce, and calls address(this) with functionSignature followed by userAddress. verify (lines 409-427) requires a non-zero signer and compares it with ecrecover of the typed hash; there is no ERC-1271 branch, no pause flag and no deadline on this path. When msg.sender is the contract itself, msgSender (lines 1622-1641) reads the appended userAddress, and _msgSender (line 1739) uses it, so every ERC-721 function (transferFrom line 1182, approve, setApprovalForAll) and the onlyOwner functions (line 1533: mintTo, initializable, transferOwnership, renounceOwnership) see the signer. The same functions take the user's own direct call, where _msgSender is msg.sender. At the block the owner is 0x253d...9fd3, an account with an EIP-7702 delegation, which still recovers; it holds all 50 minted tokens, and initializable's cap (supplyTracker 50 <= supply 5055) still lets the owner mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 409-427), only ecrecover.
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover forwards all gas, so nothing breaks under the change with nobody migrating.
- Ruled out: a closed path: no pause or deadline guards executeMetaTransaction, and the owner key is live (an EIP-7702-delegated account with nonce 9).
- Ruled out: funds at stake: the address holds no ETH and no priced token (value 0), and the only holders of the NFTs are the owner account (balanceOf 50 of totalSupply 50).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

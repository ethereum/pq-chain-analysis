---
id: pyramids-5afcc59d-signed-shortcut-lost
format: 2
title: Pyramids relayed calls stop for signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code, and the same acts stay open by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9'
  name: Pyramids
  code: verified
  code_url: https://etherscan.io/address/0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ec6aa0491e4087196594e7e3606442b670552eb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders and the owner to send transfers, approvals and ownership changes directly once their accounts
  take real code.
evidence_level: source
checks:
- id: recover
  source: '0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9'
  file: opensea-creatures/contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: verify compares the named user with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9'
  file: opensea-creatures/contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: after the check the contract calls itself with the signed call data
  for:
  - evidence-1
  - what
- id: sender
  source: '0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9'
  file: opensea-creatures/contracts/ERC721Tradable.sol
  line: 101
  has: return ContextMixin.msgSender();
  says: _msgSender is the appended user for a self-call
  for:
  - evidence-1
  - what
- id: direct
  source: '0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9'
  file: opensea-creatures/contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: for a direct caller _msgSender is msg.sender, so the same functions work without a signature
  for:
  - action
  - justification
  - what
- id: approve
  source: '0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 137
  has: _setApprovalForAll(_msgSender(), operator, approved);
  says: approvals act for _msgSender
  for:
  - action
- id: transfer
  source: '0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 156
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transfers act for _msgSender
  for:
  - action
- id: own
  source: '0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: require(owner() == _msgSender()
  says: ownership changes act for _msgSender
  for:
  - action
- id: supply
  call: '0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token has been minted at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9'
  is: '0'
  says: the contract holds no ETH at the block
  for:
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
- who: r-5afcc59d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: Pyramids executeMetaTransaction ECDSA-only (verify checks ecrecover == user), direct
    calls open; supply 0. LOW -> INFORMATIONAL. Refuter agrees; corrected after refutation: ''runs any of its functions''
    narrowed to ''runs a relayed call ... treating that user as the caller'' (mint and withdraw use msg.sender).'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pyramids-5afcc59d-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "ca6e796f7d600660c9026193456fcd184b483aad748917c90db26826164a2aef"
related: []
---

## What happens

Pyramids, an NFT contract, runs a relayed call for a user who signs it with ECDSA, treating that user as the caller. A user whose account takes real code loses that path and keeps the direct call; an EIP-7702 delegation keeps working. No token has been minted and it holds no ETH.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x5afcc59dbe1cbdc6c8d67064f9c7b64efb42abf9#code) requires that ecrecover return the user named in the call, then calls itself as that user.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds an EIP-712 hash of the user's nonce, address and call data, and verify (lines 89-105) requires ecrecover to equal the named user. It then calls the contract itself with the user's address appended; ContextMixin.msgSender (ContentMixin.sol, lines 6-25) reads that address when msg.sender is the contract, and ERC721Tradable overrides _msgSender with it (line 101). So approve, setApprovalForAll, transferFrom and safeTransferFrom (ERC721.sol lines 117, 137, 156, 181) and transferOwnership and renounceOwnership (Ownable.sol line 43) act for the signer. For any other caller msgSender returns msg.sender (line 22), so each of these acts stays open by a direct call. No pause, deadline or role guards the signed path; verify only refuses a zero user. At the block totalSupply is 0, ownerOf(1) reverts, the ETH balance is 0, and owner() is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify has none (lines 89-105).
- Ruled out: a fixed gas amount for the recovery: ecrecover is called by Solidity 0.8.11 with all remaining gas, and executeMetaTransaction forwards all gas to the inner call.
- Ruled out: mint and withdraw use msg.sender, not _msgSender, so they are not reached through the relayed path and are unchanged by it.
- Ruled out: a rated issue: no party holds a signature that the contract checks later; each relayed call is used once by its nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

---
id: hand-69f54353-signed-shortcut-lost
format: 2
title: HAND NFT users whose accounts take real code lose signed relayed calls
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a user whose account takes real code keeps the same acts by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69f5435359cf4b1356117b5b33202b096ba88cc0'
  name: Hand
  label: 'Hands of Creation: HAND Token'
  code: verified
  code_url: https://etherscan.io/address/0x69f5435359cf4b1356117b5b33202b096ba88cc0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xca2a791253086c768f5ce71a9f2d9f069eb1c6eb'
value:
  usd: 298
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to call the contract directly, not through signed relayed calls, once their accounts take real
  code.
evidence_level: source
checks:
- id: exec
  source: '0x69f5435359cf4b1356117b5b33202b096ba88cc0'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: a public function runs a relayed call for a named user
  for:
  - evidence-1
  - what
- id: verify
  source: '0x69f5435359cf4b1356117b5b33202b096ba88cc0'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 98
  - 99
  has: ecrecover(
  says: the named user must equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: selfcall
  source: '0x69f5435359cf4b1356117b5b33202b096ba88cc0'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: after the check the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: direct
  source: '0x69f5435359cf4b1356117b5b33202b096ba88cc0'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: for any caller other than the contract itself, the sender is the direct caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender
  source: '0x69f5435359cf4b1356117b5b33202b096ba88cc0'
  file: contracts/ERC721Tradable.sol
  line: 97
  has: return ContextMixin.msgSender();
  says: the contract's _msgSender is that sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x69f5435359cf4b1356117b5b33202b096ba88cc0'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 158
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: transferFrom accepts the owner or an approved account calling directly
  for:
  - action
  - evidence-2
  - what
- id: collect
  source: '0x69f5435359cf4b1356117b5b33202b096ba88cc0'
  file: contracts/Hand.sol
  line: 61
  has: payable(owner()).transfer(address(this).balance);
  says: the ETH the contract holds (mint proceeds) goes to the owner
  for:
  - whose
- id: mint-on
  call: '0x69f5435359cf4b1356117b5b33202b096ba88cc0'
  fn: minting_enabled()(bool)
  is: true
  says: minting is enabled at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-69f54353, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The HAND NFT''s relayed executeMetaTransaction accepts only an ECDSA signature from the named
    user; every relayed act stays open by direct call: INFORMATIONAL under PQ-19 (was LOW); whose operator (mint
    proceeds). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires ecrecover == userAddress (NativeMetaTransaction.sol:98) and has no ERC-1271 path; ContextMixin.sol:22 falls back to msg.sender, so direct calls remain"
  claims: "a4d1c0dc1f87d7a2f418489ac5da72bbaaea1f1919b2a0bc3043dbab85a79b32"
related: []
---

## What happens

The HAND NFT contract runs a call for a user when a relayer brings that user's ECDSA signature. A user whose account takes real code loses this signed path; an EIP-7702 delegation keeps it. Each relayed function stays open to the user's own direct call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x69f5435359cf4b1356117b5b33202b096ba88cc0#code) requires ecrecover to return the named user, then calls the contract itself on that user's behalf.
- [_msgSender](https://etherscan.io/address/0x69f5435359cf4b1356117b5b33202b096ba88cc0#code) falls back to the direct caller, so transfers, approvals and minting work without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds an EIP-712 hash of (nonce, userAddress, functionSignature), and verify (lines 89-105) requires userAddress == ecrecover(hash, v, r, s). On success it bumps the nonce and calls address(this) with functionSignature followed by userAddress (line 61). ContextMixin.msgSender (lines 6-25) reads the appended address when msg.sender is the contract itself, else returns msg.sender (line 22); ERC721Tradable overrides _msgSender with it (line 97). ERC721 transferFrom, safeTransferFrom, approve, setApprovalForAll, Hand.mintHand and the onlyOwner functions all use _msgSender, so each can be called directly. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for such a user and the relayed path reverts; a direct call still works. At the block minting is enabled, 36 of 23,500 hands are minted, and the owner is an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: verify (lines 89-105) has none, so the signed path is lost, not kept.
- Ruled out: the path being closed: executeMetaTransaction has no pause or owner guard, and minting_enabled() is true at the block.
- Ruled out: a rated issue: the recovery is a Solidity ecrecover that forwards all gas, and no replay is listed for this code; nothing breaks with nobody migrating.
- Ruled out: the ETH held: collect (Hand.sol line 61) sends it to owner() with a 2,300-gas transfer; an owner that moves to real code with a costly receive could not collect it, which is the owner's own migration concern and not this card's issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

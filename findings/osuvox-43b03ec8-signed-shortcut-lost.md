---
id: osuvox-43b03ec8-signed-shortcut-lost
format: 2
title: Osuvox NFT users whose accounts take real code lose relayed calls
status: candidate
severity: INFORMATIONAL
justification: Only the relayed path is lost for an account that takes real code; each function stays open by a
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43b03ec8680566009927060319c5d92722a75498'
  name: Osuvox
  code: verified
  code_url: https://etherscan.io/address/0x43b03ec8680566009927060319c5d92722a75498#code
  copies: 3
  family: 376ea723290e51f7f0bcd08d2d7aacf2
  upgradeable: 'no'
  admin: '0x1c34f6d4f08d724aad25c7027d3837b7cf214c09'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call Osuvox functions directly, not through a relayer, before moving the signing account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x43b03ec8680566009927060319c5d92722a75498'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 104
  has: signer ==
  says: verify requires the address ecrecover returns to equal the user named in the call, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x43b03ec8680566009927060319c5d92722a75498'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 63
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  source: '0x43b03ec8680566009927060319c5d92722a75498'
  file: contracts/common/meta-transactions/ContentMixin.sol
  lines:
  - 11
  - 22
  has: sender = payable(msg.sender);
  says: a direct call acts as msg.sender; only a call from the contract itself reads the appended user
  for:
  - action
  - justification
  - what
- id: mint
  source: '0x43b03ec8680566009927060319c5d92722a75498'
  file: contracts/ERC721Tradable.sol
  line: 48
  has: function mintTo(address _to) public onlyOwner {
  says: only the owner mints tokens
  for:
  - what
- id: supply
  call: '0x43b03ec8680566009927060319c5d92722a75498'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x43b03ec8680566009927060319c5d92722a75498'
  fn: owner()(address)
  is: '0x1c34f6d4f08d724aad25c7027d3837b7cf214c09'
  says: the owner is 0x1c34f6d4f08d724aad25c7027d3837b7cf214c09
  for:
  - what
- id: owner-eoa
  code: '0x1c34f6d4f08d724aad25c7027d3837b7cf214c09'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: owner-nonce
  nonce: '0x1c34f6d4f08d724aad25c7027d3837b7cf214c09'
  min: 163
  says: the owner account has sent at least 163 transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-43b03ec8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Osuvox executeMetaTransaction is ECDSA-only, direct calls stay open;
    candidate with one question (last use of the relayed path). The refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "9576e05b9f82296aa54bbb9c3a8ae6b7c775a9651a9a17420b13acb30f2eeff7"
related: []
---

## What happens

Osuvox is an NFT contract with no tokens minted yet; its owner can mint. A relayer can run any of its functions for a user who signs with ECDSA, and nothing pauses that path. A user whose account takes real code loses it but keeps the direct call; an EIP-7702 delegation keeps working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x43b03ec8680566009927060319c5d92722a75498#code) accepts a call only if ecrecover returns the user named in it, then runs it as that user.
- [totalSupply](https://etherscan.io/address/0x43b03ec8680566009927060319c5d92722a75498#readContract) is 0: no token exists yet.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction, lines 33-67) builds an EIP-712 hash over the user's nonce, address and calldata, and verify (lines 89-105) requires ecrecover to return that user; there is no ERC-1271 branch. It then calls the contract itself with the user's address appended, and _msgSender (ContextMixin, lines 11-22) reads that address when the caller is the contract and msg.sender otherwise, so every function (approve, setApprovalForAll, transfers, and the owner's mintTo and transferOwnership) is also open to a direct call. No pause or flag gates the relay. totalSupply is 0 at the block, so no holder's token can move through it today; the owner, an account without code that has sent 163 transactions, can mint with mintTo.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: verify has none (lines 89-105).
- Ruled out: a fixed gas amount for the recovery: ecrecover is called as a Solidity builtin with all gas.
- Ruled out: a rechecked signature: a relayed call is executed once, at once, and its nonce is bumped; nobody holds it to recheck later.
- Ruled out: the 2 other addresses running this code are not part of this card.

### Questions

- When was executeMetaTransaction last used at this address? The MetaTransactionExecuted logs were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

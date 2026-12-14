---
id: floatingfriendsnft-05da4382-signed-shortcut-lost
format: 2
title: Floating Friends NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only the relayed signed path stops for a holder that moves to real code; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05da4382f67eeb8dd631a6d271b028e42bf31751'
  name: FloatingFriendsNFT
  code: verified
  code_url: https://etherscan.io/address/0xab53853aa0e962baa9f5bfa77ad7bfbb9d98d770#code
  proxy_of: '0xab53853aa0e962baa9f5bfa77ad7bfbb9d98d770'
  copies: 2
  family: 5706d0315f708546f5702a1909eaf63e
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to call the contract directly, not by signed meta-transaction, once their accounts take real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xab53853aa0e962baa9f5bfa77ad7bfbb9d98d770'
  file: contracts/common/NativeMetaTransactionUpgradeable.sol
  lines:
  - 82
  - 90
  has: ecrecover(
  says: verify() requires the named user to equal the address ecrecover returns, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0xab53853aa0e962baa9f5bfa77ad7bfbb9d98d770'
  file: contracts/common/NativeMetaTransactionUpgradeable.sol
  lines:
  - 44
  - 55
  has: address(this).call(
  says: after the signature check the contract calls itself with the user's address appended
  for:
  - action
  - evidence-1
  - what
- id: nomod
  source: '0xab53853aa0e962baa9f5bfa77ad7bfbb9d98d770'
  file: contracts/common/NativeMetaTransactionUpgradeable.sol
  line: 37
  has: ) public payable override returns (bytes memory) {
  says: executeMetaTransaction carries no pause or access modifier
  for:
  - what
- id: ctx
  source: '0xab53853aa0e962baa9f5bfa77ad7bfbb9d98d770'
  file: contracts/common/ContextMixin.sol
  lines:
  - 7
  - 16
  has: if (msg.sender == address(this)) {
  says: a relayed call acts as the appended user
  for:
  - what
- id: direct
  source: '0xab53853aa0e962baa9f5bfa77ad7bfbb9d98d770'
  file: contracts/common/ContextMixin.sol
  line: 19
  has: sender = msg.sender;
  says: a direct call acts as its own sender, so the same functions stay open without a signature
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x05da4382f67eeb8dd631a6d271b028e42bf31751'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused at the block
  for:
  - what
- id: owner1
  call: '0x05da4382f67eeb8dd631a6d271b028e42bf31751'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0x230EFD20f4451145a546B10CafBe681c7d6d8F2D'
  says: tokens belong to outside holders
  for:
  - whose
- id: selfbal
  call: '0x05da4382f67eeb8dd631a6d271b028e42bf31751'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05da4382f67eeb8dd631a6d271b028e42bf31751'
  is: '0'
  says: the contract holds none of its own tokens
  for:
  - whose
- id: lastcall
  logs: '0x05da4382f67eeb8dd631a6d271b028e42bf31751'
  topic: '0x17307eab39ab6107e8899845ad3d59bd9653f200f220920489ca2b5937696c31'
  from: 26059769
  to: 26060768
  count: 1
  says: the latest call in the dossier emitted one ApprovalForAll
  for:
  - notes
- id: name
  source: '0xab53853aa0e962baa9f5bfa77ad7bfbb9d98d770'
  file: contracts/GeweemERC721MinimalUpgradable.sol
  line: 21
  has: contract FloatingFriendsNFT is
  says: the code behind the proxy is the verified contract FloatingFriendsNFT
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05da4382, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-93, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FloatingFriendsNFT proxy: the meta-transaction relay accepts only an ECDSA signature, no ERC-1271;
    direct calls act as msg.sender. Open. Migration notice: INFORMATIONAL (PQ-19), from LOW. Refuter agreed; whose
    (users) backed; the contract name now has a source check.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "0e339e0a96900f81342cc1a07ac0a7585b7bc6503cacf4ed95f287b79dc04e51"
related: []
---

## What happens

Floating Friends NFT lets a relayer run its functions for a holder who signs a meta-transaction with ECDSA. The relay is open: it is not paused and the relay function has no switch. A holder whose account takes real code loses this path; direct calls and an EIP-7702 delegation keep working.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0xab53853aa0e962baa9f5bfa77ad7bfbb9d98d770#code) accepts a call only if ecrecover returns the user named in it, then runs it for that user.

## Reviewer notes

### Mechanism

The proxy runs FloatingFriendsNFT. executeMetaTransaction (NativeMetaTransactionUpgradeable.sol, lines 31-58) builds the EIP-712 hash of (nonce, userAddress, functionSignature), requires verify() (lines 75-91), where userAddress must equal ecrecover of the hash, bumps the nonce and calls address(this) with the user's address appended. ContextMixin.msgSender (lines 7-21) reads that appended address when the caller is the contract itself and msg.sender otherwise, so every function that uses _msgSender (transfers, approvals, mints, role functions) is reachable both by relay and by a direct call from the user. No ERC-1271 or code-size branch exists. executeMetaTransaction has no whenNotPaused or other modifier; token moves through it still need the contract unpaused (_beforeTokenTransfer), and paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: verify() compares only with ecrecover (lines 82-90).
- Ruled out: a closed path: paused() is false at the block and executeMetaTransaction has no guard; 892 tokens are minted.
- Ruled out: a lost act: direct calls use msg.sender (ContextMixin line 19), so every relayed function stays open to the holder directly.
- Ruled out: unused implementation: the address is the proxy users call; its implementation slot points to 0xab53853a, whose code hash matches the dossier.
- Ruled out: the latest call read: one ApprovalForAll event at block 26,060,768, a direct approval, not a meta-transaction; the last use of the relay was not located.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

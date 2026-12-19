---
id: rocketeer-b3767b20-signed-shortcut-lost
format: 2
title: Rocketeer relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop for a holder with real code; direct calls do the same acts, so it is a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  name: Rocketeer
  code: verified
  code_url: https://etherscan.io/address/0xb3767b2033cf24334095dc82029dbf0e9528039d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3ae145545f096e9b6eea9d13c24405afcfddf82'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders who move their accounts to real code to send transfers and approvals directly; relayed calls
  stop for them.
evidence_level: source
checks:
- id: name
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: /contracts/Rocketeer.sol
  line: 11
  has: contract Rocketeer is ERC721Tradable {
  says: the contract is Rocketeer, an ERC-721 built on ERC721Tradable
  for:
  - what
- id: entry
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 33
  has: function executeMetaTransaction(
  says: executeMetaTransaction is the relayed entry point
  for:
  - evidence-2
  - what
- id: head
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 39
  has: ) public payable returns (bytes memory) {
  says: 'executeMetaTransaction carries no modifier: no pause, owner or window gates it'
  for:
  - evidence-2
- id: recover
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 96
  - 99
  has: ecrecover(
  says: verify requires a non-zero user and compares that user with ecrecover's result
  for:
  - evidence-1
  - justification
  - what
- id: nonce-bump
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 52
  has: nonces[userAddress] = nonces[userAddress].add(1);
  says: each relayed call uses up the user's nonce
  for:
  - evidence-2
- id: relay-call
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 62
  has: abi.encodePacked(functionSignature, userAddress)
  says: the contract calls itself with any function data and the user's address appended
  for:
  - justification
  - what
- id: inner-ok
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: /contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 64
  has: require(success, "Function call not successful");
  says: the relayed call must succeed; this is the last check on the path
  for:
  - evidence-2
- id: direct-sender
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: /contracts/common/meta-transactions/ContentMixin.sol
  line: 22
  has: sender = payable(msg.sender);
  says: on a direct call the sender is the caller itself
  for:
  - action
  - evidence-3
  - justification
  - what
- id: tradable-sender
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: /contracts/ERC721Tradable.sol
  line: 98
  has: return ContextMixin.msgSender();
  says: every _msgSender in the contract goes through ContextMixin.msgSender
  for:
  - evidence-3
- id: transfer-direct
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 158
  has: 'require(_isApprovedOrOwner(_msgSender(), tokenId), "ERC721: transfer caller is not owner nor approved");'
  says: transferFrom lets the holder or an approved account move a token by a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: approval-direct
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 138
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll records the caller's own approval on a direct call
  for:
  - action
  - evidence-3
- id: domain
  call: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  fn: getDomainSeperator()(bytes32)
  args: []
  is: '0x07c3ac6a0d4a93b44e696f3c640eeac8d3bf528b70ca0273c4df3055167e3bec'
  says: the EIP-712 domain is set, for name Rocketeer, version 1, this address and chain 1, so signatures can be
    checked here
  for:
  - evidence-2
- id: selector
  selector: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the relayed entry point is in the runtime code
  for:
  - evidence-2
- id: no1271
  bytecode: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  has: 0b135d3f
  absent: true
  says: the runtime code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: owner
  call: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  fn: owner()(address)
  args: []
  is: '0xe3ae145545f096e9b6eea9d13c24405afcfddf82'
  says: the owner at the block; it can only transfer or renounce ownership, and nothing it holds gates the relay
  for:
  - justification
- id: supply
  call: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  fn: totalSupply()(uint256)
  args: []
  is: '3475'
  says: '3,475 tokens are minted, the cap: spawnRocketeer now fails its supply check, and nothing can raise the
    cap'
  for:
  - evidence-2
- id: owner-balance
  call: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3ae145545f096e9b6eea9d13c24405afcfddf82'
  is: '32'
  says: the owner holds 32 of the 3,475 tokens, so other accounts hold the rest
  for:
  - evidence-3
- id: cap
  source: '0xb3767b2033cf24334095dc82029dbf0e9528039d'
  file: /contracts/Rocketeer.sol
  line: 62
  has: require( nextTokenId <= ROCKETEER_MAX_SUPPLY, "Maximum Rocketeer supply reached" );
  says: spawnRocketeer stops once the next token id passes 3,475
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b3767b20, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Rocketeer relayed calls stop for holders
    whose accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:96-99) compares ecrecover with the named user, no 1271; _msgSender is msg.sender directly (ContentMixin.sol:22), so transfers/approvals stay open"
  claims: "3f807d3584900ca53e52e31b321394ace8420c84516cc1cf79c25838cb4ffd8d"
related: []
---

## What happens

Rocketeer runs any of its own functions for a user named in a relayed call when that user's ECDSA signature recovers. A holder whose account takes real code loses this shortcut but can still call the same functions directly; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xb3767b2033cf24334095dc82029dbf0e9528039d#code) compares ecrecover's result with the user named in the call and asks no ERC-1271 contract.
- [executeMetaTransaction](https://etherscan.io/address/0xb3767b2033cf24334095dc82029dbf0e9528039d#code) checks signature, nonce and inner call; its domain is set: live. Minting hit its 3,475 cap.
- [_msgSender](https://etherscan.io/address/0xb3767b2033cf24334095dc82029dbf0e9528039d#code) is the caller itself on a direct call, so a holder's transfers and approvals stay open without a signature.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol, lines 33-67) builds a MetaTransaction from the user's nonce, calls verify (lines 89-105), which requires the named user to be non-zero and equal to ecrecover's result over the EIP-712 hash, bumps the nonce, and calls the contract itself with the user's address appended. ContextMixin.msgSender (lines 11-22) then reads that address; on a direct call it is msg.sender. ERC721Tradable routes _msgSender through it (line 98), so ERC-721 transfers, approvals and the owner's Ownable functions take the same sender either way. spawnRocketeer (Rocketeer.sol, lines 52-65) needs no sender and stops at the cap of 3,475 (line 62); totalSupply is 3,475 at the block, so minting is closed for good, relayed or direct. The relay stays live for transfers and approvals; the owner holds 32 tokens and other accounts the rest. The function has no modifier (line 39) and the contract no pause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify has none (lines 89-105), and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a signer the team holds (PQ-17): the recovered address is compared with the user named in the call, not with a stored key.
- Ruled out: a signed act with no direct twin (PQ-16, PQ-21): every relayed call runs a public function of this contract that a direct call reaches with the caller as sender.
- Ruled out: a proxy or an implementation: the code reads its own state, the domain separator holds this address, and owner() and totalSupply() are read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

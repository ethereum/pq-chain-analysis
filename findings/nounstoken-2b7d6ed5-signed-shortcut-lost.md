---
id: nounstoken-2b7d6ed5-signed-shortcut-lost
format: 2
title: NounsTown holders whose accounts take real code lose delegation by signature
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder who moves to real code; that holder can still call delegate itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b7d6ed5b11a3971a3e89211cb9bff6e8bb62def'
  name: NounsToken
  code: verified
  code_url: https://etherscan.io/address/0x2b7d6ed5b11a3971a3e89211cb9bff6e8bb62def#code
  copies: 2
  family: 2ce345bc22529249daf3f3969de6a882
  upgradeable: 'no'
  admin: '0xee69ed2f3ab411e4fd6c405ab1e02fdea5b97bdb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to delegate with delegate() from their own account once it has real code; delegateBySig stops
  working for them.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2b7d6ed5b11a3971a3e89211cb9bff6e8bb62def'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 139
  - 143
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x2b7d6ed5b11a3971a3e89211cb9bff6e8bb62def'
  file: contracts/base/ERC721Checkpointable.sol
  lines:
  - 112
  - 115
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nosig1271
  selector: '0x2b7d6ed5b11a3971a3e89211cb9bff6e8bb62def'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: supply
  call: '0x2b7d6ed5b11a3971a3e89211cb9bff6e8bb62def'
  fn: totalSupply()(uint256)
  is: '0'
  says: no NounsTown token exists at the block
  for:
  - what
- id: setminter
  source: '0x2b7d6ed5b11a3971a3e89211cb9bff6e8bb62def'
  file: contracts/NounsToken.sol
  lines:
  - 216
  - 217
  has: function setMinter(address _minter) external override onlyOwner whenMinterNotLocked {
  says: the owner can set a new minter while the minter is not locked
  for:
  - what
- id: notlocked
  call: '0x2b7d6ed5b11a3971a3e89211cb9bff6e8bb62def'
  fn: isMinterLocked()(bool)
  is: 'false'
  says: the minter is not locked
  for:
  - what
- id: owner
  call: '0x2b7d6ed5b11a3971a3e89211cb9bff6e8bb62def'
  fn: owner()(address)
  is: '0xee69ed2f3ab411e4fd6c405ab1e02fdea5b97bdb'
  says: the owner at the block
  for:
  - what
- id: ownercode
  code: '0xee69ed2f3ab411e4fd6c405ab1e02fdea5b97bdb'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: ownernonce
  nonce: '0xee69ed2f3ab411e4fd6c405ab1e02fdea5b97bdb'
  is: 107
  says: the owner has sent 107 transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2b7d6ed5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "700d93bd3da506775e04ec0dc3e1efe092169bcb22e241b28ebb877723df21ed"
related: []
---

## What happens

NounsTown lets a holder delegate its votes with an ECDSA signature, or by calling delegate from its own account. A holder whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. The path is dormant: no token exists, and the owner can still name a new minter.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2b7d6ed5b11a3971a3e89211cb9bff6e8bb62def#code) recovers the signer with ecrecover and delegates its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (ERC721Checkpointable.sol, lines 126-144) builds an EIP-712 digest, recovers the signatory with ecrecover, requires it non-zero, consumes its nonce and calls _delegate(signatory, delegatee). There is no ERC-1271 branch. delegate (lines 112-115) calls _delegate(msg.sender, delegatee), so the same act is open to the holder by a direct call. At the block totalSupply() is 0, so delegation moves no votes today. mint (NounsToken.sol line 169) is onlyMinter; the minter at the block is 0x5095f67c855b37964d005b48f8bf52f7f7b57bd1, whose code begins with a Solidity library's address guard. setMinter (lines 216-220) is onlyOwner and whenMinterNotLocked; isMinterLocked() is false and owner() is 0xee69ed2f3ab411e4fd6c405ab1e02fdea5b97bdb, an account with no code and nonce 107, so the owner can install a working minter.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: the verified source has no isValidSignature call.
- Ruled out: a path closed for good: the minter is not locked and the owner is a live account that can set a new minter.
- Ruled out: the other address running this code (family of 2) is not this card's subject; its state was not read.
- Ruled out: a gas finding: ecrecover is called as a Solidity builtin with all remaining gas.

### Questions

- Whose value is at stake is not shown: the contract holds no ETH or priced tokens and no NounsTown token exists at the block; unpriced token holdings were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

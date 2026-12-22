---
id: strsrp1votes-88d4a7d6-signed-shortcut-lost
format: 2
title: Stakers whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for holders who move to real code; they can still delegate by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88d4a7d64e8b51025ef9ae369cea5438cfa472a8'
  name: StRSRP1Votes
  code: verified
  code_url: https://etherscan.io/address/0xfda8c62d86e426d5fb653b6c44a455bb657b693f#code
  proxy_of: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  copies: 4
  family: 22e9cc5f7a83aa6da441f4fe316400de
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell stakers to call delegate directly once their accounts take real code; delegateBySig stops working for
  them.
evidence_level: source
checks:
- id: dbs-fn
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: contracts/p1/StRSRVotes.sol
  line: 118
  has: function delegateBySig(
  says: delegateBySig is the signed delegation entry point
  for:
  - evidence-1
- id: dbs-nomod
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: contracts/p1/StRSRVotes.sol
  line: 125
  has: ) public {
  says: delegateBySig is public with no pause or freeze modifier
  for:
  - what
- id: dbs-expiry
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: contracts/p1/StRSRVotes.sol
  line: 126
  has: 'require(block.timestamp <= expiry, "ERC20Votes: signature expired");'
  says: the only time guard is the signer's own expiry
  for:
  - what
- id: dbs-recover
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: contracts/p1/StRSRVotes.sol
  line: 127
  has: address signer = ECDSAUpgradeable.recover(
  says: the delegator is recovered with ECDSA; no ERC-1271 path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-nonce
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: contracts/p1/StRSRVotes.sol
  line: 133
  has: 'require(nonce == _useDelegationNonce(signer), "ERC20Votes: invalid nonce");'
  says: a per-signer nonce must match
  for:
  - what
- id: dbs-delegate
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: contracts/p1/StRSRVotes.sol
  line: 134
  has: _delegate(signer, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: twin
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: contracts/p1/StRSRVotes.sol
  lines:
  - 114
  - 116
  has: _delegate(_msgSender(), delegatee);
  says: delegate does the same act for the caller by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile, whose answer EIP-8151 changes
  for:
  - what
- id: permit-lib
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: contracts/p1/StRSR.sol
  line: 798
  has: PermitLib.requireSignature(owner, _hashTypedDataV4(structHash), v, r, s);
  says: permit checks the owner through PermitLib
  for:
  - notes
- id: permit-1271
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: contracts/libraries/Permit.sol
  lines:
  - 17
  - 19
  has: IERC1271Upgradeable(owner).isValidSignature(hash, abi.encodePacked(r, s, v)) ==
  says: an owner with code is asked through ERC-1271, so permit is not lost
  for:
  - notes
- id: impl-lock
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: contracts/p1/mixins/Component.sol
  line: 25
  has: constructor() initializer {}
  says: the implementation is initialized in its constructor
  for:
  - notes
- id: upgrade-auth
  source: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  file: contracts/p1/mixins/Component.sol
  lines:
  - 51
  - 57
  has: require(main.hasRole(OWNER, _msgSender()), "governance only");
  says: upgrades need Main's OWNER role
  for:
  - notes
- id: impl-slot
  storage: '0x88d4a7d64e8b51025ef9ae369cea5438cfa472a8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fda8c62d86e426d5fb653b6c44a455bb657b693f'
  says: the proxy runs the cited implementation
  for:
  - evidence-2
  - what
- id: init-proxy
  storage: '0x88d4a7d64e8b51025ef9ae369cea5438cfa472a8'
  slot: '0x0'
  is: 1
  says: the proxy is initialized (_initialized = 1)
  for:
  - evidence-2
  - what
- id: init-impl
  storage: '0xfda8c62d86e426d5fb653b6c44a455bb657b693f'
  slot: '0x0'
  is: 1
  says: the implementation is locked at its own address
  for:
  - notes
- id: supply
  call: '0x88d4a7d64e8b51025ef9ae369cea5438cfa472a8'
  fn: totalSupply()(uint256)
  is: 0
  says: no stake exists at the block
  for:
  - evidence-2
  - what
- id: main
  call: '0x88d4a7d64e8b51025ef9ae369cea5438cfa472a8'
  fn: main()(address)
  is: '0xc746bda9c944698024f3a464960aa0ba88feb36c'
  says: the Main whose OWNER role can upgrade this proxy
  for:
  - evidence-2
- id: paused
  call: '0xc746bda9c944698024f3a464960aa0ba88feb36c'
  fn: pausedOrFrozen()(bool)
  is: false
  says: Main is not paused or frozen at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-88d4a7d6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Stakers whose accounts take real code lose
    delegation by signature. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (StRSRVotes.sol 118-135) recovers the signer by ECDSA only, no modifier; delegate (114-116) does the same act directly; proxy runs it, supply 0, Main not paused"
  claims: "f6a977c01f9e88c8f01345273716e214a9cbf692f64b81237e3aa21a153fc837"
related: []
---

## What happens

This staking token lets a holder delegate its votes by an ECDSA signature or by calling delegate itself. A holder that moves to real code loses the signed way only; an EIP-7702 delegation keeps working. Signed delegation has no pause check and is open, but no stake exists at the block.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xfda8c62d86e426d5fb653b6c44a455bb657b693f#code) recovers the signer with ECDSA only and delegates for it; delegate does the same for the caller.
- The [proxy](https://etherscan.io/address/0x88d4a7d64e8b51025ef9ae369cea5438cfa472a8#code) runs this code, is initialized and has a total supply of 0; its Main is not paused.

## Reviewer notes

### Mechanism

delegateBySig (StRSRVotes.sol 118-135) checks the expiry (126), recovers the signer of the EIP-712 Delegation message with ECDSAUpgradeable.recover (127; ecrecover at ECDSAUpgradeable.sol 157), requires the signer's delegation nonce (133) and calls _delegate(signer, delegatee) (134). The function carries no modifier (125) and _delegate (156-164) has no flag, cap or window. delegate (114-116) does the same for msg.sender. Under EIP-8151 a holder with real code recovers nothing, recover reverts, and only delegate remains. Upgrades are gated by Main's OWNER role (Component.sol 51-57). At the block the proxy's totalSupply is 0, so a delegation moves no votes today; Main is not paused or frozen.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path in delegateBySig: none (StRSRVotes.sol 118-135).
- Ruled out: permit as the lost shortcut: PermitLib asks an owner with code through ERC-1271 and does not recover (Permit.sol 17-22; StRSR.sol 798).
- Ruled out: a fixed gas amount: the library uses Solidity ecrecover with all gas (ECDSAUpgradeable.sol 157).
- Ruled out: an unused implementation: this address is the proxy; the implementation locks itself in its constructor (Component.sol 25).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

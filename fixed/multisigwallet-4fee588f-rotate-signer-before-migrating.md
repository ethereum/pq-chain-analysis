---
id: multisigwallet-4fee588f-rotate-signer-before-migrating
format: 2
title: Multisig owners must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; two owners can replace an owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  name: MultiSigWallet
  code: verified
  code_url: https://etherscan.io/address/0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78#code
  copies: 2
  family: f6c8709d3061ec7becc981e067829da9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Replace an owner through execute with removeOwner and addOwner before that owner's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  file: MultiSigWallet.sol
  line: 73
  has: address recovered = ecrecover(
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  file: MultiSigWallet.sol
  lines:
  - 76
  - 79
  has: if(isOwner[recovered]) {
  says: a signature counts only when the recovered address is a stored owner, and the call runs at the threshold
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  file: MultiSigWallet.sol
  line: 94
  has: function addOwner(address _owner) public onlyWallet {
  says: addOwner adds an owner, callable only by the wallet
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  file: MultiSigWallet.sol
  line: 107
  has: function removeOwner(address _owner) public onlyWallet {
  says: removeOwner removes an owner, callable only by the wallet
  for:
  - action
  - evidence-2
  - justification
- id: onlywallet
  source: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  file: MultiSigWallet.sol
  line: 32
  has: require(msg.sender == address(this)
  says: owner changes run only when the wallet calls itself, through execute
  for:
  - action
  - evidence-2
  - what
- id: threshold
  call: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  fn: threshold()(uint256)
  is: '2'
  says: two owner signatures are needed
  for:
  - evidence-2
  - justification
  - what
- id: count
  call: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  fn: ownersCount()(uint256)
  is: '3'
  says: the wallet has three owners
  for:
  - what
- id: o1
  call: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  fn: isOwner(address)(bool)
  args:
  - '0x1c385bbb6bd2edb66fb5b752532b3e9ef705d25d'
  is: 'true'
  says: 0x1c38...d25d is an owner
  for:
  - what
- id: o2
  call: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  fn: isOwner(address)(bool)
  args:
  - '0x36b300079b70822dfcd73911fc7d932f45cfb916'
  is: 'true'
  says: 0x36b3...b916 is an owner
  for:
  - what
- id: o3
  call: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  fn: isOwner(address)(bool)
  args:
  - '0x4a804ddb1a75de64d0101d8c53f75cdcf654ff24'
  is: 'true'
  says: 0x4a80...ff24 is an owner
  for:
  - what
- id: added
  logs: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  topic: '0x994a936646fe87ffe4f1e469d3d6aa417d6b855598397f323de5b449f765f0c3'
  from: 7087710
  to: 7087710
  count: 3
  says: the constructor added three owners at deployment
  for:
  - notes
- id: c1
  code: '0x1c385bbb6bd2edb66fb5b752532b3e9ef705d25d'
  is: empty
  says: owner 0x1c38...d25d has no code
  for:
  - notes
- id: c2
  code: '0x36b300079b70822dfcd73911fc7d932f45cfb916'
  is: empty
  says: owner 0x36b3...b916 has no code
  for:
  - notes
- id: c3
  code: '0x4a804ddb1a75de64d0101d8c53f75cdcf654ff24'
  is: empty
  says: owner 0x4a80...ff24 has no code
  for:
  - notes
- id: wnonce
  call: '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  fn: nonce()(uint256)
  is: '9'
  says: the wallet has executed nine calls
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4fee588f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Argent-style 2-of-3 multisig: execute recovers each signature with ecrecover and counts it if
    the signer is an owner, with no ERC-1271 path; the other owners can replace an owner with removeOwner and addOwner
    through execute (3 owners, threshold 2). execute is the only way out, so impact is funds-locked if two owners
    migrate unprepared. A migration notice (PQ-17, INFORMATIONAL, was LOW). Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; the card's claims, pattern and INFORMATIONAL rating fit the rules, and the signed path's state at the block is stated."
  claims: "1ac1e944c4bc083cfc8731d5657d85bfbd60db7d9af3bf125fd4f2e45778f828"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose and one of them sends the transaction, since execute has no caller check (MultiSigWallet.sol:61); that sender first calls each migrated owner's wallet, which vouches for the signature execute recovers with ecrecover (line 73) and counts by isOwner (line 76). The call forwards all gas (line 79), so nothing else locks."
related: []
---

## What happens

This 2-of-3 multisig moves funds only through execute, which counts ECDSA signatures from its three owner keys. An owner whose account takes real code no longer counts; an EIP-7702 delegation keeps working. If two owners move unprepared, nothing can leave the wallet. It holds no ETH.

## Evidence

- [execute](https://etherscan.io/address/0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78#code) recovers each signature with ECDSA and counts it only if the address is a stored owner.
- [addOwner and removeOwner](https://etherscan.io/address/0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78#code) can only be called by the wallet itself, through execute with two owners' signatures.

## Reviewer notes

### Mechanism

execute (lines 61-87) hashes the call with the wallet nonce, recovers each 65-byte signature with ecrecover (line 73), requires the recovered addresses in ascending order (line 74) and counts those for which isOwner is true (line 76); at threshold it makes the call. addOwner, removeOwner and changeThreshold (lines 94-124) are onlyWallet, so they run only through execute. At block 26,438,999: threshold 2, ownersCount 3, wallet nonce 9 (nine executed calls). The constructor (deployed at block 7,087,710) emitted OwnerAdded for 0x1c38...d25d, 0x36b3...b916 and 0x4a80...ff24; all three are still owners and with ownersCount 3 they are the whole set. All three have no code and have sent no transaction. If an owner's account takes real code, its recovery returns nothing, so its signature no longer counts (and as recovered address 0 fails the ordering check); the other two still reach the threshold and can replace it. If two do, execute can never reach the threshold and the wallet has no other exit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or other path for owners with code: execute is the only entry point and calls no isValidSignature (lines 61-87).
- Ruled out: a direct owner call: addOwner, removeOwner and changeThreshold require msg.sender to be the wallet itself (line 32).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the available gas (line 73).
- Ruled out: a proxy or upgrade path: the scaffold read no proxy slots and no DELEGATECALL; the code is not upgradeable.
- Ruled out: owners already contracts: all three constructor owners have empty code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

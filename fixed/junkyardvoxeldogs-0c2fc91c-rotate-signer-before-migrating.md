---
id: junkyardvoxeldogs-0c2fc91c-rotate-signer-before-migrating
format: 2
title: 'JunkyardVoxelDogs: move ownership before the owner account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can hand ownership to another key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x0c2fc91c4447459e5426aedddd9b3693402593ef"
  name: "JunkyardVoxelDogs"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0c2fc91c4447459e5426aedddd9b3693402593ef#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x404d1fddd2c45997aaf8eefacf6a4d1e86f72aef"
value:
  usd: 180
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Transfer ownership to another key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: entry
  selector: '0x0c2fc91c4447459e5426aedddd9b3693402593ef'
  fn: whitelistPurchase(uint256,bytes)
  says: whitelistPurchase, the signed entry, is in the deployed code
  for:
  - what
  - evidence-1
- id: recover
  source: '0x0c2fc91c4447459e5426aedddd9b3693402593ef'
  file: contracts/polygon/JunkyardVoxelDogs.sol
  line: 129
  has: address signer = ECDSA.recover(digest, signature);
  says: whitelistPurchase recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0x0c2fc91c4447459e5426aedddd9b3693402593ef'
  file: contracts/polygon/JunkyardVoxelDogs.sol
  line: 130
  has: require(signer == owner(), "Invalid signature, you are not whitelisted");
  says: the recovered address must be the owner
  for:
  - what
  - evidence-1
  - justification
- id: no-1271
  bytecode: '0x0c2fc91c4447459e5426aedddd9b3693402593ef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x0c2fc91c4447459e5426aedddd9b3693402593ef'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
  - evidence-1
- id: setter
  source: '0x0c2fc91c4447459e5426aedddd9b3693402593ef'
  file: openzeppelin-solidity/contracts/access/Ownable.sol
  line: 61
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership, and with it the signing role, to another account
  for:
  - what
  - evidence-2
  - justification
  - action
- id: owner
  call: '0x0c2fc91c4447459e5426aedddd9b3693402593ef'
  fn: owner()(address)
  is: '0x404d1fddd2c45997aaf8eefacf6a4d1e86f72aef'
  says: the owner, whose signature whitelistPurchase requires, is 0x404d1fdd at the block
  for:
  - what
  - evidence-2
  - evidence-3
  - action
- id: owner-code
  code: '0x404d1fddd2c45997aaf8eefacf6a4d1e86f72aef'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - what
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x404d1fddd2c45997aaf8eefacf6a4d1e86f72aef'
  min: 1
  says: the owner has sent transactions
  for:
  - evidence-3
  - notes
- id: guard-limit
  source: '0x0c2fc91c4447459e5426aedddd9b3693402593ef'
  file: contracts/polygon/JunkyardVoxelDogs.sol
  line: 124
  has: require(_nextTokenId() + amount - 1 <= purchaseableLimit, "Not enough purchaseable");
  says: 'guard: whitelistPurchase mints only while the next token id stays within purchaseableLimit'
  for:
  - what
  - notes
- id: guard-limit-next
  storage: '0x0c2fc91c4447459e5426aedddd9b3693402593ef'
  slot: '0x1'
  is: '0x28e0'
  says: 'guard: the next token id (_currentIndex, slot 1) is 10,464 at the block'
  for:
  - what
  - notes
- id: guard-limit-state
  storage: '0x0c2fc91c4447459e5426aedddd9b3693402593ef'
  slot: '0xc'
  is: '0x2ee0'
  says: 'guard: purchaseableLimit (slot 12) is 12,000 at the block, so up to 1,537 more can be minted'
  for:
  - what
  - notes
- id: guard-per-sender
  source: '0x0c2fc91c4447459e5426aedddd9b3693402593ef'
  file: contracts/polygon/JunkyardVoxelDogs.sol
  line: 122
  has: require(whitelistMinted[msg.sender] + amount <= whitelistMaxAmount, "You can only own 5 at this stage");
  says: 'guard: a per-sender counter of 5, which a new buyer meets'
  for:
  - notes
sources:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistPurchase requires the recovered signer to be owner() (JunkyardVoxelDogs 129-130) with room left; transferOwnership can move the key first."
  claims: "21b44d0ffd64151ff3985570f7912241f3e7b15df68f5fc91418dfccf509f0a5"
related: []
---

## What happens

JunkyardVoxelDogs sells to allowlisted buyers in whitelistPurchase, which requires an ECDSA signature by the owner; the sale has room left. If the owner's account takes real code its signatures are refused; an EIP-7702 delegation still works. The owner can hand ownership to another key first.

## Evidence

- [whitelistPurchase](https://etherscan.io/address/0x0c2fc91c4447459e5426aedddd9b3693402593ef#code) recovers the signature with ECDSA and accepts only the owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0x0c2fc91c4447459e5426aedddd9b3693402593ef#code) hands ownership, and with it the signing role, to another account; only the owner can call it.
- The owner at the block is [0x404d…2aef](https://etherscan.io/address/0x404d1fddd2c45997aaf8eefacf6a4d1e86f72aef), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

whitelistPurchase (contracts/polygon/JunkyardVoxelDogs.sol, line 119) hashes 'vx ascension', the contract and the caller, recovers a signer on line 129 and requires on line 130 that it is owner(). The owner is the only signer: there is no separate signer key. Neither isValidSignature selector is in the code, so the owner's account is never asked. transferOwnership (Ownable.sol, line 61) changes the owner, and with it the signer. Under EIP-8151 the recovery returns no address for an account with real code, so the owner's signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Every guard on the signed path, read at the block: the next token id is 10,464 and purchaseableLimit is 12,000 (line 124), so the sale has room; setPurchaseable (line 140, onlyOwner) moves the limit. The amount, price and per-sender limit of 5 (lines 120 to 123) are met by the buyer. whitelistLimit, the hour-long allowlist window setPurchaseable opens, is not read by whitelistPurchase. The path is live.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and whitelistPurchase has no such branch.
- The card this replaces named a craft path that is not in this contract's code.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-09: signed path, guards and owner read at the block; filed as a migration notice.

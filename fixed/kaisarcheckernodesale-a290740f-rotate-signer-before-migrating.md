---
id: kaisarcheckernodesale-a290740f-rotate-signer-before-migrating
format: 2
title: 'KaisarCheckerNodeSale: rotate the signer before that account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Sale is shut; if governance reopens it, a signer with real code breaks referrals until setSigner
  replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  name: KaisarCheckerNodeSale
  code: verified
  code_url: https://etherscan.io/address/0xa290740f072746f214e45fe915166ff5f6e36a36#code
  copies: 2
  family: cc990c7b315ea440d35075a6f5cf1b07
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  line: 436
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: isValidRefBySignature recovers the referral signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  line: 437
  has: return recoveredAddress != address(0) && recoveredAddress == signer;
  says: the recovered address must be non-zero and equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sig-guard
  source: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  lines:
  - 101
  - 112
  has: 'isValidRefBySignature(user, refBy, deadline, v, r, s), "KaisarCheckerNodeSale: invalid signature"'
  says: the modifier reverts when the referral signature does not recover to the signer
  for:
  - what
- id: entry-commit
  source: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  line: 178
  has: onlyValidRefBySignature(msg.sender, refBy, deadline, v, r, s)
  says: commitWithRef requires the referral signature check for msg.sender
  for:
  - what
- id: entry-buy
  source: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  line: 235
  has: onlyValidRefBySignature(msg.sender, refBy, deadline, v, r, s)
  says: buyWithRef requires the referral signature check for msg.sender
  for:
  - what
- id: shut-commit
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  fn: commitWithRef(address,uint256,address,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'KaisarCheckerNodeSale: commitment period has ended'
  says: at the block commitWithRef reverts because the commitment period has ended
  for:
  - justification
  - what
- id: shut-buy
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  fn: buyWithRef(address,uint256,address,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'KaisarCheckerNodeSale: sale period has ended'
  says: at the block buyWithRef reverts because the sale period has ended
  for:
  - justification
  - what
- id: commit-batch
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  fn: commitBatch()(uint256,uint256)
  is:
  - 1736812800
  - 1739491200
  says: commitBatch returns start 1736812800 and end 1739491200
  for:
  - what
- id: sale-batch
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  fn: saleBatch()(uint256,uint256)
  is:
  - 1739491200
  - 1741132800
  says: saleBatch returns start 1739491200 and end 1741132800
  for:
  - what
- id: set-signer
  source: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  lines:
  - 332
  - 334
  has: function setSigner(address _signer) external onlyGovernance
  says: setSigner is gated by onlyGovernance and calls _setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-signer-write
  source: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  lines:
  - 462
  - 465
  has: signer = _signer;
  says: _setSigner writes the signer storage slot
  for:
  - action
- id: set-signer-guard
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  fn: setSigner(address)
  args:
  - '0xa367a4cf6717a201e4d12940727bd2f141136b41'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Only governance
  says: setSigner reverts for a caller that is not governance
  for:
  - action
  - justification
- id: gov-signer
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  data: '0x6c19e783000000000000000000000000a367a4cf6717a201e4d12940727bd2f141136b41'
  from: '0x970a0ad5b9eca515595c22e3a881aac6417acf82'
  reverts: false
  is: 0x
  says: governance can call setSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-batch
  source: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  lines:
  - 303
  - 308
  has: function setCommitBatch(
  says: setCommitBatch sets the commit window and governance may call it
  for:
  - evidence-2
  - what
- id: set-sale
  source: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  file: contracts/checker-license/KaisarCheckerNodeSale.sol
  lines:
  - 310
  - 315
  has: function setSaleBatch(
  says: setSaleBatch sets the sale window and governance may call it
  for:
  - evidence-2
  - what
- id: gov-reopen
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  data: '0x107885a9000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000006b4b58a0'
  from: '0x970a0ad5b9eca515595c22e3a881aac6417acf82'
  reverts: false
  is: 0x
  says: governance can call setCommitBatch at the block
  for:
  - evidence-2
  - what
- id: gov-sale
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  data: '0xf5798532000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000006b4b58a0'
  from: '0x970a0ad5b9eca515595c22e3a881aac6417acf82'
  reverts: false
  is: 0x
  says: governance can call setSaleBatch at the block
  for:
  - evidence-2
  - what
- id: governance
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  fn: governance()(address)
  is: '0x970a0ad5b9eca515595c22e3a881aac6417acf82'
  says: the governance address at the block
  for:
  - action
  - what
- id: gov-code
  code: '0x970a0ad5b9eca515595c22e3a881aac6417acf82'
  is: empty
  says: the governance account has no code at the block
  for:
  - evidence-2
  - what
- id: gov-nonce
  nonce: '0x970a0ad5b9eca515595c22e3a881aac6417acf82'
  min: 1
  says: the governance account has sent transactions
  for:
  - what
- id: signer
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  fn: signer()(address)
  is: '0xa367a4cf6717a201e4d12940727bd2f141136b41'
  says: the stored signer at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-slot
  storage: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  slot: '0x3'
  is: '0x000000000000000000000000a367a4cf6717a201e4d12940727bd2f141136b41'
  says: the signer storage slot holds the same address the getter returns
  for:
  - evidence-3
- id: signer-code
  code: '0xa367a4cf6717a201e4d12940727bd2f141136b41'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: ticket-count
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  fn: ticketCount()(uint256)
  is: 0
  says: no ticket was created at the block
  for:
  - notes
- id: user-count
  call: '0xa290740f072746f214e45fe915166ff5f6e36a36'
  fn: userCount()(uint256)
  is: 0
  says: no user was recorded at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a290740f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): KaisarCheckerNodeSale requires a referral signature
    recovering to a stored signer in commitWithRef and buyWithRef; setSigner is callable by governance, which can
    also reopen the ended sale and commit windows. At block 26,438,999 the signer and governance are code-less accounts,
    the windows revert (dormant), and governance calls to setSigner, setCommitBatch and setSaleBatch succeed; no
    ERC-1271 path. A signer account taking real code breaks the signed referral path until replaced, a 7702 delegation
    keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: commitWithRef/buyWithRef check ecrecover against stored signer replaceable by governance, which can reopen the ended windows; signer and governance code-less at the block; no ERC-1271."
  claims: "0dc3ea34612c92590cd9f58e6e8676a56223b61a6208c850d08c978db21c5640"
related: []
---

## What happens

KaisarCheckerNodeSale's commitWithRef and buyWithRef need a referral signature that recovers to the stored signer. Both sale windows ended at the block. Governance can reopen them; if the signer's account takes real code, both fail until setSigner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [isValidRefBySignature](https://etherscan.io/address/0xa290740f072746f214e45fe915166ff5f6e36a36#code) recovers the referral signature with ECDSA and requires it to equal the stored signer.
- [setSigner, setCommitBatch and setSaleBatch](https://etherscan.io/address/0xa290740f072746f214e45fe915166ff5f6e36a36#code) replace the signer and reopen the ended windows; governance has no code.
- The signer at the block is [0xa367…6b41](https://etherscan.io/address/0xa367a4cf6717a201e4d12940727bd2f141136b41), an account without code.

## Reviewer notes

### Mechanism

isValidRefBySignature (contracts/checker-license/KaisarCheckerNodeSale.sol, line 418) returns false past its deadline, hashes an EIP-712 digest from DOMAIN_SEPARATOR and REF_TYPEHASH over user, refBy and deadline, recovers an address with ecrecover on line 436 and returns true when it is non-zero and equals the stored signer (line 437). commitWithRef (line 166) and buyWithRef (line 223) require it through onlyValidRefBySignature (lines 178, 235) for msg.sender. The signer is written by _setSigner (line 462), called by setSigner (line 332, onlyGovernance). Under EIP-8151 the recovery returns no address for an account with real code, so a signer whose account takes real code fails both functions until governance calls setSigner; an EIP-7702 delegation still recovers. At the block both sale windows have ended: commitBatch ends at 1739491200 and saleBatch at 1741132800, and calls to commitWithRef and buyWithRef revert in their window checks (lines 70, 91). Governance (0x970a0ad5b9eca515595c22e3a881aac6417acf82, no code, nonce 35) can reopen them with setCommitBatch (line 303) or setSaleBatch (line 310) and replace the signer with setSigner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code; isValidRefBySignature compares the ECDSA recovery with the stored signer (lines 436-437).
- Ruled out: A fixed gas amount: ecrecover is the Solidity builtin at line 436, with no gas parameter; no gas limit is fixed in the source.
- Ruled out: A signature another party relied on: isValidRefBySignature is a view helper called inside commitWithRef and buyWithRef, so it is checked in the same transaction that records the purchase; no signature is stored for later.
- Ruled out: The signed path is live: calls to commitWithRef and buyWithRef at the block revert in their window checks. It is dormant, not closed for good: governance can call setCommitBatch and setSaleBatch.
- Ruled out: A direct call that replaces the referral signature: commit and buy place orders without a referral signature, but they are separate functions; commitWithRef and buyWithRef still require the referral signature.
- Ruled out: A key that is unset or a contract: signer() returns 0xa367a4cf6717a201e4d12940727bd2f141136b41, an account with no code; governance() returns 0x970a0ad5b9eca515595c22e3a881aac6417acf82, an account with no code and 35 transactions sent.
- Ruled out: That this address is an unused implementation or a copy: it has its own governance, signer and state at the block; the header records 2 addresses running this code, and this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

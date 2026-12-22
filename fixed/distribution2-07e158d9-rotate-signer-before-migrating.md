---
id: distribution2-07e158d9-rotate-signer-before-migrating
format: 2
title: XCoin distribution stops paying claims if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the owner can hand the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  name: Distribution2
  project: xcoin-labs
  code: verified
  code_url: https://etherscan.io/address/0x07e158d93f2e7c0509967243e924d8a6bf94db6e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3910a8e28d82b604b2f6ec001c7badc9399e0ba2'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new ECDSA key and re-sign open claims with it before moving the owner's account
  to real code.
evidence_level: source
checks:
- id: author
  source: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  file: src/Distribution2.sol
  line: 11
  has: '@author XCoin Labs'
  says: the verified source names XCoin Labs as its author
  for:
  - project
- id: recover
  source: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  file: src/Distribution2.sol
  lines:
  - 108
  - 109
  has: address signer = ECDSA.recover(hash, signature);
  says: claim recovers the signer of the EIP-712 Claim message with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  file: src/Distribution2.sol
  lines:
  - 110
  - 112
  has: if (signer != owner()) {
  says: claim reverts unless the recovered signer is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  file: src/Distribution2.sol
  lines:
  - 119
  - 123
  has: i_token.safeTransfer(account, claimAmount);
  says: a valid claim sends the account its amount, capped at the balance
  for:
  - what
  - whose
- id: expired-check
  source: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  file: src/Distribution2.sol
  lines:
  - 103
  - 105
  has: if (_isExpired()) {
  says: claim reverts after the expiry
  for:
  - evidence-1
- id: withdraw
  source: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  file: src/Distribution2.sol
  lines:
  - 136
  - 150
  has: function withdraw(address account) external onlyOwner {
  says: the owner withdraws the whole remaining balance to an account it names, by a direct call
  for:
  - whose
- id: withdraw-expired
  source: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  file: src/Distribution2.sol
  lines:
  - 138
  - 140
  has: if (!_isExpired()) {
  says: withdraw reverts before the expiry
  for:
  - whose
- id: zero
  source: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: throw
  source: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts with ECDSAInvalidSignature() on an invalid signature
  for:
  - what
- id: transfer
  source: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  lines:
  - 84
  - 88
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can install a new owner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  fn: owner()(address)
  is: '0x3910a8e28d82b604b2f6ec001c7badc9399e0ba2'
  says: the owner whose signature claims need
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0x3910a8e28d82b604b2f6ec001c7badc9399e0ba2'
  is: empty
  says: the owner is an account without code, so it can sign today
  for:
  - action
  - evidence-2
  - justification
- id: expiry
  call: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  fn: getExpiry()(uint256)
  is: '1829088000'
  says: the expiry is timestamp 1,829,088,000
  for:
  - evidence-1
- id: not-expired
  call: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  fn: isExpired()(bool)
  is: 'false'
  says: the distribution has not expired, so claims are open
  for:
  - evidence-1
- id: balance
  call: '0x54ca815817ab29c389053f47ffb6d57aee958877'
  fn: balanceOf(address)(uint256)
  args:
  - '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  is: '9899982000000000000000000000'
  says: the contract holds 9,899,982,000 XCOIN (18 decimals)
  for:
  - what
- id: supply
  call: '0x54ca815817ab29c389053f47ffb6d57aee958877'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: XCOIN's supply is 10,000,000,000, so the contract holds 99% of it
  for:
  - what
- id: symbol
  call: '0x54ca815817ab29c389053f47ffb6d57aee958877'
  fn: symbol()(string)
  is: XCOIN
  says: the token is XCOIN
  for:
  - what
- id: token
  call: '0x07e158d93f2e7c0509967243e924d8a6bf94db6e'
  fn: getToken()(address)
  is: '0x54ca815817ab29c389053f47ffb6d57aee958877'
  says: the token this contract distributes is XCOIN
  for:
  - notes
- id: nonce-before
  nonce: '0x3910a8e28d82b604b2f6ec001c7badc9399e0ba2'
  is: 4
  at: 24618143
  says: the owner had sent 4 transactions by block 24,618,143
  for:
  - evidence-2
- id: nonce-after
  nonce: '0x3910a8e28d82b604b2f6ec001c7badc9399e0ba2'
  is: 5
  at: 24618144
  says: the owner sent its fifth transaction in block 24,618,144
  for:
  - evidence-2
- id: nonce-now
  nonce: '0x3910a8e28d82b604b2f6ec001c7badc9399e0ba2'
  is: 5
  says: the owner has sent no transaction since block 24,618,144
  for:
  - evidence-2
- id: fund-tx
  tx: '0xe628d27804358e1c86fd7457abbc24fb489daeea0ddb27fd46c36a0017a61059'
  to: '0x1d3f9511ed01f7a8f0071e92c05c2bd439a91706'
  ok: true
  says: the owner's call to the earlier distribution's withdraw, naming this contract, succeeded
  for:
  - evidence-2
- id: fund-log
  logs: '0x54ca815817ab29c389053f47ffb6d57aee958877'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 24618144
  to: 24618144
  topics:
  - '0x0000000000000000000000001d3f9511ed01f7a8f0071e92c05c2bd439a91706'
  - '0x00000000000000000000000007e158d93f2e7c0509967243e924d8a6bf94db6e'
  count: 1
  has: 1ffd12bb992ebda484c00000
  says: in block 24,618,144 the earlier distribution sent this contract 9,899,982,000 XCOIN
  for:
  - evidence-2
- id: v1-owner
  call: '0x1d3f9511ed01f7a8f0071e92c05c2bd439a91706'
  fn: owner()(address)
  is: '0x3910a8e28d82b604b2f6ec001c7badc9399e0ba2'
  says: the earlier distribution has the same owner
  for:
  - notes
- id: v1-token
  call: '0x1d3f9511ed01f7a8f0071e92c05c2bd439a91706'
  fn: getToken()(address)
  is: '0x54ca815817ab29c389053f47ffb6d57aee958877'
  says: the earlier distribution handed out the same token
  for:
  - notes
- id: v1-expired
  call: '0x1d3f9511ed01f7a8f0071e92c05c2bd439a91706'
  fn: isExpired()(bool)
  is: 'true'
  says: the earlier distribution has expired
  for:
  - notes
- id: v1-empty
  call: '0x54ca815817ab29c389053f47ffb6d57aee958877'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d3f9511ed01f7a8f0071e92c05c2bd439a91706'
  is: '0'
  says: the earlier distribution holds no XCOIN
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
- who: r-07e158d9, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XCoin Labs Distribution2: holds 9,899,982,000 XCOIN (99% of supply) and pays claims only when
    the ECDSA signer equals the current owner() (line 110); a zero recovery reverts ECDSAInvalidSignature(). Live:
    claims open until timestamp 1,829,088,000. The owner (EOA) can already void open claims without migrating (transferOwnership),
    so a notice, not PQ-15. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed and noted that claims signed
    by the old key stay void after a handover; I tightened what-2 to say so and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm live, funded claims require owner ECDSA signatures; ownership rotation replaces the signer, and no duplicate exists."
  claims: "ecce0bb76162a93898889c91d29c03f7cd470e25c0718e956b1d7d9ee3b79d79"
related: []
---

## What happens

XCoin's distribution contract holds 9,899,982,000 XCOIN, 99% of the supply, and pays it to accounts that present a claim signed by its owner. If the owner's account takes real code, every claim it signed reverts; only claims re-signed by a new owner key pay out.

## Evidence

- [claim](https://etherscan.io/address/0x07e158d93f2e7c0509967243e924d8a6bf94db6e#code) recovers the signer with ECDSA and requires it to equal owner(); claims are open until timestamp 1,829,088,000.
- The owner, 0x3910…0ba2, has no code and has sent no transaction since [block 24,618,144](https://etherscan.io/tx/0xe628d27804358e1c86fd7457abbc24fb489daeea0ddb27fd46c36a0017a61059), when it funded this contract.

## Reviewer notes

### Mechanism

claim(account, amount, signature) reverts if the account already claimed, the amount is zero or the expiry has passed (block.timestamp > i_expiry, immutable 1,829,088,000; isExpired() is false at the block). It hashes Claim(account, amount) under EIP-712, recovers the signer with OpenZeppelin's ECDSA.recover and reverts with Distribution2__InvalidSignature unless the signer equals owner(). It then sends the account the amount, capped at the balance. Under EIP-8151, if the owner's account holds real code, ecrecover returns zero and ECDSA.recover reverts with ECDSAInvalidSignature(), so every claim fails; an EIP-7702 delegation still recovers. The owner is an account without code that can sign today, so the signed path is live. transferOwnership (onlyOwner) installs a new owner; claims signed by the old key then stop counting and must be re-signed. withdraw(account) is onlyOwner and works only after expiry; it sends the whole remaining balance to the owner's chosen account by a direct call, without a signature. The owner deployed an earlier distribution of the same token at 0x1d3f…1706, which is expired and empty; at block 24,618,144 the owner called its withdraw to move its 9,899,982,000 XCOIN here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: claim has none, it compares the ECDSA recovery with owner() only.
- Ruled out: a rated re-checked-voucher issue: the owner can already void every outstanding claim without migrating, by transferOwnership to another key, so claimants never held a claim the signer could not take back.
- Ruled out: a closed path: the expiry has not passed and the owner has no code, so claims are open at the block.
- Ruled out: a gas fault: ECDSA.recover calls the precompile through Solidity's ecrecover, with no fixed gas amount.
- Ruled out: a later deployment replacing this one: the owner's earlier distribution 0x1d3f…1706 is expired with no XCOIN left, and its balance came here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

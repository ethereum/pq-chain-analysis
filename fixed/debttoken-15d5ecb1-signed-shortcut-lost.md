---
id: debttoken-15d5ecb1-signed-shortcut-lost
format: 2
title: Signed borrow delegation stops for borrowers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a borrower that moves its account to real code loses the signed path; delegateBorrow still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15d5ecb1cb18f89c7dc471fd9a0e000cf8e926eb'
  name: DebtToken
  code: verified
  code_url: https://etherscan.io/address/0x15d5ecb1cb18f89c7dc471fd9a0e000cf8e926eb#code
  copies: 12
  family: 81f4dd84386df7f56aa346c44b44d728
  upgradeable: 'no'
  admin: '0xdd5f35f40bfe789eb59ca3f0f65636296dc1166f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell borrowers to call delegateBorrow directly once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x15d5ecb1cb18f89c7dc471fd9a0e000cf8e926eb'
  file: contracts/DebtToken.sol
  line: 153
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: delegateBorrowWithSignedMessage recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x15d5ecb1cb18f89c7dc471fd9a0e000cf8e926eb'
  file: contracts/DebtToken.sol
  line: 154
  has: require(recoveredAddress == _from, "INVALID_SIGNATURE");
  says: the recovered address must equal the _from named in the call
  for:
  - evidence-1
  - justification
  - what
- id: twin
  source: '0x15d5ecb1cb18f89c7dc471fd9a0e000cf8e926eb'
  file: contracts/DebtToken.sol
  lines:
  - 112
  - 114
  has: _delegateBorrowInternal(msg.sender, _to, _amount);
  says: delegateBorrow sets the same borrow allowance by a direct call from the borrower
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-set
  source: '0x15d5ecb1cb18f89c7dc471fd9a0e000cf8e926eb'
  file: contracts/DebtToken.sol
  line: 45
  has: _owner = __owner;
  says: initialize sets the owner (the lending pair)
  for:
  - what
- id: only-pair
  source: '0x15d5ecb1cb18f89c7dc471fd9a0e000cf8e926eb'
  file: contracts/WrapperToken.sol
  line: 35
  has: require(address(_owner) == msg.sender, "ONLY_LENDING_PAIR");
  says: onlyLendingPair admits only the stored owner
  for:
  - what
- id: mint-gated
  source: '0x15d5ecb1cb18f89c7dc471fd9a0e000cf8e926eb'
  file: contracts/DebtToken.sol
  line: 67
  has: function mint(address _debtOwner, address _to, uint256 _amount) external override onlyLendingPair {
  says: minting debt, which spends a delegated borrow allowance, needs the lending pair
  for:
  - what
- id: impl-owner
  call: '0x15d5ecb1cb18f89c7dc471fd9a0e000cf8e926eb'
  fn: owner()(address)
  is: '0xdd5f35f40bfe789eb59ca3f0f65636296dc1166f'
  says: the owner is set at the block
  for:
  - what
- id: pair-code
  code: '0xdd5f35f40bfe789eb59ca3f0f65636296dc1166f'
  is: contract
  says: the owner is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-15d5ecb1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DebtToken set up at its own address (owner a contract): delegateBorrowWithSignedMessage ECDSA-only
    beside delegateBorrow, live. PQ-19 migration notice, INFORMATIONAL (was LOW). Six copies delegate to this code
    (study table); none gets a row here. Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBorrowWithSignedMessage requires ecrecover == borrower, delegateBorrow direct; owner set to a contract; no pause in source"
  claims: "1d4d216d4f276664d80cb019867f939c336b44a68a97586214da0558d34565b8"
related: []
---

## What happens

This debt token tracks what borrowers owe; only its owner, a contract, can mint debt. A borrower lets another address borrow for it by calling delegateBorrow or by an ECDSA-signed message. A borrower whose account takes real code keeps only the direct call; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBorrowWithSignedMessage](https://etherscan.io/address/0x15d5ecb1cb18f89c7dc471fd9a0e000cf8e926eb#code) recovers the signer with ecrecover and requires it to equal the delegating borrower.
- [delegateBorrow](https://etherscan.io/address/0x15d5ecb1cb18f89c7dc471fd9a0e000cf8e926eb#code) sets the same borrow allowance by a direct call from the borrower.

## Reviewer notes

### Mechanism

delegateBorrowWithSignedMessage (DebtToken.sol lines 123-157) builds an EIP-712 digest with a per-borrower nonce, recovers it with ecrecover (line 153) and requires the result to equal _from (line 154), then sets _borrowAllowances[_from][_to]. delegateBorrow (lines 112-114) sets the same allowance for msg.sender. The lending pair (the stored owner, set in initialize, line 45) spends the allowance when it mints debt (lines 67-74, onlyLendingPair). The signed path has no pause, window or cap: its only guards are _to != 0 (line 131), the nonce and the signature, and the owner is set at the block, so it is live.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: permit: DebtToken overrides it to revert (DebtToken.sol line 221), so the only recovery that runs is delegateBorrowWithSignedMessage.
- Ruled out: an ERC-1271 path for borrowers with code: none in the source; delegateBorrow is the direct path that remains.
- Ruled out: not in use here: the owner is set at the block to a contract, so this address was set up at its own address; 6 delegating copies in the scan's table are cards of their own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

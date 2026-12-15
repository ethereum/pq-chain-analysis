---
id: campaignv0-fa2c90a5-rotate-signer-before-migrating
format: 2
title: Voting campaign refuses tickets if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; it can hand ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa2c90a56b00b1907f47ca206e4c2e67baf7ff16'
  name: CampaignV0
  code: verified
  code_url: https://etherscan.io/address/0xfa2c90a56b00b1907f47ca206e4c2e67baf7ff16#code
  copies: 1
  upgradeable: 'no'
  admin: '0xef5cc125ed0dcc9378eb73415152b6f34666c852'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: authorized
  source: '0xfa2c90a56b00b1907f47ca206e4c2e67baf7ff16'
  file: CampaignV0.sol
  line: 1481
  has: require(_isAuthorized(ticket, signature), "The vote is not authorized");
  says: vote requires an authorized ticket signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0xfa2c90a56b00b1907f47ca206e4c2e67baf7ff16'
  file: CampaignV0.sol
  line: 1495
  has: return owner() == ECDSA.recover(hash, signature);
  says: the ticket is authorized only if its ECDSA signature recovers the owner's address
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xfa2c90a56b00b1907f47ca206e4c2e67baf7ff16'
  file: CampaignV0.sol
  lines:
  - 1338
  - 1341
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xfa2c90a56b00b1907f47ca206e4c2e67baf7ff16'
  fn: owner()(address)
  is: '0xef5cc125ed0dcc9378eb73415152b6f34666c852'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xef5cc125ed0dcc9378eb73415152b6f34666c852'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0xef5cc125ed0dcc9378eb73415152b6f34666c852'
  min: 5
  says: the owner's account has sent transactions
  for:
  - evidence-2
- id: enddate
  call: '0xfa2c90a56b00b1907f47ca206e4c2e67baf7ff16'
  fn: endDate()(uint256)
  is: '0'
  says: the campaign's end date is zero at the block
  for:
  - what
- id: endcheck
  source: '0xfa2c90a56b00b1907f47ca206e4c2e67baf7ff16'
  file: CampaignV0.sol
  line: 1473
  has: require(block.timestamp <= _endDate, "vote is ended already");
  says: vote refuses every call after the end date
  for:
  - what
- id: setend
  source: '0xfa2c90a56b00b1907f47ca206e4c2e67baf7ff16'
  file: CampaignV0.sol
  lines:
  - 1445
  - 1448
  has: _endDate = newTimestamp;
  says: the owner can set a new end date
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
- who: r-fa2c90a5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CampaignV0: vote accepts a ticket only on an ECDSA signature recovered to owner(), no ERC-1271
    path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if the owner''s account takes real
    code, and the owner (live, nonce 5) can transferOwnership first. Voting is closed at the block (endDate 0);
    the owner can reopen it with setEndDate. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vote requires owner() == ECDSA.recover (CampaignV0.sol:1481,1495), no ERC-1271 or owner twin; owner is a codeless EOA (nonce 5), endDate 0 with setEndDate able to reopen"
  claims: "28e6fea701a15ec3c51217d2469c63d61681b98963db7b3f970c4fe3d34534f2"
related: []
---

## What happens

This campaign lets a voter cast one vote only with a ticket signed by the owner's ECDSA key. If the owner's account takes real code, every ticket is refused; an EIP-7702 delegation keeps working. Voting is closed at this point: its end date is zero, and the owner can reopen it.

## Evidence

- [vote](https://etherscan.io/address/0xfa2c90a56b00b1907f47ca206e4c2e67baf7ff16#code) accepts a ticket only if its ECDSA signature recovers the owner's address.
- The [owner](https://etherscan.io/address/0xef5cc125ed0dcc9378eb73415152b6f34666c852) is a plain account that can hand ownership over with transferOwnership.

## Reviewer notes

### Mechanism

vote (CampaignV0.sol, lines 1466-1489) checks the start and end dates, that the caller has not voted, the candidate ids and memo length, then requires _isAuthorized(ticket, signature) (line 1481), which compares owner() with ECDSA.recover(ticket, signature) (line 1495). On success it mints one ERC-1155 receipt to the caller and adds to the vote counts. The trusted key is the stored owner, which transferOwnership (lines 1338-1341) can replace. At the block the owner is an account with no code and nonce 5, and endDate() is 0, so line 1473 refuses every vote until the owner calls setEndDate (lines 1445-1448).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _isAuthorized only compares the ECDSA-recovered address (line 1495).
- Ruled out: a closed path for good: the end date is 0 at the block, but the live owner can set a new one with setEndDate (lines 1445-1448).
- Ruled out: a proxy or unused implementation: the tool read no proxy slots and no DELEGATECALL; the address has its own state (owner set, vote counts recorded).
- Ruled out: a break with nobody migrating: recovery goes through OpenZeppelin ECDSA with a plain ecrecover and no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

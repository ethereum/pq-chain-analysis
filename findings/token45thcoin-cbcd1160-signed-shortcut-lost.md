---
id: token45thcoin-cbcd1160-signed-shortcut-lost
format: 2
title: Signed trading start stops if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner's signed call stops verifying at real code; enableTrading by the owner still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbcd1160897b8c2732e638c304ec0eea1a007755'
  name: Token45thCoin
  code: verified
  code_url: https://etherscan.io/address/0xcbcd1160897b8c2732e638c304ec0eea1a007755#code
  copies: 1
  upgradeable: 'no'
  admin: '0xba27f5e2fef28980b347969c4ad56540763401a7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call enableTrading directly from the owner account instead of signing before it moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xcbcd1160897b8c2732e638c304ec0eea1a007755'
  file: contracts/45thCoin.sol
  line: 529
  has: contract Token45thCoin is ERC20, Ownable {
  says: the contract declaration
  for:
  - name
- id: signed-head
  source: '0xcbcd1160897b8c2732e638c304ec0eea1a007755'
  file: contracts/45thCoin.sol
  line: 645
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: the signed function's header
  for:
  - evidence-1
  - what
- id: signed-body
  source: '0xcbcd1160897b8c2732e638c304ec0eea1a007755'
  file: contracts/45thCoin.sol
  lines:
  - 645
  - 677
  has: address sender = ecrecover(digest, v, r, s);
  says: the whole signed function recovers the signature with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: signed-req
  source: '0xcbcd1160897b8c2732e638c304ec0eea1a007755'
  file: contracts/45thCoin.sol
  line: 673
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: signed-set
  source: '0xcbcd1160897b8c2732e638c304ec0eea1a007755'
  file: contracts/45thCoin.sol
  lines:
  - 645
  - 677
  has: tradingActive = true;
  says: the signed function sets tradingActive to true
  for:
  - what
- id: direct-head
  source: '0xcbcd1160897b8c2732e638c304ec0eea1a007755'
  file: contracts/45thCoin.sol
  line: 640
  has: function enableTrading() external onlyOwner {
  says: 'the direct function''s header: owner-only'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-set
  source: '0xcbcd1160897b8c2732e638c304ec0eea1a007755'
  file: contracts/45thCoin.sol
  lines:
  - 640
  - 643
  has: tradingActive = true;
  says: the direct function sets tradingActive to true
  for:
  - action
  - evidence-2
  - what
- id: guard
  source: '0xcbcd1160897b8c2732e638c304ec0eea1a007755'
  file: contracts/45thCoin.sol
  lines:
  - 39
  - 42
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xcbcd1160897b8c2732e638c304ec0eea1a007755'
  fn: owner()(address)
  is: '0xba27f5e2fef28980b347969c4ad56540763401a7'
  says: owner() reads this address at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xba27f5e2fef28980b347969c4ad56540763401a7'
  is: empty
  says: the owner's account has no code at the block
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xba27f5e2fef28980b347969c4ad56540763401a7'
  min: 1
  says: the owner's account has sent transactions
  for:
  - notes
- id: trading
  call: '0xcbcd1160897b8c2732e638c304ec0eea1a007755'
  fn: tradingActive()(bool)
  is: 'false'
  says: tradingActive reads false at the block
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
- who: r-0xcbcd1160, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The owner''s signed call stops verifying at real code; enableTrading by
    the owner still works.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a source or node check: ecrecover result must equal owner() (lines 645-677), onlyOwner enableTrading sets the same flag (640-643), owner is an EOA with nonce 16, tradingActive false. Signed path is live (tradingActive is only ever set true, no nonce/deadline guard closes it) and the direct owner call remains, as PQ-19 says."
  claims: "e8fffa0b7b23d14954e10ecd00382c5c183517273256c55f502b350483dd02a1"
related: []
---

## What happens

enableTradingWithPermit recovers a signature with ecrecover and requires the result to equal owner(). An owner account that takes real code no longer verifies there; enableTrading still works from the owner. tradingActive reads false.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0xcbcd1160897b8c2732e638c304ec0eea1a007755#code) recovers with ecrecover and compares to owner().
- [enableTrading](https://etherscan.io/address/0xcbcd1160897b8c2732e638c304ec0eea1a007755#code) sets the same flag for the owner by direct call.

## Reviewer notes

### Mechanism

signed-body, signed-req: the signature is recovered and compared with owner(). direct-head, guard: enableTrading is owner-only through onlyOwner. owner, owner-code, owner-nonce, trading: the owner reads an account without code that has sent transactions; tradingActive reads false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signed path with no direct call beside it: direct-head, direct-set and guard show the owner-only function that sets the same flag.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

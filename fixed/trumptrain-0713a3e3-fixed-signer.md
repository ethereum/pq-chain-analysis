---
id: trumptrain-0713a3e3-fixed-signer
format: 2
title: Trade opening needs the owner's signature, void if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signer is the owner, which has no setter; real code at the owner's account makes the recovery
  fail.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0713a3e3b2409868c425c4d2265676c553b32fa1'
  name: TrumpTrain
  code: verified
  code_url: https://etherscan.io/address/0x0713a3e3b2409868c425c4d2265676c553b32fa1#code
  copies: 2
  family: a3d69876a0a5a9baeedf6b4577c8a0ac
  admin: '0x5c0a291328a21291aa88c0f24c6a6f22cc7e1db8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x0713a3e3b2409868c425c4d2265676c553b32fa1'
  file: TrumpTrain.sol
  line: 118
  has: contract TrumpTrain is
  says: the contract declaration
  for:
  - name
- id: fn
  source: '0x0713a3e3b2409868c425c4d2265676c553b32fa1'
  file: TrumpTrain.sol
  line: 313
  has: function openTradingWithPermit(
  says: the signed function
  for:
  - what
- id: rec
  source: '0x0713a3e3b2409868c425c4d2265676c553b32fa1'
  file: TrumpTrain.sol
  lines:
  - 341
  - 342
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: own
  call: '0x0713a3e3b2409868c425c4d2265676c553b32fa1'
  fn: owner()(address)
  says: the owner at the block
  is: '0x5C0a291328a21291aA88C0f24C6a6F22cc7E1db8'
  for:
  - justification
  - what
- id: code
  code: '0x5c0a291328a21291aa88c0f24c6a6f22cc7e1db8'
  says: the owner has no code
  is: empty
  for:
  - what
- id: nonce
  nonce: '0x5c0a291328a21291aa88c0f24c6a6f22cc7e1db8'
  says: the owner has sent 15 transactions
  is: '15'
  for:
  - what
- id: bad
  call: '0x0713a3e3b2409868c425c4d2265676c553b32fa1'
  fn: openTradingWithPermit(uint8,bytes32,bytes32)
  args:
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: Invalid signature
  says: a bad signature is refused with that message
  for:
  - what
- id: noxfer
  selector: '0x0713a3e3b2409868c425c4d2265676c553b32fa1'
  absent: true
  says: no transferOwnership(address) selector in the runtime code
  fn: transferOwnership(address)
  for:
  - justification
  - what
- id: gate
  source: '0x0713a3e3b2409868c425c4d2265676c553b32fa1'
  file: TrumpTrain.sol
  line: 314
  has: require(!tradingOpen,"trading is already open");
  says: the function first requires that trading is not open
  for:
  - what
- id: set
  source: '0x0713a3e3b2409868c425c4d2265676c553b32fa1'
  file: TrumpTrain.sol
  line: 345
  has: tradingOpen=true;
  says: a successful call sets trading open
  for:
  - what
- id: ren
  source: '0x0713a3e3b2409868c425c4d2265676c553b32fa1'
  file: TrumpTrain.sol
  line: 87
  has: function renounceOwnership() public virtual onlyOwner {
  says: the owner can renounce ownership
  for:
  - justification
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
- who: r-0x0713a3e3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is the owner, which has no setter; real code at the owner''s
    account makes the recovery fail.; the refuter was agree, with no objections. The wording the refuter or reviewer
    remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was
    run.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every sentence is backed: the only Invalid signature revert (line 342) follows the not-open gate (line 314), so the bad-signature call shows the path live; owner/code/nonce/selector/renounce checks pass"
  claims: "97a29e5d50b7019db23b832370b716840eea77989bdc0a6ed69b89898073fed5"
related: []
---

## What happens

openTradingWithPermit recovers a signer with ecrecover and requires it to equal owner(). It first requires trading not open; a bad signature reverts Invalid signature, so that passes. The owner has no code and 15 sent transactions; it can renounce, and no transferOwnership selector is in the code.

## Evidence

- [openTradingWithPermit](https://etherscan.io/address/0x0713a3e3b2409868c425c4d2265676c553b32fa1#code) compares the recovered address with owner().

## Reviewer notes

### Mechanism

fn and rec: the recovered address is compared with owner(). gate, set, bad: the not-open check runs before the recovery and a bad signature reaches it. own, code, nonce: the owner's account at the block. ren: the owner can renounce. noxfer: the selector is absent.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: bad and gate: the revert message comes from the recovery check, which runs after the not-open check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

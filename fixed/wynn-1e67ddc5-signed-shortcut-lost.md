---
id: wynn-1e67ddc5-signed-shortcut-lost
format: 2
title: WYNN owner loses its signed trading switch if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner loses the signed path and keeps the direct enableTrading call; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e67ddc5db039ce81424bab34326df2dffb62156'
  name: WYNN
  code: verified
  code_url: https://etherscan.io/address/0x1e67ddc5db039ce81424bab34326df2dffb62156#code
  copies: 2
  family: d744482941964df41a399f03aed9e998
  upgradeable: 'no'
  admin: '0x89fd109a79e7df5c83113c6de1cba1935781667b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Enable trading before moving the owner's account to real code, or make sure its new code can call enableTrading.
evidence_level: source
checks:
- id: ecrecover
  source: '0x1e67ddc5db039ce81424bab34326df2dffb62156'
  file: WYNN.sol
  line: 673
  has: address sender = ecrecover(digest, v, r, s);
  says: the signer of the message is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0x1e67ddc5db039ce81424bab34326df2dffb62156'
  file: WYNN.sol
  line: 674
  has: require(sender == owner(), "Invalid signature");
  says: the recovered signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: enable
  source: '0x1e67ddc5db039ce81424bab34326df2dffb62156'
  file: WYNN.sol
  lines:
  - 641
  - 644
  has: function enableTrading() external onlyOwner {
  says: the owner switches trading on by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit
  source: '0x1e67ddc5db039ce81424bab34326df2dffb62156'
  file: WYNN.sol
  line: 646
  has: function enableTradingWithPermit(
  says: trading can also be switched on with a signed message
  for:
  - what
- id: trading
  call: '0x1e67ddc5db039ce81424bab34326df2dffb62156'
  fn: tradingActive()(bool)
  is: 'false'
  says: trading is not enabled at the block
  for:
  - what
- id: owner
  call: '0x1e67ddc5db039ce81424bab34326df2dffb62156'
  fn: owner()(address)
  is: '0x89fd109A79e7dF5C83113C6DE1CbA1935781667B'
  says: the owner is this address
  for:
  - what
- id: eoa
  code: '0x89fd109a79e7df5c83113c6de1cba1935781667b'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1e67ddc5, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: activity: the study''s row lists 1 tx in 90 days (last 2026-09-20) while the dossier use shows 0
    calls; could not settle without a log scan, it changes nothing in the rating (the card was edited after this
    answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: WYNN owner loses its signed trading switch if its account takes real code. WYNN is a token whose
    trading is still switched off; its owner, a plain account, can switch it on with a direct call or with a signed
    message. The signed path stops working if the owner''s account takes real code; an EIP-7702 delegation keeps
    working. Enable trading before moving the owner''s account to real code, or make sure its new code can call
    enableTrading. INFORMATIONAL PQ-19 (confirmed), moved from the old entry. Refuter agree. Reader (overnight rule):
    whose set to null (no check shows whose money it is).'
related: []
---

## What happens

WYNN is a token whose trading is still switched off; its owner, a plain account, can switch it on with a direct call or with a signed message. The signed path stops working if the owner's account takes real code; an EIP-7702 delegation keeps working.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x1e67ddc5db039ce81424bab34326df2dffb62156#code) recovers the signer with ECDSA and requires it to be the owner.
- [enableTrading](https://etherscan.io/address/0x1e67ddc5db039ce81424bab34326df2dffb62156#code) lets the owner switch trading on with a direct call.

## Reviewer notes

### Mechanism

enableTradingWithPermit (WYNN.sol lines 646-678) builds a fixed EIP-712 digest, recovers its signer with ecrecover and requires it to equal owner(), then sets tradingActive and swapEnabled. enableTrading (lines 641-644) does the same for the owner by a direct call. The owner is an account without code at the block, and trading is not enabled.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with real code: the function has none (lines 646-678).
- Ruled out: a fixed gas amount for the recovery: ecrecover is called directly, with all gas.
- Ruled out: the owner can only act by signature: enableTrading (lines 641-644) is open to the owner by a direct call.
- Ruled out: a second address runs the same code (the study's family count); it is not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.

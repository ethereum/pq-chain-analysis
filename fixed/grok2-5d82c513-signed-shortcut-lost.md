---
id: grok2-5d82c513-signed-shortcut-lost
format: 2
title: A signed owner call stops for an owner whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signed call needs an owner who signs with ECDSA; the owner's direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d82c513da56b941b46dc5a868044e30ae0005bc'
  name: Grok2
  code: verified
  code_url: https://etherscan.io/address/0x5d82c513da56b941b46dc5a868044e30ae0005bc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x500d9f0d6dffaa576fcd7ee039e8ac243e21131c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x5d82c513da56b941b46dc5a868044e30ae0005bc'
  file: Grok2.sol
  line: 539
  has: contract Grok2 is ERC20, Ownable {
  says: the contract is named Grok2
  for:
  - name
- id: flag-decl
  source: '0x5d82c513da56b941b46dc5a868044e30ae0005bc'
  file: Grok2.sol
  line: 556
  has: bool public tradingActive
  says: tradingActive is a public flag
  for:
  - what
- id: flag-read
  call: '0x5d82c513da56b941b46dc5a868044e30ae0005bc'
  fn: tradingActive()(bool)
  is: 'false'
  says: tradingActive reads false at the block
  for:
  - what
- id: fn-head
  source: '0x5d82c513da56b941b46dc5a868044e30ae0005bc'
  file: Grok2.sol
  line: 646
  has: function enableTradingWithPermit(
  says: the function is declared here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x5d82c513da56b941b46dc5a868044e30ae0005bc'
  file: Grok2.sol
  line: 673
  has: address sender = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5d82c513da56b941b46dc5a868044e30ae0005bc'
  file: Grok2.sol
  line: 674
  has: require(sender == owner()
  says: the recovered address must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: direct-fn
  source: '0x5d82c513da56b941b46dc5a868044e30ae0005bc'
  file: Grok2.sol
  line: 641
  has: function enableTrading() external onlyOwner {
  says: enableTrading carries the onlyOwner modifier
  for:
  - justification
  - what
- id: direct-guard
  source: '0x5d82c513da56b941b46dc5a868044e30ae0005bc'
  file: Grok2.sol
  line: 36
  has: require(owner() == _msgSender()
  says: onlyOwner requires the caller to equal owner()
  for:
  - justification
  - what
- id: owner-read
  call: '0x5d82c513da56b941b46dc5a868044e30ae0005bc'
  fn: owner()(address)
  is: '0x500d9f0d6dffaa576fcd7ee039e8ac243e21131c'
  says: owner() reads this address at the block
  for:
  - what
- id: owner-code
  code: '0x500d9f0d6dffaa576fcd7ee039e8ac243e21131c'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x500d9f0d6dffaa576fcd7ee039e8ac243e21131c'
  is: 7
  says: the owner's account has sent 7 transactions at the block
  for:
  - what
- id: direct-set
  source: '0x5d82c513da56b941b46dc5a868044e30ae0005bc'
  file: Grok2.sol
  line: 642
  has: tradingActive = true;
  says: enableTrading sets tradingActive to true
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
- who: r-0x5d82c513, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signed call needs an owner who signs with ECDSA; the owner''s direct call
    stays open.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source checks read the signed function (ecrecover == owner()), the onlyOwner direct enableTrading setting the same flag; tradingActive false, owner() an EOA (no code, nonce 7) are node reads. State decided is stated (flag false, live owner key, signed path unguarded by the flag in source). Fits PQ-19; direct call stays open."
  claims: "cde42eaa83526ff3dfa178b1e133bee842e02422106846b68bb72ab8bdde3347"
related: []
---

## What happens

tradingActive reads false. enableTradingWithPermit recovers an address with ecrecover and requires it to equal owner(). owner() reads an address with no code that has sent 7 transactions. enableTrading also switches trading on and requires the caller to be owner().

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x5d82c513da56b941b46dc5a868044e30ae0005bc#code) compares the recovered address with owner().

## Reviewer notes

### Mechanism

fn-head, recover and compare read the signed function's header and its recovery and comparison lines; direct-fn and direct-guard read the owner-guarded function that sets the same flag.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: flag-read shows tradingActive false at the block; owner-code and owner-nonce show the owner's account has no code and 7 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

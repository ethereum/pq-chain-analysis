---
id: orangegun-811d3002-signed-shortcut-lost
format: 2
title: ORANGEGUN's signed trading switch fails once its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed switch stops for an owner with real code; direct owner calls do the same act, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x811d3002a624e9c48cfc9492b52bf4b4ff1badf4'
  name: ORANGEGUN
  code: verified
  code_url: https://etherscan.io/address/0x811d3002a624e9c48cfc9492b52bf4b4ff1badf4#code
  copies: 2
  family: 285e950fef53d5f55dae6c1cdcf7b252
  upgradeable: 'no'
  admin: '0xa33332bc8313184504cbd90f838dc5bc8068e587'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the direct enableTrading or updateSwapEnabled call, not the signed permit, once the owner's account
  takes real code.
evidence_level: source
checks:
- id: permit
  source: '0x811d3002a624e9c48cfc9492b52bf4b4ff1badf4'
  file: ORANGEGUN.sol
  line: 690
  has: address sender = ecrecover(digest, v, r, s);
  says: the permit recovers its signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0x811d3002a624e9c48cfc9492b52bf4b4ff1badf4'
  file: ORANGEGUN.sol
  line: 691
  has: require(sender == owner(), "Invalid signature");
  says: the recovered signer must equal the current owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x811d3002a624e9c48cfc9492b52bf4b4ff1badf4'
  file: ORANGEGUN.sol
  lines:
  - 658
  - 661
  has: function enableTrading() external onlyOwner {
  says: enableTrading sets tradingActive and swapEnabled by a direct owner call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapset
  source: '0x811d3002a624e9c48cfc9492b52bf4b4ff1badf4'
  file: ORANGEGUN.sol
  lines:
  - 751
  - 753
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner can switch swaps off and on directly
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x811d3002a624e9c48cfc9492b52bf4b4ff1badf4'
  fn: owner()(address)
  is: '0xa33332BC8313184504cBD90f838dC5bC8068E587'
  says: the owner at the block
  for:
  - action
- id: ownercode
  code: '0xa33332bc8313184504cbd90f838dc5bc8068e587'
  is: empty
  says: the owner is an account without code at the block
  for:
  - what
- id: trading
  call: '0x811d3002a624e9c48cfc9492b52bf4b4ff1badf4'
  fn: tradingActive()(bool)
  is: true
  says: trading is already active at the block
  for:
  - what
- id: swap
  call: '0x811d3002a624e9c48cfc9492b52bf4b4ff1badf4'
  fn: swapEnabled()(bool)
  is: true
  says: swaps are enabled at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-811d3002, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to the signed-shortcut pattern: the owner-signed trading permit has direct owner-only equivalents
    (enableTrading, updateSwapEnabled); refuter agreed.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; the owner-only permit has direct owner-only equivalents, so a signed-shortcut notice at INFORMATIONAL fits the rules."
  claims: "95f866a554cf0bfd529dac9ef10bda2e8b1cd5f15a1cdd9b8b56e1c7bb99cec9"
related: []
---

## What happens

ORANGEGUN lets its owner switch trading and swaps on with an ECDSA signature or by calling enableTrading. Trading is already on; the signed call can still turn swaps back on. If the owner's account takes real code, the signed path stops; direct calls and an EIP-7702 delegation keep working.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x811d3002a624e9c48cfc9492b52bf4b4ff1badf4#code) recovers the signer with ecrecover and requires it to equal owner().
- [enableTrading](https://etherscan.io/address/0x811d3002a624e9c48cfc9492b52bf4b4ff1badf4#code) sets the same two flags with a direct call restricted to the owner.

## Reviewer notes

### Mechanism

enableTradingWithPermit(v, r, s) (ORANGEGUN.sol lines 663-696) builds a fixed EIP-712 digest, recovers the signer with ecrecover (line 690), requires it to equal owner() (line 691), then sets tradingActive and swapEnabled to true. owner() is the Ownable owner, which transferOwnership or renounceOwnership can change. enableTrading() (lines 658-661) is onlyOwner and sets the same two flags. At the block tradingActive and swapEnabled are both true; no function sets tradingActive to false, and updateSwapEnabled (lines 751-753, onlyOwner) can switch swaps off and on. So the signed path can today only turn swapEnabled back on, which the owner can also do directly. Under EIP-8151 an owner account with real code recovers nothing, so the permit fails; the direct calls remain.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: The row's old root issue (a stored key to rotate): the recovered address is the owner, and the same act stays open by a direct owner call, so this is a signed shortcut, not a key that must be rotated.
- Ruled out: An ERC-1271 path for an owner with real code: the permit has none (lines 663-696).
- Ruled out: A fixed gas amount: ecrecover is a plain Solidity call (line 690); it is the only ecrecover in the source.
- Ruled out: A closed path: trading is already active and cannot be switched off, but updateSwapEnabled lets the owner switch swaps off, after which the signed call could switch them on again; so the path is not closed for good.
- Ruled out: Holdings: the tool read no ETH or priced tokens; the card makes no claim about what the address holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

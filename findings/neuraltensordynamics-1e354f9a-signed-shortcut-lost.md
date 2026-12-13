---
id: neuraltensordynamics-1e354f9a-signed-shortcut-lost
format: 2
title: NTD token owner loses signed trading switch if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only an owner that moves its account to real code loses the signed switch; it can still call activateTrading
  itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  name: NeuralTensorDynamics
  code: verified
  code_url: https://etherscan.io/address/0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0a75a3c929abf71525e32f5ef6eeef4bf736c2d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Use activateTrading or updateSwapEnabled directly instead of a signed message once the owner's account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  file: NeuralTensorDynamics.sol
  lines:
  - 526
  - 530
  has: require(sender == owner(), "Invalid signature");
  says: the signed path recovers the signer with ecrecover, requires the owner, and sets the trading and swap flags
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  file: NeuralTensorDynamics.sol
  lines:
  - 502
  - 505
  has: function activateTrading() external onlyOwner {
  says: the owner sets the same two flags by a direct call without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-only
  source: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  file: NeuralTensorDynamics.sol
  lines:
  - 26
  - 28
  has: require(owner() == _msgSender(), "Invalid owner");
  says: onlyOwner admits the owner's own call
  for:
  - justification
- id: swap-setter
  source: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  file: NeuralTensorDynamics.sol
  lines:
  - 549
  - 552
  has: bSwapEnabled = enabled;
  says: the owner sets the swap flag directly
  for:
  - action
- id: owner
  call: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  fn: owner()(address)
  is: '0xD0a75A3C929aBf71525e32F5eF6eEeF4bf736c2d'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-eoa
  code: '0xd0a75a3c929abf71525e32f5ef6eeef4bf736c2d'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-live
  nonce: '0xd0a75a3c929abf71525e32f5ef6eeef4bf736c2d'
  min: 338
  says: the owner has sent transactions
  for:
  - notes
- id: trading
  call: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  fn: bTradingActive()(bool)
  is: 'true'
  says: trading is on at the block
  for:
  - what
- id: swap
  call: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  fn: bSwapEnabled()(bool)
  is: 'true'
  says: the tax swap is on at the block
  for:
  - what
- id: relayed
  tx: '0xa4facfe84d4486acb6ad8c3ca4cc12c35d4f8494e5879baaa02daebaec41b5e9'
  to: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  ok: true
  says: a call to this token succeeded in block 19,521,883, sent by 0x213d8473ba0c65338d4a4ae2a9d5c879689b8c90
  for:
  - evidence-2
- id: selector
  selector: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  fn: activateTradingWithPermit(uint8,bytes32,bytes32)
  says: the token has activateTradingWithPermit, selector 0xd4394cf8, the selector of that call
  for:
  - evidence-2
- id: before
  call: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  fn: bTradingActive()(bool)
  is: 'false'
  at: 19521882
  says: trading was off the block before that call
  for:
  - evidence-2
- id: after
  call: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  fn: bTradingActive()(bool)
  is: 'true'
  at: 19521883
  says: trading was on after the block of that call
  for:
  - evidence-2
- id: owner-then
  call: '0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218'
  fn: owner()(address)
  is: '0xD0a75A3C929aBf71525e32F5eF6eEeF4bf736c2d'
  at: 19521883
  says: the owner then was the same account as at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e354f9a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19: the owner can still call activateTrading and updateSwapEnabled directly, so only
    the signed shortcut is lost if it moves to real code. Refuter agrees.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the signed path recovers with ecrecover and requires the owner (lines 526-530), the owner can set both flags directly (502-505, 549-552), the owner is a live account without code, and the relayed call flipped trading from off to on with the permit selector from a non-owner sender."
  claims: "947e88f2047df5c8d953d18819abfda2f986457387b413d3b73fd8a31f75ff86"
related: []
---

## What happens

This token turns trading and its tax swap on when anyone submits a message the owner signed with ECDSA, or when the owner calls activateTrading. If the owner's account takes real code, the signed message stops counting; an EIP-7702 delegation keeps working. Trading is already on at this date.

## Evidence

- [activateTradingWithPermit](https://etherscan.io/address/0x1e354f9ab5bcc9fb981f31b794c5fe13f7a89218#code) recovers the signer with ECDSA and requires the owner; activateTrading sets the same flags for the owner.
- [A relayed call](https://etherscan.io/tx/0xa4facfe84d4486acb6ad8c3ca4cc12c35d4f8494e5879baaa02daebaec41b5e9) from another account used the owner's signature to turn trading on.

## Reviewer notes

### Mechanism

activateTradingWithPermit (NeuralTensorDynamics.sol, lines 507-531) builds a fixed EIP-712 digest ('Enable Trading', nonce 0), calls the ecrecover precompile through Solidity with all gas (line 526) and requires the result to equal owner() (line 527), then sets bTradingActive and bSwapEnabled to true. activateTrading (lines 502-505) sets the same two flags for the owner with no signature, and updateSwapEnabled (lines 549-552) lets the owner set bSwapEnabled either way. owner() is 0xd0a75a3c929abf71525e32f5ef6eeef4bf736c2d at the block, an account with no code and 338 transactions; transferOwnership (line 35) lets it hand the role on. At the block bTradingActive and bSwapEnabled are both true, and no function sets bTradingActive back to false, so the signed path today only re-sets flags that are already on. Under EIP-8151 the recovery returns nothing if the owner's account has real code, so the signed call reverts; the owner keeps the act by calling activateTrading or updateSwapEnabled.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: activateTradingWithPermit has none (lines 507-531) and no isValidSignature appears in the source.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas (line 526).
- Ruled out: a stored key to rotate (the old row): the recovered address is the owner, and the owner can do the same act by a direct call, so this is a lost signed shortcut, not a lost key.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, nothing is locked, and nothing else in the source recovers a signature.
- Ruled out: the contract holds 73.7 NTD of its own tax tokens (balanceOf at the block) and no priced assets; the signed path moves no tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

---
id: aifire-ca405d5f-signed-shortcut-lost
format: 2
title: AI Fire owner loses its signed trading switch if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops if the owner moves to real code; direct owner calls still do the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca405d5f348e7f760d392256c84c4058d7de966d'
  name: AIFIRE
  code: verified
  code_url: https://etherscan.io/address/0xca405d5f348e7f760d392256c84c4058d7de966d#code
  copies: 4
  family: 24a386ef6c3d41ab3687fd79fc1fdb45
  upgradeable: 'no'
  admin: '0x97b27c7dad82fae9c8c93c1620e27c0d92841b3f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use activateTrading or updateSwapEnabled directly instead of a signed permit once the owner account takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xca405d5f348e7f760d392256c84c4058d7de966d'
  file: AIFIRE.sol
  lines:
  - 639
  - 640
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitset
  source: '0xca405d5f348e7f760d392256c84c4058d7de966d'
  file: AIFIRE.sol
  lines:
  - 642
  - 643
  has: bSwapEnabled = true;
  says: the signed path sets the trading and swap flags to true
  for:
  - evidence-1
  - what
- id: direct
  source: '0xca405d5f348e7f760d392256c84c4058d7de966d'
  file: AIFIRE.sol
  lines:
  - 611
  - 614
  has: function activateTrading() external onlyOwner {
  says: the owner can set both flags by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapsetter
  source: '0xca405d5f348e7f760d392256c84c4058d7de966d'
  file: AIFIRE.sol
  lines:
  - 665
  - 667
  has: bSwapEnabled = enabled;
  says: the owner can turn swaps on or off by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: active
  call: '0xca405d5f348e7f760d392256c84c4058d7de966d'
  fn: bTradingActive()(bool)
  is: 'true'
  says: trading is active at the block
  for:
  - what
- id: swapon
  call: '0xca405d5f348e7f760d392256c84c4058d7de966d'
  fn: bSwapEnabled()(bool)
  is: 'true'
  says: swaps are enabled at the block
  for:
  - what
- id: owner
  call: '0xca405d5f348e7f760d392256c84c4058d7de966d'
  fn: owner()(address)
  is: '0x97b27c7dad82fae9c8c93c1620e27c0d92841b3f'
  says: the owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x97b27c7dad82fae9c8c93c1620e27c0d92841b3f'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: ownernonce
  nonce: '0x97b27c7dad82fae9c8c93c1620e27c0d92841b3f'
  is: 12
  says: the owner account has sent 12 transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ca405d5f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19. The author first proposed removal because trading cannot be switched off; the signed
    path also sets bSwapEnabled, which the owner can turn off, so the path is dormant, not closed. Reworked card
    refuted and agreed.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: activateTradingWithPermit recovers the signer, requires owner() (639-640) and sets both flags (642-643); activateTrading and updateSwapEnabled let the owner set them directly (611-614, 665-667); both flags read true and the owner is a live account without code."
  claims: "b24c7ef65a2c4b74a63c370477de4f903bf9a6a18ca2a1bc3a31d99aab949c4a"
related: []
---

## What happens

AI Fire turns trading and swaps on for any caller with the owner's signature. Both are on now. The owner can turn swaps off directly, and the signed path would turn them back on. If the owner's account takes real code, the signature fails; a 7702 delegation and direct owner calls still work.

## Evidence

- [activateTradingWithPermit](https://etherscan.io/address/0xca405d5f348e7f760d392256c84c4058d7de966d#code) recovers the signer, requires the owner, then sets the trading and swap flags.
- [activateTrading and updateSwapEnabled](https://etherscan.io/address/0xca405d5f348e7f760d392256c84c4058d7de966d#code) let the owner set the same flags by a direct call.

## Reviewer notes

### Mechanism

activateTradingWithPermit (lines 616-644) builds a fixed EIP-712 digest (nonce 0), recovers it with ecrecover and requires the result to equal owner() (lines 639-640), then sets bTradingActive and bSwapEnabled to true (lines 642-643). activateTrading (lines 611-614) does the same for a direct onlyOwner call. updateSwapEnabled (lines 665-667) lets the owner set bSwapEnabled either way, so the signed path can reopen swaps after the owner turns them off: dormant, not closed. At the block both flags read true and the owner is an account without code (nonce 12).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a closed path: bTradingActive cannot be set back to false (assigned only at lines 540, 612, 642), but bSwapEnabled can be by updateSwapEnabled, and the signed path sets it to true again.
- Ruled out: an ERC-1271 path for an owner with code: the function has none (lines 639-640).
- Ruled out: a rated issue: no fixed gas amount for the recovery and no replay in the dossier; the recovery uses the plain ecrecover builtin.
- Ruled out: copies: three other addresses run this code with their own state; the dossier names none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

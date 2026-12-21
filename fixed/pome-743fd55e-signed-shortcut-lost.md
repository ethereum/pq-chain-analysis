---
id: pome-743fd55e-signed-shortcut-lost
format: 2
title: Pome's signed trading switch stops if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: the owner can still switch trading and swaps on by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x743fd55e2f5c99492ef597a3a961c2ba61e061a7'
  name: Pome
  code: verified
  code_url: https://etherscan.io/address/0x743fd55e2f5c99492ef597a3a961c2ba61e061a7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x26505c844c10706088e989bda05f6a83c97ba4e3'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use enableTrading or updateSwapEnabled from the owner account once it has real code; the signed switch no
  longer works then.
evidence_level: source
checks:
- id: permit
  source: '0x743fd55e2f5c99492ef597a3a961c2ba61e061a7'
  file: Pome.sol
  lines:
  - 677
  - 681
  has: require(sender == owner(), "Invalid signature");
  says: enableTradingWithPermit recovers the signer with ecrecover, requires the owner, then sets tradingActive
    and swapEnabled
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x743fd55e2f5c99492ef597a3a961c2ba61e061a7'
  file: Pome.sol
  lines:
  - 645
  - 648
  has: function enableTrading() external onlyOwner {
  says: enableTrading sets tradingActive and swapEnabled for a direct call by the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapset
  source: '0x743fd55e2f5c99492ef597a3a961c2ba61e061a7'
  file: Pome.sol
  lines:
  - 738
  - 740
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner can set swapEnabled directly
  for:
  - action
  - justification
- id: owner
  call: '0x743fd55e2f5c99492ef597a3a961c2ba61e061a7'
  fn: owner()(address)
  is: '0x26505c844c10706088e989bda05f6a83c97ba4e3'
  says: the owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x26505c844c10706088e989bda05f6a83c97ba4e3'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0x26505c844c10706088e989bda05f6a83c97ba4e3'
  is: 10
  says: the owner account has sent 10 transactions
  for:
  - notes
- id: trading
  call: '0x743fd55e2f5c99492ef597a3a961c2ba61e061a7'
  fn: tradingActive()(bool)
  is: true
  says: trading is on at the block
  for:
  - what
- id: swapon
  call: '0x743fd55e2f5c99492ef597a3a961c2ba61e061a7'
  fn: swapEnabled()(bool)
  is: true
  says: fee swaps are on at the block
  for:
  - notes
- id: fees
  source: '0x743fd55e2f5c99492ef597a3a961c2ba61e061a7'
  file: Pome.sol
  line: 889
  has: super._transfer(from, address(this), fees);
  says: trading fees are taken into the contract's own balance
  for:
  - whose
- id: payout
  source: '0x743fd55e2f5c99492ef597a3a961c2ba61e061a7'
  file: Pome.sol
  lines:
  - 948
  - 949
  has: 'address(mktAddress).call{ value: address(this).balance }'
  says: swapBack pays the swapped fees to the dev and marketing addresses
  for:
  - whose
- id: ownbal
  call: '0x743fd55e2f5c99492ef597a3a961c2ba61e061a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x743fd55e2f5c99492ef597a3a961c2ba61e061a7'
  is: '710935598381829277111721'
  says: the contract holds its own tokens from fees
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-743fd55e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Pome: enableTradingWithPermit recovers the owner''s ECDSA signature, while the owner can set the
    same flags directly with enableTrading or updateSwapEnabled, so this is a lost signed shortcut: moved from rotate-signer-before-migrating
    to signed-shortcut-lost, PQ-19 INFORMATIONAL. whose operator: fees go to the team''s addresses. No correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the signed path recovers with ECDSA and compares with the stated stored signer or owner, no ERC-1271 path exists, the stated party can rotate or act directly as checked at the block, and no other card covers this address."
  claims: "2863795922177a6091e7ff5aee4f93f828aef63494500703c4e4f79ca272c34a"
related: []
---

## What happens

Pome turns trading and fee swaps on when the owner's ECDSA signature is sent to enableTradingWithPermit. Trading is already on. If the owner's account takes real code, that signature stops counting; the owner can still call enableTrading directly.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x743fd55e2f5c99492ef597a3a961c2ba61e061a7#code) recovers the signer with ecrecover and requires it to be the owner.
- [enableTrading](https://etherscan.io/address/0x743fd55e2f5c99492ef597a3a961c2ba61e061a7#code) does the same for a direct call from the owner, with no signature.

## Reviewer notes

### Mechanism

enableTradingWithPermit (lines 650-683) builds a fixed EIP-712 digest (content 'Enable Trading', nonce 0), recovers it with ecrecover and requires the result to equal owner(); it then sets tradingActive and swapEnabled to true. enableTrading (lines 645-648) sets the same two flags for a direct onlyOwner call, and updateSwapEnabled (lines 738-740) lets the owner set swapEnabled either way. At the block tradingActive and swapEnabled are true, and the owner 0x26505c84... is an account without code that has sent 10 transactions. Under EIP-8151 an owner whose account takes real code can no longer use the signed path; the direct owner functions stay. The contract holds its own POME from fees (line 889), which swapBack sells and pays to the dev and marketing addresses (lines 948-949).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rotated signer key (the old root issue): the recovered address is compared with owner(), and the same acts are open to the owner by direct calls, so it is a lost shortcut, not a key to rotate (lines 645-648, 678, 738-740).
- Ruled out: an ERC-1271 path for an owner with code: enableTradingWithPermit has none (lines 677-678).
- Ruled out: a break with nobody migrating: the recovery is a plain ecrecover with all gas forwarded, and no replays are listed for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

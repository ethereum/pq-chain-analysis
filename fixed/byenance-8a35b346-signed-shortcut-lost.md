---
id: byenance-8a35b346-signed-shortcut-lost
format: 2
title: Owner's signed trading switch stops once its account has real code
status: confirmed
severity: INFORMATIONAL
justification: Only a relayed shortcut is lost; the owner can still turn trading and swaps on by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a35b34601cb0ede3c8e23e34017b234bbf922f1'
  name: ByeNance
  code: verified
  code_url: https://etherscan.io/address/0x8a35b34601cb0ede3c8e23e34017b234bbf922f1#code
  copies: 4
  family: 5c178c6c392ff27b7a2fba3752f923cf
  admin: '0xe1c610f413546f2a08dec6f79199c6d1035389e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use enableTrading or updateSwapEnabled from the owner account instead of the signed switch once it has real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8a35b34601cb0ede3c8e23e34017b234bbf922f1'
  file: ByeNance.sol
  lines:
  - 670
  - 674
  has: require(sender == owner(), "Invalid signature");
  says: the signed switch recovers the signer with ecrecover, requires the owner, then turns trading and swaps on
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x8a35b34601cb0ede3c8e23e34017b234bbf922f1'
  file: ByeNance.sol
  lines:
  - 638
  - 641
  has: function enableTrading() external onlyOwner {
  says: the owner can turn trading and swaps on by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: swapset
  source: '0x8a35b34601cb0ede3c8e23e34017b234bbf922f1'
  file: ByeNance.sol
  lines:
  - 725
  - 727
  has: swapEnabled = enabled;
  says: the owner can set swapEnabled directly
  for:
  - action
  - justification
- id: trading
  call: '0x8a35b34601cb0ede3c8e23e34017b234bbf922f1'
  fn: tradingActive()(bool)
  is: true
  says: trading is on at the block
  for:
  - evidence-2
  - what
- id: swap
  call: '0x8a35b34601cb0ede3c8e23e34017b234bbf922f1'
  fn: swapEnabled()(bool)
  is: true
  says: swaps are on at the block
  for:
  - what
- id: owner
  call: '0x8a35b34601cb0ede3c8e23e34017b234bbf922f1'
  fn: owner()(address)
  is: '0xe1c610f413546f2a08dec6f79199c6d1035389e1'
  says: the owner whose signature the switch accepts
  for:
  - action
- id: owner-eoa
  code: '0xe1c610f413546f2a08dec6f79199c6d1035389e1'
  is: empty
  says: the owner account has no code at the block, so its signature still recovers today
  for:
  - action
  - what
- id: tx
  tx: '0x12d8769e5c6e85e24aff52534bb27abc813c308db95461b60ac42ee9f8ddbaf2'
  to: '0x8a35b34601cb0ede3c8e23e34017b234bbf922f1'
  ok: true
  says: a relayed call of the signed switch succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a35b346, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Byenance: enableTradingWithPermit accepts only the owner''s ECDSA signature, and the owner can do
    the same by direct enableTrading and updateSwapEnabled: moved to signed-shortcut-lost, INFORMATIONAL under PQ-19
    (was LOW). Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enableTradingWithPermit requires ecrecover == owner() (ByeNance.sol:670-671) while enableTrading/updateSwapEnabled (638-641, 725-727) stay for the owner; flags true, tx relayed by non-owner"
  claims: "f7158785edf1d90a0a48497fa6b66b4b8acb4a6add4c8a7050cca372a5af5cad"
related: []
---

## What happens

ByeNance is a token whose owner turns trading on by a direct call or by an ECDSA signature anyone can relay. Trading and swaps are on at the block. If the owner's account takes real code, only the signed path stops; an EIP-7702 delegation keeps it.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x8a35b34601cb0ede3c8e23e34017b234bbf922f1#code) needs an ECDSA signature by the owner; enableTrading does the same for the owner directly.
- [Trading was switched on](https://etherscan.io/tx/0x12d8769e5c6e85e24aff52534bb27abc813c308db95461b60ac42ee9f8ddbaf2) in 2023 by another account relaying the owner's signature.

## Reviewer notes

### Mechanism

enableTradingWithPermit (lines 643-675) builds an EIP-712 digest of a fixed message, recovers it with ecrecover and requires the result to equal owner(); it then sets tradingActive and swapEnabled to true. enableTrading (lines 638-641) sets the same two flags for the owner by a direct call, and updateSwapEnabled (lines 725-727) lets the owner set swapEnabled either way. The owner at the block is an account without code that has sent transactions. Under EIP-8151 a signature from an owner account with real code no longer recovers, so only the relayed switch is lost; the direct owner functions stay open. Trading was enabled through the signed path in block 18,630,481 by a different sender, and tradingActive is true at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a stored signer key other than the owner: the recovered address is compared with owner() only (lines 670-671), so the old rotate-signer reading does not fit; the direct owner call decides the root issue.
- Ruled out: anything failing with nobody migrating: the recovery gets all remaining gas and the dossier lists no replays.
- Ruled out: an ERC-1271 path for an owner with code: enableTradingWithPermit has none (lines 643-675), but the direct owner functions do the same act.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

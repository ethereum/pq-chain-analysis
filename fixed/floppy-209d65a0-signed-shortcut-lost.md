---
id: floppy-209d65a0-signed-shortcut-lost
format: 2
title: FLOPPY's signed trading switch fails once its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signed switch stops for an owner with real code; the direct owner call does the same act, so
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x209d65a08d4528969327b359bdc076e924de49a7'
  name: FLOPPY
  code: verified
  code_url: https://etherscan.io/address/0x209d65a08d4528969327b359bdc076e924de49a7#code
  copies: 4
  family: a7b559941f494790323936e4fc73b735
  upgradeable: 'no'
  admin: '0x1b9981e1d1691993ab79d86c4f03254df83abecd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Switch trading on with the direct enableTrading call, not the signed permit, if the owner's account is to
  take real code.
evidence_level: source
checks:
- id: permit
  source: '0x209d65a08d4528969327b359bdc076e924de49a7'
  file: contracts/floppy.sol
  line: 734
  has: address sender = ecrecover(digest, v, r, s);
  says: the permit recovers its signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0x209d65a08d4528969327b359bdc076e924de49a7'
  file: contracts/floppy.sol
  line: 735
  has: require(sender == owner(), "Invalid signature");
  says: the recovered signer must equal the current owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x209d65a08d4528969327b359bdc076e924de49a7'
  file: contracts/floppy.sol
  lines:
  - 790
  - 793
  has: function enableTrading() external onlyOwner {
  says: enableTrading does the same act by a direct owner call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x209d65a08d4528969327b359bdc076e924de49a7'
  fn: owner()(address)
  is: '0x1B9981E1d1691993ab79d86C4f03254dF83aBEcd'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0x1b9981e1d1691993ab79d86c4f03254df83abecd'
  is: empty
  says: the owner is an account without code at the block
  for:
  - what
- id: trading
  call: '0x209d65a08d4528969327b359bdc076e924de49a7'
  fn: tradingActive()(bool)
  is: false
  says: trading is not yet active at the block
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
- who: r-209d65a0, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: drop rule (AGENTS.md, ''One finding describes one address in use''): this address held $0 (no
    ETH, no tokens of its own) at the block and received 0 calls in 90 days (dossier use); it has no finding and
    should be dropped, not filed; whose/value: card calls the $0 the operator''s; nothing is held here, the supply
    is in the owner''s own account, and this is not a market-cap or escrow case (the affected permit does not move
    token supply) (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: FLOPPY''s signed trading switch fails once its owner''s account takes real code. FLOPPY lets its
    owner switch trading on with an ECDSA signature or by calling enableTrading directly. Trading is still off at
    the block. If the owner''s account takes real code, the signed path stops working; the direct call and an EIP-7702
    delegation keep working. Switch trading on with the direct enableTrading call, not the signed permit, if the
    owner''s account is to INFORMATIONAL PQ-19 (confirmed), moved from the old entry. Refuter disagree, objections
    kept as the reader''s notes, none a failing part: drop rule (AGENTS.md, ''One finding describes one address
    in use''): this address held $0 (no ETH, no tokens of its own) at the block and received 0 calls in 90 days
    (dossier use); it has no finding and should be dropped, not filed; whose/value: card calls the $0 the operator''s;
    nothing is held here, the supply is in the owner''s own account, and this is not a market-cap or escrow case
    (the affected permit does not move token supply). Reader (overnight rule): whose set to null (no check shows
    whose money it is).'
related: []
---

## What happens

FLOPPY lets its owner switch trading on with an ECDSA signature or by calling enableTrading directly. Trading is still off at the block. If the owner's account takes real code, the signed path stops working; the direct call and an EIP-7702 delegation keep working.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x209d65a08d4528969327b359bdc076e924de49a7#code) recovers the signer with ecrecover and requires it to equal owner().
- [enableTrading](https://etherscan.io/address/0x209d65a08d4528969327b359bdc076e924de49a7#code) does the same act with a direct call restricted to the owner.

## Reviewer notes

### Mechanism

enableTradingWithPermit(v, r, s) (floppy.sol lines 709-739) builds an EIP-712 digest, recovers the signer with ecrecover and requires it to equal owner(), then sets tradingActive and swapEnabled. owner() is the Ownable owner (transferOwnership, renounceOwnership). enableTrading() (lines 790-793) is onlyOwner and sets the same two flags. It is the only ecrecover in the code. Under EIP-8151 an owner account with real code recovers nothing, so the permit fails; the direct call remains.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with real code: the permit has none (lines 709-739).
- Ruled out: a locked state: enableTrading (lines 790-793) is the same act without a signature, onlyOwner.
- Ruled out: a fixed gas amount: ecrecover is a plain call in Solidity (line 734), not a staticcall with a fixed gas figure.
- Ruled out: a second recovery or any other signed function: ecrecover appears once in the source; the dossier lists no recoveries and no calls in 90 days of the signed path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.

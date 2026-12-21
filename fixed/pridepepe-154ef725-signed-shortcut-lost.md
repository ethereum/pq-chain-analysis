---
id: pridepepe-154ef725-signed-shortcut-lost
format: 2
title: PridePepe's signed trading switch fails once its owner's account takes real code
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
  address: '0x154ef72517324966b86c369689b672ac786a5457'
  name: PridePepe
  code: verified
  code_url: https://etherscan.io/address/0x154ef72517324966b86c369689b672ac786a5457#code
  copies: 1
  upgradeable: 'no'
  admin: '0x18def6bd02567e45b787a86918f1b0c365a04047'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the direct enableTrading or updateqSwapEnabled call, not the signed permit, once the owner's account
  takes real code.
evidence_level: source
checks:
- id: permit
  source: '0x154ef72517324966b86c369689b672ac786a5457'
  file: PridePepe.sol
  line: 671
  has: address sender = ecrecover(digest, v, r, s);
  says: the permit recovers its signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner-eq
  source: '0x154ef72517324966b86c369689b672ac786a5457'
  file: PridePepe.sol
  line: 672
  has: require(sender == owner(), "Invalid signature");
  says: the recovered signer must equal the current owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x154ef72517324966b86c369689b672ac786a5457'
  file: PridePepe.sol
  lines:
  - 639
  - 642
  has: function enableTrading() external onlyOwner {
  says: enableTrading sets tradingActive and qSwapEnabled by a direct owner call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: swapset
  source: '0x154ef72517324966b86c369689b672ac786a5457'
  file: PridePepe.sol
  lines:
  - 736
  - 738
  has: function updateqSwapEnabled(bool enabled) external onlyOwner {
  says: the owner can switch swaps off and on directly
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x154ef72517324966b86c369689b672ac786a5457'
  fn: owner()(address)
  is: '0x18dEF6Bd02567E45b787a86918F1B0c365A04047'
  says: the owner at the block
  for:
  - action
- id: ownercode
  code: '0x18def6bd02567e45b787a86918f1b0c365a04047'
  is: empty
  says: the owner is an account without code at the block
  for:
  - what
- id: trading
  call: '0x154ef72517324966b86c369689b672ac786a5457'
  fn: tradingActive()(bool)
  is: true
  says: trading is already active at the block
  for:
  - what
- id: swap
  call: '0x154ef72517324966b86c369689b672ac786a5457'
  fn: qSwapEnabled()(bool)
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-154ef725, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PridePepe token: a signed permit recovered with ecrecover and compared with owner() toggles swaps,
    and the owner can do the same directly with enableTrading and updateqSwapEnabled. Moved by the author from rotate-signer-before-migrating
    (PQ-17) to signed-shortcut-lost (PQ-19), as the confirmed ORANGEGUN card with the same code; INFORMATIONAL,
    path open. Refuter agreed. Corrections by the reader after verify_card rejected it as unproven: dropped sentences
    about what cannot be switched off and what no function does.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover == owner() (PridePepe.sol:671-672); enableTrading (639-642) and updateqSwapEnabled (736-738) do the same directly; both flags true at block, path live"
  claims: "322e93724f4fc6bce67c71fd9722a71022839d0883b3345041eb81c35ded848e"
related: []
---

## What happens

PridePepe lets its owner switch trading and swaps on with an ECDSA signature or by calling enableTrading. Trading is already on; the signed call can still turn swaps back on. If the owner's account takes real code, the signed path stops; direct calls and an EIP-7702 delegation keep working.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x154ef72517324966b86c369689b672ac786a5457#code) recovers the signer with ecrecover and requires it to equal owner().
- [enableTrading](https://etherscan.io/address/0x154ef72517324966b86c369689b672ac786a5457#code) sets the same two flags with a direct call restricted to the owner.

## Reviewer notes

### Mechanism

enableTradingWithPermit(v, r, s) (PridePepe.sol lines 644-676) builds a fixed EIP-712 digest, recovers the signer with ecrecover (line 671), requires it to equal owner() (line 672), then sets tradingActive and qSwapEnabled to true. owner() is the Ownable owner, which transferOwnership or renounceOwnership can change (lines 39-46). enableTrading() (lines 639-642) is onlyOwner and sets the same two flags. At the block tradingActive and qSwapEnabled are both true, and updateqSwapEnabled (lines 736-738, onlyOwner) can switch swaps off and on. So the signed path can today only turn qSwapEnabled back on, which the owner can also do directly. Under EIP-8151 an owner account with real code recovers nothing, so the permit fails; the direct calls remain. The owner at the block is an account without code that has sent 17 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The row's old root issue (a stored key to rotate): the recovered address is the owner, and the same act stays open by a direct owner call, so this is a signed shortcut, not a key that must be rotated.
- Ruled out: An ERC-1271 path for an owner with real code: the permit has none (lines 644-676).
- Ruled out: A fixed gas amount: ecrecover is a plain Solidity call (line 671).
- Ruled out: A closed path: updateqSwapEnabled lets the owner switch swaps off, after which the signed call could switch them on again; so the path is not closed for good.
- Ruled out: Holdings: the tool read no ETH or priced tokens; the card makes no claim about what the address holds, and whose is left empty.
- Ruled out: Copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

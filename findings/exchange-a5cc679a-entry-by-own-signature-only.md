---
id: exchange-a5cc679a-entry-by-own-signature-only
format: 2
title: "EtherMium traders may be unable to receive ETH after migration"
status: confirmed
severity: INFORMATIONAL
justification: "Waiting out the idle period cannot help a new wallet receive ETH with only 2,300 gas."
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  name: Exchange
  label: EtherMium
  code: verified
  code_url: https://etherscan.io/address/0xa5cc679a3528956e8032df4f03756c077c1ee3f4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 10647
  whose: users
  basis: held
activity:
  txs_90d: 6
impact: funds-locked
unfixed: no-signature
action: "Tell traders to allow for the idle period and withdraw ETH before adopting code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: trademaker
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 337
  has: '!= t.maker)'
  says: trade recovers the maker's signature
  for:
  - evidence-1
  - justification
  - what
- id: taker
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 344
  has: '!= t.taker)'
  says: trade recovers the taker's signature
  for:
  - evidence-1
  - justification
  - what
- id: tradeadmin
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 294
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: only an admin calls trade
  for:
  - what
- id: cancel
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 533
  has: == cancelAddresses[3]);
  says: cancelOrder recovers the user's cancel signature
  for:
  - what
- id: withdraw
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  lines:
  - 219
  - 222
  has: if (safeSub(block.number, lastActiveTransaction[msg.sender]) < inactivityReleasePeriod) throw;
  says: a user withdraws by direct call after the inactivity period
  for: [action, justification, what, notes]
- id: period
  call: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  fn: inactivityReleasePeriod()(uint256)
  is: '10000'
  says: the inactivity period at the block, in blocks
  for: [what, justification, action, notes]
- id: send
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 224
  has: if (!msg.sender.send(amount)) throw;
  says: withdraw pays ETH with a 2,300-gas send
  for: [action, evidence-1, what, justification, notes]
- id: adminsend
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 245
  has: if (!user.send(amount)) throw;
  says: adminWithdraw also pays ETH with send
  for: [what, justification, action, notes]
- id: deposit
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  line: 214
  has: tokens[address(0)][msg.sender] = safeAdd(tokens[address(0)][msg.sender], msg.value);
  says: deposited ETH is credited to the depositor
  for:
  - whose
- id: fallback
  source: '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  file: Exchange.sol
  lines:
  - 177
  - 179
  has: throw;
  says: plain ETH transfers revert
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa5cc679a3528956e8032df4f03756c077c1ee3f4'
  is: '5900064654668401126'
  says: the exchange holds about 5.9 ETH of deposits
  for:
  - whose
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a5cc679a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: EtherMium: trade, cancelOrder and adminWithdraw need the named user''s own ECDSA signature (no ERC-1271,
    no direct alternative; invalidateOrdersBefore is never read by trade); tokens still leave by a direct withdraw,
    ETH only by a 2,300-gas send: funds-locked. Moved to entry-by-own-signature-only, PQ-21, INFORMATIONAL. Refuter
    agreed.'
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Exchange.sol:224 and 245 show both payouts use send; the 10,000-block wait affects eligibility, not gas."
  claims: "812aec68898baba5d8d09d10340a2d0cb644413be04169832258014af85a3e7f"
related: []
---

## What happens

An admin submits signed orders. A trader’s wallet can vouch for a signature, but that cannot change either ETH payout. Direct withdrawal after 10,000 idle blocks and admin withdrawal both send ETH with 2,300 gas. Code that needs more cannot receive it.

## Evidence

- [trade](https://etherscan.io/address/0xa5cc679a3528956e8032df4f03756c077c1ee3f4#code) requires the maker's and the taker's ECDSA signatures; withdraw pays ETH with send.

## Reviewer notes

### Mechanism

trade checks maker and taker (337, 344); cancelOrder also checks a signature (533). A direct withdraw needs no signature once inactivityReleasePeriod has passed. Both it and adminWithdraw use send for ETH (224, 245).

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.

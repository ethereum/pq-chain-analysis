---
id: realniggertate-505fe501-signed-shortcut-lost
format: 2
title: Owner's signed trading switch stops for an owner whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost; the owner's direct enableTrading call needs no signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6'
  name: REALNIGGERTATE
  code: verified
  code_url: https://etherscan.io/address/0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f8496769b3baef28feaade7745e2207a1d92d25'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6'
  file: REALNIGGERTATE.sol
  line: 527
  has: contract REALNIGGERTATE is ERC20, Ownable {
  says: the contract declaration
  for:
  - name
- id: head
  source: '0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6'
  file: REALNIGGERTATE.sol
  line: 642
  has: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: the signed function header
  for:
  - what
- id: rec
  source: '0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6'
  file: REALNIGGERTATE.sol
  line: 669
  has: address sender = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6'
  file: REALNIGGERTATE.sol
  line: 670
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6'
  file: REALNIGGERTATE.sol
  line: 637
  has: function enableTrading() external onlyOwner {
  says: the direct owner call
  for:
  - justification
  - what
- id: setter
  source: '0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6'
  file: REALNIGGERTATE.sol
  line: 41
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can replace the owner
  for:
  - notes
- id: reset
  source: '0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6'
  file: REALNIGGERTATE.sol
  line: 730
  has: function updateTateTradingEnabled(bool enabled) external onlyOwner {
  says: the owner can set the enabled flag
  for:
  - notes
- id: owner
  call: '0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6'
  fn: owner()(address)
  is: '0x6f8496769B3baef28FeAADE7745e2207a1d92D25'
  says: the current owner
  for:
  - notes
- id: ownercode
  code: '0x6f8496769b3baef28feaade7745e2207a1d92d25'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: ownernonce
  nonce: '0x6f8496769b3baef28feaade7745e2207a1d92d25'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: flag1
  call: '0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6'
  fn: TateTradingActive()(bool)
  is: true
  says: flag reads true
  for:
  - what
- id: flag2
  call: '0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6'
  fn: TateTradingEnabled()(bool)
  is: true
  says: flag reads true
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
- who: r-0x505fe501, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Only the signed shortcut is lost; the owner''s direct enableTrading call
    needs no signature.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecrecover==owner() (REALNIGGERTATE.sol:669-670), onlyOwner enableTrading (637), both flags read true, reset by updateTateTradingEnabled (730)."
  claims: "6af49d2e72b1d2a6ec8d2bbcc7590963ee27c473475a4b3b0b9d7a95028e1678"
related: []
---

## What happens

enableTradingWithPermit recovers a signature with ecrecover and requires it to equal owner(). The owner can also call enableTrading directly. Both trading flags read true now. An owner account that takes real code stops recovering, so the signed call stops.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x505fe501b37042a8b474f7e9b0c1b24d5c6f39f6#code) compares the recovered address with owner().

## Reviewer notes

### Mechanism

head, rec and cmp show the signed call. direct shows the owner call. owner, ownercode and ownernonce read the current owner. setter shows who can replace the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: flag1 and flag2 read the trading flags; reset shows the owner can set one of them back.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

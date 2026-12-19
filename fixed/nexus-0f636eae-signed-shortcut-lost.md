---
id: nexus-0f636eae-signed-shortcut-lost
format: 2
title: The owner's signed trading permit stops if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed call stops; the owner's direct openTrading call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  name: Nexus
  code: verified
  code_url: https://etherscan.io/address/0x0f636eaedf84adb6ade9463da858f52d96fce536#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8eac36781053b8bd9b9adc4044f3137d3e0fb17d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call openTrading or updateSwapEnabled directly from the owner account instead of signing a permit, before
  it takes real code.
evidence_level: source
checks:
- id: name
  source: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  file: Nexus.sol
  line: 536
  has: contract Nexus is ERC20, Ownable {
  says: the contract is named Nexus
  for:
  - name
- id: fn
  source: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  file: Nexus.sol
  lines:
  - 617
  - 650
  has: function openTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
  says: the signed function, whole body
  for:
  - evidence-1
  - justification
- id: recover
  source: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  file: Nexus.sol
  lines:
  - 644
  - 645
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  file: Nexus.sol
  lines:
  - 612
  - 615
  has: function openTrading() external onlyOwner {
  says: the owner can open trading by a direct call
  for:
  - action
  - justification
  - what
- id: swap
  source: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  file: Nexus.sol
  lines:
  - 664
  - 666
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner can set swapEnabled by a direct call
  for:
  - action
- id: owner
  call: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  fn: owner()(address)
  is: '0x8eac36781053b8bd9b9adc4044f3137d3e0fb17d'
  says: the owner at the block
  for:
  - action
  - what
- id: active
  call: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  fn: tradingActive()(bool)
  is: true
  says: tradingActive reads true
  for:
  - what
- id: valid
  call: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  fn: openTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x1cd02352e0ff290235fa40fd4cb67018538e653577ad363e180e1be0b14ff59c'
  - '0x43602f045a8cbc789f7b3b29ff44369f8775dcdb3d5dcd694254c6d098fadc19'
  is: []
  override:
    '0x0f636eaedf84adb6ade9463da858f52d96fce536':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with the owner slot holding the signer's address, the signature is accepted
  for:
  - what
- id: invalid
  call: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  fn: openTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x1cd02352e0ff290235fa40fd4cb67018538e653577ad363e180e1be0b14ff59c'
  - '0x43602f045a8cbc789f7b3b29ff44369f8775dcdb3d5dcd694254c6d098fadc19'
  reverts_with: Invalid signature
  says: the same call without the override is refused
  for:
  - what
- id: ownercode
  code: '0x8eac36781053b8bd9b9adc4044f3137d3e0fb17d'
  is: empty
  says: the owner account holds no code
  for:
  - notes
- id: nonce
  nonce: '0x8eac36781053b8bd9b9adc4044f3137d3e0fb17d'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: swapread
  call: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  fn: swapEnabled()(bool)
  is: true
  says: swapEnabled reads true
  for:
  - what
- id: sets
  source: '0x0f636eaedf84adb6ade9463da858f52d96fce536'
  file: Nexus.sol
  lines:
  - 647
  - 648
  has: tradingActive = true;
  says: the signed function sets tradingActive and swapEnabled to true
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
- who: r-0f636eae, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/title: trading and swap are already enabled, so the permit has nothing left to do; the
    card should say the path is spent, not that something stops (the card was edited after this answer)'
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-19 INFORMATIONAL, moved to signed-shortcut-lost: the owner''s signed openTradingWithPermit has
    a direct twin, the owner''s openTrading, that does the same act; the first refuter''s remark (the path reads
    as already used because tradingActive and swapEnabled read true) was fixed by the author, who states the read
    values only; the rest of the card held under the refuter''s checks.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: openTradingWithPermit requires ecrecover == owner() (Nexus.sol:644-645); owner-only openTrading (612-615) sets the same flags; flags read true, no ERC-1271 in body (617-650)."
  claims: "956344b7074294f4606377b7a6a9c48f66bb0ae44ca685b4404fddf7428bfec8"
related: []
---

## What happens

openTradingWithPermit recovers a signer with ecrecover and requires it to be the owner. An owner whose account takes real code is no longer accepted there; the owner's direct openTrading call still works. tradingActive and swapEnabled read true; the permit call sets both to true.

## Evidence

- [openTradingWithPermit](https://etherscan.io/address/0x0f636eaedf84adb6ade9463da858f52d96fce536#code) recovers with ecrecover and requires the owner.

## Reviewer notes

### Mechanism

fn and recover show the signed function and its recovery compared with owner(). valid and invalid: the same call with the same signature is accepted when the owner slot holds the signer's address and refused otherwise. direct and swap show the owner-only calls. ownercode and nonce read the owner account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fn shows the whole function body: it has no ERC-1271 branch.
- Ruled out: active and swapread read the flags at the block; fn shows the body has no guard on them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

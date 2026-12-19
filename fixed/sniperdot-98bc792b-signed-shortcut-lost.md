---
id: sniperdot-98bc792b-signed-shortcut-lost
format: 2
title: Owner's signed trading switch stops working once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner loses only a signed shortcut if its account takes real code; its direct calls still switch
  trading on.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  name: SniperDot
  code: verified
  code_url: https://etherscan.io/address/0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252#code
  copies: 2
  family: 22abad5c12acffbbcb595b767c8f6e0b
  upgradeable: 'no'
  admin: '0xe7b9d45d52f5a8cf8fbff63f2d10c0f6ff250eb2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use enableTrading or updateSwapEnabled from the owner account instead of a signed permit once it has real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  file: SniperDot.sol
  lines:
  - 679
  - 680
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: fixed-msg
  source: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  file: SniperDot.sol
  lines:
  - 663
  - 668
  has: keccak256(bytes('Enable Trading')),
  says: 'the signed message is fixed: content ''Enable Trading'' with nonce 0'
  for:
  - evidence-1
- id: sets
  source: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  file: SniperDot.sol
  lines:
  - 682
  - 683
  has: tradingActive = true;
  says: a valid signature turns trading and swaps on
  for:
  - what
- id: direct
  source: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  file: SniperDot.sol
  lines:
  - 647
  - 650
  has: function enableTrading() external onlyOwner {
  says: the owner sets the same flags by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-call
  call: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  data: '0x8a8c523c'
  from: '0xe7b9d45d52f5a8cf8fbff63f2d10c0f6ff250eb2'
  is: 0x
  says: enableTrading succeeds when the owner calls it at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  data: '0x8a8c523c'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: enableTrading is refused to anyone but the owner
  for:
  - evidence-2
- id: swap-setter
  source: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  file: SniperDot.sol
  lines:
  - 740
  - 742
  has: function updateSwapEnabled(bool enabled) external onlyOwner {
  says: the owner can turn swaps on or off
  for:
  - action
  - what
- id: swap-off-owner
  call: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  fn: updateSwapEnabled(bool)()
  args:
  - false
  from: '0xe7b9d45d52f5a8cf8fbff63f2d10c0f6ff250eb2'
  is: []
  says: the owner can turn swaps off at the block
  for:
  - action
  - what
- id: swap-off-other
  call: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  fn: updateSwapEnabled(bool)()
  args:
  - false
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot turn swaps off
  for:
  - what
- id: trading-on
  call: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  fn: tradingActive()(bool)
  is: true
  says: trading is already on at the block
  for:
  - what
- id: swap-on
  call: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  fn: swapEnabled()(bool)
  is: true
  says: fee swaps are already on at the block
  for:
  - what
- id: bad-sig
  call: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  fn: enableTradingWithPermit(uint8,bytes32,bytes32)()
  args:
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: the signed function still runs and checks the signature at the block
  for:
  - what
- id: owner
  call: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  fn: owner()(address)
  is: '0xe7b9d45d52f5a8cf8fbff63f2d10c0f6ff250eb2'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0xe7b9d45d52f5a8cf8fbff63f2d10c0f6ff250eb2'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xe7b9d45d52f5a8cf8fbff63f2d10c0f6ff250eb2'
  min: 15
  says: the owner account has sent transactions
  for:
  - notes
- id: no1271
  selector: '0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the token has no ERC-1271 path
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
- who: r-98bc792b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-19: enableTradingWithPermit checks the owner''s own signature; owner''s direct enableTrading
    does the same act; refuter agreed'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SniperDot.sol 647-650/652-684/740-742 match; enableTrading and updateSwapEnabled succeed from the owner, bad-sig reverts 'Invalid signature', flags true: path live"
  claims: "9528c422de1a1739654a1c0e01753deb69a3d281b43de7eb69faa47f4fd7c64e"
related: []
---

## What happens

enableTradingWithPermit turns trading and fee swaps on with the owner's ECDSA signature; the owner's enableTrading does the same directly. Both are on at the block: the signed path is live but changes nothing unless the owner turns swaps off. An owner account with real code loses the signed path.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252#code) recovers a fixed message with ecrecover and requires the signer to be the owner.
- [enableTrading](https://etherscan.io/address/0x98bc792b5da0bc5ffffc607ac43a08c3a7a49252#code) lets the owner set the same two flags by a direct call; it succeeds from the owner at the block.

## Reviewer notes

### Mechanism

enableTradingWithPermit (lines 652-684) builds an EIP-712 digest of a fixed message (content 'Enable Trading', nonce 0), recovers it with ecrecover, requires the result to equal owner() and sets tradingActive and swapEnabled to true. enableTrading (lines 647-650) sets the same two flags for the owner directly. updateSwapEnabled (lines 740-742) lets the owner set swapEnabled either way. At the block tradingActive and swapEnabled are true, and owner() is an account without code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the runtime code has no isValidSignature selector.
- Ruled out: a closed path: the signed call still runs and rejects a bad signature with 'Invalid signature' at the block.
- Ruled out: the stored-key notice: the key checked is the owner itself, and the owner keeps enableTrading as a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

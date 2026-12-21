---
id: dash-edc3be00-signed-shortcut-lost
format: 2
title: DASH's owner loses its signed trading permit if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner loses only the signed route to turn trading on; its owner-only call does the same, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  name: DASH
  code: verified
  code_url: https://etherscan.io/address/0xedc3be0080f65c628964f44ba3f2b6057e60f8dc#code
  copies: 3
  family: b61f3eee2352ede70f3d2d77c2845633
  upgradeable: 'no'
  admin: '0xcddbd3903448db97fb68b7fcbee3100a163ffbc0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 89
impact: liveness
action: Turn trading on by direct call (enableTrading), not the signed permit; the permit stops working once the
  owner's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  file: DASH.sol
  line: 495
  has: address sender = ecrecover(digest, v, r, s);
  says: the permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp-owner
  source: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  file: DASH.sol
  line: 496
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal the stored owner or the call reverts
  for:
  - evidence-1
  - evidence-3
  - what
- id: digest
  source: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  file: DASH.sol
  lines:
  - 481
  - 483
  has: keccak256("Permit(string content,uint256 nonce)"), keccak256(bytes('Enable Trading')), uint256(0)
  says: the signed message is the constant 'Enable Trading' with nonce 0
  for:
  - what
- id: effect
  source: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  file: DASH.sol
  lines:
  - 498
  - 499
  has: tradingActive = true; swapEnabled = true;
  says: the permit's whole effect is setting these two flags
  for:
  - evidence-1
  - what
- id: direct-enable
  source: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  file: DASH.sol
  lines:
  - 453
  - 456
  has: function enableTrading(uint256 _deadblocks) external onlyOwner { require(!tradingActive, "Cannot reenable
    trading"); tradingActive = true; swapEnabled = true;
  says: enableTrading is onlyOwner, refused while trading is on, and sets the same two flags
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  file: DASH.sol
  line: 258
  has: 'require(_owner == _msgSender(), "Ownable: caller is not the owner");'
  says: the owner-only gate compares the caller with the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disable
  source: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  file: DASH.sol
  lines:
  - 462
  - 465
  has: function disableTrading() external onlyOwner { require(tradingActive, "Cannot redisable trading"); tradingActive
    = false; swapEnabled = false;
  says: the owner can turn trading off again by direct call
  for:
  - notes
- id: owner
  call: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  fn: owner()(address)
  is: '0xcddbd3903448db97fb68b7fcbee3100a163ffbc0'
  says: the owner the permit compares with is this address at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xcddbd3903448db97fb68b7fcbee3100a163ffbc0'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xcddbd3903448db97fb68b7fcbee3100a163ffbc0'
  says: the owner's account has sent 138 transactions at the block
  is: 138
  for:
  - what
- id: trading-on
  call: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  fn: tradingActive()(bool)
  is: true
  says: trading is on at the block
  for:
  - what
- id: swap-on
  call: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  fn: swapEnabled()(bool)
  is: true
  says: the contract's swap-and-forward is on at the block
  for:
  - what
- id: trading-block
  call: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  fn: tradingActiveBlock()(uint256)
  is: 0
  says: enableTrading was never called here, so the permit set trading on
  for:
  - notes
- id: permit-valid
  call: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  data: '0xa90eab8c000000000000000000000000000000000000000000000000000000000000001c40544adfb7fa0dfd6bd68e06c9e089f1d5b4e9d87b0e261a3c1ba62ba7979af1588aa28f5db52fca29ab9cdf7516589d7713ddcb88f8053e7cad348624262a2a'
  is: 0x
  says: the owner's permit signature still passes the check at the block
  for:
  - evidence-3
- id: no-1271
  bytecode: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 check for a signer with real code
  for:
  - what
- id: tx
  tx: '0x22d6fccbaa8dd74b37325214fca68acfccdbc33c62e1dd9cf1d073c4c9cac972'
  to: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  ok: true
  says: the transaction carrying the permit went to this contract and succeeded
  for:
  - evidence-3
- id: direct-blocked
  call: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  fn: enableTrading(uint256)()
  args:
  - 0
  from: '0xcddbd3903448db97fb68b7fcbee3100a163ffbc0'
  reverts_with: Cannot reenable trading
  says: at the block the direct call is refused because trading is already on
  for:
  - what
- id: direct-works
  call: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  fn: enableTrading(uint256)()
  args:
  - 0
  from: '0xcddbd3903448db97fb68b7fcbee3100a163ffbc0'
  override:
    '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000013': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with trading off, the owner's direct enableTrading call succeeds
  is: 0x
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is absent too
  for:
  - what
- id: transfer-owner
  source: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  file: DASH.sol
  lines:
  - 267
  - 271
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to another key
  for:
  - notes
- id: tx-gas
  tx: '0x22d6fccbaa8dd74b37325214fca68acfccdbc33c62e1dd9cf1d073c4c9cac972'
  to: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  ok: true
  says: the permit transaction used 34,841 of its 35,201 gas limit, 360 spare
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-edc3be00-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DASH''s permit recovers and compares with the owner''s own key, and enableTrading (onlyOwner)
    sets the same flags by direct call, so the row is PQ-19, not PQ-17: the owner loses only the signed route. Trading
    is on, so the permit does nothing; disableTrading (onlyOwner) reopens the state. The card was sent back once
    to name the sibling PQ-18 issue: the real permit transaction 0x22d6fccb used 34,841 of 35,201 gas (360 spare),
    so one cold recovery''s 3,100 more fails it under EIP-8151; a sender-gas-limits row is added for this address
    and the card names it in ruled_out. Re-rated LOW to INFORMATIONAL, confirmed from source. A fresh refuter agreed.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the permit recovers and compares with the owner's own key, and enableTrading (onlyOwner) sets the same flags by direct call; trading is on and disableTrading reopens it; the sibling tight-gas issue is named in ruled_out"
  claims: "c6d5dcad37bc987965152797a7e87c8c41c53a33b6dc64bc8c8c2cf348ba994e"
related: [dash-edc3be00-sender-gas-limits]
---

## What happens

DASH turns trading on when an 'Enable Trading' signature matches its owner. Trading is already on, so the permit does nothing. An owner whose account takes real code loses that signed route, but can still turn trading on with enableTrading once trading is off; an EIP-7702 delegation keeps working.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0xedc3be0080f65c628964f44ba3f2b6057e60f8dc#code) recovers the signer with ecrecover, requires it to equal the owner, and sets trading and swaps on.
- [enableTrading](https://etherscan.io/address/0xedc3be0080f65c628964f44ba3f2b6057e60f8dc#code) is onlyOwner and sets the same two flags, so the owner can do the same by direct call once trading is off.
- The owner's permit signature still passes at the block: a call with [this transaction's](https://etherscan.io/tx/0x22d6fccbaa8dd74b37325214fca68acfccdbc33c62e1dd9cf1d073c4c9cac972) calldata succeeds.

## Reviewer notes

### Mechanism

DASH is an ERC-20 with OpenZeppelin's Ownable. Its only recovery is enableTradingWithPermit (DASH.sol 468-503): it rebuilds a fixed EIP-712 digest ("Permit(string content,uint256 nonce)", content 'Enable Trading', nonce 0), recovers the signer with ecrecover (495) and requires it to equal owner() (496), then sets tradingActive and swapEnabled true (498-499). enableTrading (453-460) is onlyOwner through the modifier at 258, sets the same two flags and reverts once trading is on; disableTrading (462-466) turns both off again. The owner is 0xcddbd3903448db97fb68b7fcbee3100a163ffbc0, an account with no code and 138 transactions sent at the block, so it can call enableTrading itself. Trading is on at the block and tradingActiveBlock is 0, so the permit, not enableTrading, set it; the permit still passes, since an eth_call with the calldata of the real permit transaction 0x22d6fccb returns nothing. The runtime code holds neither ERC-1271 selector, so an owner with real code has no other way to sign.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a rotation notice (the old row's shape): the key the permit compares with is the owner's own, and enableTrading is an onlyOwner direct call that sets the same two flags, so the holder can do the same act without a signature; the registry files that shape as a signed shortcut. transferOwnership (267) can still replace the owner, but the holder does not need it.
- Ruled out: a path closed for good: trading is on and the permit changes nothing today, but disableTrading (462-466, onlyOwner) turns trading off and the permit is effective again; the owner is a live account with no code, so the path is dormant, not closed.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the runtime code, and the one recovery compares with owner().
- Ruled out: a break with nobody migrating: the permit's effect is already achieved (trading and swaps are on) and the direct call needs no signature, so EIP-8151 changes nothing until an account with real code signs.
- Ruled out: a fixed gas amount: ecrecover is called as a Solidity builtin, with all gas.
- Ruled out: a replay: the study's record holds none for this contract (scan.families.*.replays is empty), so the card rests on source.
- Ruled out: the other addresses that run this code: each is its own card, with its own state; this card is this address alone.
- Ruled out: a sibling rated issue on this address, kept out of this notice: the only real permit transaction 0x22d6fccb (block 20,514,611) used 34,841 of its 35,201 gas limit, 360 spare, so its one cold recovery at 3,100 more runs out of gas under EIP-8151 with nobody migrating; a sender-gas-limits row of its own has been added for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

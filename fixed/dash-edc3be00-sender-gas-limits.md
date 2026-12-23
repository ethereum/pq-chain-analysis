---
id: dash-edc3be00-sender-gas-limits
format: 2
title: DASH's permit call runs out of gas at the gas limit its sender gave
status: candidate
severity: LOW
justification: The permit call leaves 360 gas spare and EIP-8151 adds 3,100 to its cold recovery; the sender's limit
  is what fails.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  name: DASH
  code: verified
  code_url: https://etherscan.io/address/0xedc3be0080f65c628964f44ba3f2b6057e60f8dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcddbd3903448db97fb68b7fcbee3100a163ffbc0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the account that sends the permit call re-estimate its gas limit under EIP-8151, leaving room for the
  cold recovery.
evidence_level: onchain
checks:
- id: recover
  source: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  file: DASH.sol
  line: 495
  has: address sender = ecrecover(digest, v, r, s);
  says: the permit recovers the signer with the ecrecover builtin, which is given all gas
  for:
  - evidence-1
  - what
- id: cmp-owner
  source: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  file: DASH.sol
  line: 496
  has: require(sender == owner(), "Invalid signature");
  says: the recovered address must equal the stored owner or the call reverts
  for:
  - evidence-1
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
- id: gas
  bytecode: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  has: 60019060a0016020604051602081039080840390855afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: the code fixes no gas amount'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0x22d6fccbaa8dd74b37325214fca68acfccdbc33c62e1dd9cf1d073c4c9cac972'
  to: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  ok: true
  says: 'the permit call at block 20,514,611: gas limit 35,201, gas used 34,841, 360 spare'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a cold recovery, 200 to a warm one
  for:
  - evidence-2
  - justification
  - what
- id: launched
  logs: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  topic: '0xba61a96074b3d636edeee92caddc86293c917d5b6818b7d3698bb52e02ec86c8'
  from: 20514611
  to: 20514611
  count: 1
  says: the call ran the permit to its end and emitted Launched
  for:
  - what
- id: sender-code
  code: '0x8c37d4d54c50683957e92077555eecfe43ddf2d9'
  is: empty
  says: 'the account that sent the permit call has no code: it sets its own gas limit'
  for:
  - action
- id: owner
  call: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  fn: owner()(address)
  is: '0xcddbd3903448db97fb68b7fcbee3100a163ffbc0'
  says: the owner the permit compares with is this account at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xcddbd3903448db97fb68b7fcbee3100a163ffbc0'
  is: 138
  says: 'the owner''s account has sent 138 transactions: a live key'
  for:
  - notes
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
  says: swaps are on at the block
  for:
  - what
- id: trading-before
  call: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  fn: tradingActive()(bool)
  at: 20514610
  is: false
  says: trading was off just before the permit call, which turned it on
  for:
  - notes
- id: trading-block
  call: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  fn: tradingActiveBlock()(uint256)
  is: 0
  says: enableTrading was never called here, so the permit set trading on
  for:
  - notes
- id: permit-live
  call: '0xedc3be0080f65c628964f44ba3f2b6057e60f8dc'
  data: '0xa90eab8c000000000000000000000000000000000000000000000000000000000000001c40544adfb7fa0dfd6bd68e06c9e089f1d5b4e9d87b0e261a3c1ba62ba7979af1588aa28f5db52fca29ab9cdf7516589d7713ddcb88f8053e7cad348624262a2a'
  is: 0x
  says: the owner's signature still passes at the block, so the permit path is open
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-edc3be00, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: DASH''s signed call turns trading on when the signature recovers to its owner; trading and swaps
    are already on, so the only effect at this address is gas. A real permit call 0x22d6fccb used 34,841 of its
    35,201 gas limit, 360 spare against the 3,100 a cold recovery adds under EIP-8151, and the code fixes no gas
    amount (the precompile call is given GAS), so the sender''s limit is what fails. Kept LOW PQ-18, a candidate
    because the dossier holds no replay and the gas figures come from the receipt plus an eth_call bisection at
    the block. The sibling signed-shortcut notice on this address is named in related. Refuter agreed; no corrections.
    Checked with verify_card.py (accept).'
- who: "reader-67"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real permit call used 34,841 of 35,201 gas, 360 spare against the 3,100 a cold recovery adds, and the code forwards all gas so the sender's limit is the fix."
  claims: "78c02f3c5154ec7225fa71025d17b988fb907ffcdd354f6b30780dcb973adb53"
related: [dash-edc3be00-signed-shortcut-lost]
---

## What happens

DASH turns trading on when a signature recovers to its owner; trading and swaps are already on. A real permit call used 34,841 of a 35,201 gas limit; the change adds 3,100 to its cold recovery, so a call at that limit runs out of gas. The code fixes no gas amount: the sender's limit is what fails.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0xedc3be0080f65c628964f44ba3f2b6057e60f8dc#code) recovers the signer with ecrecover, requires it to equal the owner, and sets trading and swaps on.
- [The permit transaction](https://etherscan.io/tx/0x22d6fccbaa8dd74b37325214fca68acfccdbc33c62e1dd9cf1d073c4c9cac972) used 34,841 of its 35,201 gas limit; EIP-8151 adds 3,100 to its cold recovery.

## Reviewer notes

### Mechanism

enableTradingWithPermit (DASH.sol 468-503) takes no caller gate: it rebuilds a fixed EIP-712 digest, recovers the signer with the Solidity ecrecover builtin (line 495), requires the result to equal owner() (496) and sets tradingActive and swapEnabled true (498-499). The builtin is compiled as a STATICCALL to address 1 given GAS, so the code fixes no gas amount. The permit call 0x22d6fccb (block 20,514,611) came from the account 0x8c37d4d5, which has no code, with a gas limit of 35,201 and used 34,841: 360 spare. The transaction's access list is empty and nothing touches the owner's account before the recovery, so the recovered address is cold and the change charges 3,100 more, above the 360 left. An eth_call with the same calldata against the state just before it (block 20,514,610) needs exactly 34,841 too; at the block's state it needs 33,451 (both flags are already set), which is 1,750 under that limit and still below 3,100. Trading is on at the block and tradingActiveBlock is 0, so the permit, not enableTrading, turned it on. The owner is 0xcddbd390, an account with no code and 138 transactions sent, so the signature still passes; enableTrading (onlyOwner) is refused while trading is on and disableTrading reopens the state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given GAS (runtime bytes 60019060a0...5afa), so the code forwards all gas and the sender's limit is what fails.
- Ruled out: a path closed for good: the permit has no caller gate, the owner key is a live account with no code, and an eth_call with the transaction's calldata at the block succeeds, so the path is open.
- Ruled out: a signer with real code: the owner's account has no code at the block, so the change adds gas but does not stop the recovery.
- Ruled out: a replay: the study's record holds no transaction of this contract (the dossier's scan is empty), so the out-of-gas under EIP-8151 rests on the receipt's figures, an eth_call at the block and the EIP's price, not on an executed replay; it is the open question below.
- Ruled out: the sibling notice on this address (the owner loses the signed route if its account takes real code) is a separate card and is not folded in here.

### Questions

- Replay 0x22d6fccbaa8dd74b37325214fca68acfccdbc33c62e1dd9cf1d073c4c9cac972 with runs today, eip8151 and eip8151_more_gas: the study's record holds no transaction of this address, so neither the out-of-gas under EIP-8151 nor that a higher limit fixes it is executed; both rest on the receipt's figures, an eth_call at the block and the recovery being given all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

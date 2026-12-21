---
id: orchidlottery-b02396f0-signed-shortcut-lost
format: 2
title: Orchid OXT lottery signers lose signed tickets once they take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer takes real code; the signer can already pay directly, so migrating locks
  nothing.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26670000
contract:
  address: "0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1"
  name: "OrchidLottery"
  project: orchid
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Pay recipients through give() from the signer's own account, or fund a fresh signer key with push, before
  moving a signer to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  file: lottery.sol
  line: 237
  has: address signer = ecrecover(keccak256(
  says: grab recovers the ticket's signer with ecrecover
  for: [evidence-1, justification, what]
- id: pot
  source: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  file: lottery.sol
  line: 264
  has: take(funder, signer, recipient, amount, receipt);
  says: grab pays from the pot of the recovered signer
  for: [evidence-1, what]
- id: pay
  source: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  file: lottery.sol
  lines: [184, 209]
  has: require(token_.transfer(recipient, amount));
  says: take pays the recipient in the lottery's token from the funder's pot for that signer
  for: [evidence-1, what]
- id: give
  source: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  file: lottery.sol
  lines: [267, 270]
  has: address signer = msg.sender;
  says: give lets the signer pay from its pot by a direct call, with no signature
  for: [action, evidence-2, justification, what]
- id: pull
  source: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  file: lottery.sol
  lines: [287, 304]
  has: if (escrow != 0)
  says: pull lets the funder withdraw the pot's amount at once; only escrow waits for the unlock
  for: [notes, whose]
- id: push
  source: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  file: lottery.sol
  line: 138
  has: require(token_.transferFrom(funder, address(this), total));
  says: push funds a pot for any signer key from the funder's own tokens
  for: [action, whose]
- id: token
  call: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  fn: what()(address)
  args: []
  is: '0x4575f41308ec1483f3d399aa9a2826d74da13deb'
  says: the lottery pays in OXT
  for: [evidence-3, what]
- id: balance
  call: '0x4575f41308ec1483f3d399aa9a2826d74da13deb'
  fn: balanceOf(address)(uint256)
  args: ['0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1']
  is: '542525757287207037095682'
  says: the lottery holds 542,525.76 OXT at the block
  for: [evidence-3, what]
- id: no-3000
  bytecode: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  has: 610bb8
  absent: true
  says: the runtime code pushes no constant 3,000 gas
  for: [notes]
- id: team
  source: '0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1'
  file: lottery.sol
  line: 2
  has: The Orchid Authors
  says: the source is copyright the Orchid authors
  for: [notes, project]
sources:
- study: ecrecover-caller-census
  who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a293f3-5c06-7523-8329-e2a27c6ce9c7, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: grab recovers the ticket signer with ecrecover and pays from that signer's pot, while give() pays the same pot directly from msg.sender with no signature; the card states the path's state and the amended text covers it."
  claims: "01d79dda0411dcf8723f60d5da2b7997ac94613fd180ee60031fc2ed9ef86731"
related: []
---

## What happens

Orchid's OXT lottery pays a recipient from a funder's pot for a winning ticket the pot's signer signed with ECDSA. A signer whose account takes real code can no longer sign tickets, but can still pay by calling give(). It holds 542,525.76 OXT at the block.

## Evidence

- [grab](https://etherscan.io/address/0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1#code) recovers the ticket's signer with ecrecover and pays from that signer's pot.
- [give](https://etherscan.io/address/0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1#code) pays from the same pot when the signer calls it directly, with no signature.
- The [lottery](https://etherscan.io/address/0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1) pays in OXT and holds 542,525.76 OXT at block 26,670,000.

## Reviewer notes

### Mechanism

grab (lines 220-265) checks the reveal against the commit and the win ratio, hashes the ticket with the chain id and this address, recovers the signer with ecrecover over the eth-signed hash (line 237), requires a non-zero result, and calls take(funder, signer, ...) (line 264). take (lines 184-216) pays up to the pot's amount_ to the recipient (line 209). give (lines 267-270) calls the same take with signer = msg.sender, so the signer pays any recipient directly, with no signature; this works for a signer with real code. pull (lines 287-304) lets the funder withdraw amount_ at any time; only escrow_ waits for warn plus one day. Under EIP-8151 ecrecover returns zero for a signer with real code, so grab reverts; the signer keeps give and the funder keeps pull, so migrating locks nothing. This follows the swept OXT lottery card orchidlottery-0d74815c-signed-shortcut-lost (same pattern, rating, impact and action).

### Checks

- eth_getCode at block 26,670,000: 12,219 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,670,000: no answer
- Sourcify/Blockscout/Routescan for 0xb02396f06cc894834b7934ecf8c8e5ab5c1d12f1: verified, name OrchidLottery
- value at block 26,670,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a gas amount fixed in the code: the runtime code has no PUSH2 3000 (0x610bb8).
- Ruled out: an ERC-1271 path for a signer with real code: grab has none (lines 220-265).
- whose: the tokens are funders' deposits (push, line 138) that funders take back with pull (lines 287-304) or signers pay out with give.
- Team: line 2 of lottery.sol in the verified source reads "Copyright (C) 2017-2019  The Orchid Authors".

### History

- 2026-12-20: #4095: filed.
- 2026-12-21: confirmed in #4103: every fact and check re-run at block 26,670,000; the amended EIP-8151 covers it (the signer's own account vouches, and give stays open), so it waits for the sweep.

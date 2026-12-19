---
id: nescrowexchangeservice-edd78686-signed-shortcut-lost
format: 2
title: Nescrow depositors whose accounts take real code lose signed trades
status: confirmed
severity: INFORMATIONAL
justification: Signed trades, transfers and admin withdrawals stop for a depositor with real code; ETH exits only
  by send.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  name: NescrowExchangeService
  code: verified
  code_url: https://etherscan.io/address/0xedd7868662f1ae17c53ddaea63469b4c1292ea7c#code
  copies: 2
  family: 36c3693a72ab7f2fb91148670eb2f1ab
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Tell depositors with real code to exit with withdraw after tradesLock; ETH leaves only by a 2,300-gas send.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - evidence-1
- id: trade-maker
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 252
  has: == addresses[0]);
  says: the order signature must be the maker's
  for:
  - evidence-1
  - justification
  - what
- id: trade-taker
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 255
  has: == addresses[1]);
  says: the trade signature must be the taker's
  for:
  - evidence-1
  - what
- id: transfer-sig
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 117
  has: require(fromUser == signer);
  says: the transfer signature must be the sender's
  for:
  - evidence-1
  - what
- id: tips-sig
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 101
  has: require(fromUser == signer);
  says: the tips transfer signature must be the sender's
  for:
  - evidence-1
  - what
- id: wadmin-sig
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 133
  has: require(user == signer);
  says: the admin withdrawal signature must be the user's
  for:
  - evidence-1
  - what
- id: withdraw-body
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 144
  has: function withdraw(address token, uint256 amount) public {
  says: the direct withdrawal
  for:
  - action
  - evidence-2
  - what
- id: withdraw-lock
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 147
  has: require(tradesLocked[msg.sender] > block.number);
  says: withdraw needs the caller to have locked trades
  for:
  - evidence-2
  - justification
  - what
- id: lock-set
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 220
  has: tradesLocked[user] = block.number + 20000;
  says: tradesLock opens the window for the caller
  for:
  - action
  - what
- id: withdraw-send
  source: '0xedd7868662f1ae17c53ddaea63469b4c1292ea7c'
  file: NescrowExchangeService.sol
  line: 151
  has: require(msg.sender.send(toTokenAmount(address(0), amount)));
  says: ETH leaves by send
  for:
  - action
  - justification
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-edd78686, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NescrowExchangeService: trade requires the maker''s and taker''s ecrecover signatures (NescrowExchangeService.sol
    252, 255), and transfer (117), transferTips (101) and withdrawAdmin (133) require the depositor''s; no ERC-1271
    selector in the runtime code. withdraw (144) pays the caller''s own balance without a signature after the caller
    calls tradesLock (147, 220), so a depositor with real code keeps a direct exit; its ETH payout is msg.sender.send
    (151), a 2,300-gas transfer, hence impact funds-locked as on the filed IDEX-style exchange 0x01330204 card.
    INFORMATIONAL PQ-19. Draft written by the reader; the refuter agreed with no objection, and the card check accepted
    it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade checks maker and taker ecrecover at 252 and 255, transfer, transferTips and withdrawAdmin the depositor at 117, 101 and 133; withdraw at 144 pays the caller after tradesLock, ETH by send at 151"
  claims: "047d48ade4497b3de8130bc40d4c8138981e36fc60595993ab9c7b765819a3fd"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the depositor sends tradesLock and withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send; the admin's signed withdrawal is vouched by the depositor's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the depositor sends tradesLock and withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "047d48ade4497b3de8130bc40d4c8138981e36fc60595993ab9c7b765819a3fd"
related: []
---

## What happens

Nescrow settles trades, internal transfers and admin withdrawals on the depositor's ECDSA signature. A depositor whose account takes real code loses those signed paths; it can still withdraw after tradesLock. That withdrawal pays ETH with send (2,300 gas), which some accounts with code refuse.

## Evidence

- [trade](https://etherscan.io/address/0xedd7868662f1ae17c53ddaea63469b4c1292ea7c#code) requires the maker's and the taker's recovered signatures and is limited to admins; [transfer](https://etherscan.io/address/0xedd7868662f1ae17c53ddaea63469b4c1292ea7c#code), transferTips and withdrawAdmin likewise need the depositor's signature.
- [withdraw](https://etherscan.io/address/0xedd7868662f1ae17c53ddaea63469b4c1292ea7c#code) pays the caller its own balance with no signature, once tradesLocked of the caller is past the current block.

## Reviewer notes

### Mechanism

trade (NescrowExchangeService.sol 238) requires ecrecover of the order hash to be the maker (252) and of the trade hash to be the taker (255); tradeWithTips does the same (309, 314). transfer (107), transferTips (91) and withdrawAdmin (123) each require the recovered signer to be the depositor (117, 101, 133). All five are onlyAdmin. withdraw (144) reduces the caller's own balance (148) and pays ETH with msg.sender.send (151) or tokens with transfer (153); it requires tradesLocked[msg.sender] > block.number (147), which tradesLock sets to block.number + 20000 for the caller only (219-220). Neither isValidSignature selector is in the runtime code, so a depositor with real code has no contract-signature path. Under EIP-8151 the recovery fails for such an account, so its signed trades, transfers and admin withdrawals stop; the direct withdrawal remains, with ETH paid by a 2,300-gas send.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for depositors with code: neither selector is in the runtime code.
- Ruled out: a proxy: no DELEGATECALL and no upgrade selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
